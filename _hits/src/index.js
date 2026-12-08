// page-hits: a tiny, cookie-free visit counter for hari-94.github.io.
// POST /hit   <- the pages send {p: path, t: ?from= tag, r: referrer, e: "view" | "read"}
// GET  /stats?key=STATS_KEY -> a private page with the counts.
// No IP address is stored: a visitor is a daily hash of IP + browser, so the same
// person on the same day counts once, and nothing can be traced back to them.

const ORIGINS = ["https://hari-94.github.io"];
const BOT = /bot|crawl|spider|slurp|preview|fetch|monitor|headless|lighthouse|facebookexternalhit|embedly|whatsapp|telegram|slack|discord|linkedinbot/i;

async function sha(s) {
  const d = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(s));
  return [...new Uint8Array(d)].slice(0, 12).map((b) => b.toString(16).padStart(2, "0")).join("");
}

function device(ua) {
  if (/ipad|tablet/i.test(ua)) return "tablet";
  if (/mobi|iphone|android/i.test(ua)) return "phone";
  return "computer";
}

function host(ref) {
  try {
    const h = new URL(ref).hostname.replace(/^www\./, "");
    return h === "hari-94.github.io" ? "" : h;
  } catch {
    return "";
  }
}

const clip = (s, n) => String(s ?? "").slice(0, n);

async function hit(req, env, ctx) {
  const origin = req.headers.get("Origin") || "";
  if (!ORIGINS.includes(origin)) return new Response(null, { status: 204 });
  const ua = req.headers.get("User-Agent") || "";
  if (BOT.test(ua)) return new Response(null, { status: 204 });
  let b = {};
  try {
    b = JSON.parse(await req.text());
  } catch {}
  const now = new Date();
  const day = now.toISOString().slice(0, 10);
  const ip = req.headers.get("CF-Connecting-IP") || "";
  const visitor = await sha(`${day}|${ip}|${ua}|${env.SALT || ""}`);
  const cf = req.cf || {};
  const event = b.e === "read" ? "read" : "view";
  const path = clip(b.p, 120) || "/";
  // first time this visitor opens this page today: worth an alert
  const seen =
    event === "view" &&
    (await env.DB.prepare("SELECT 1 FROM hits WHERE day = ? AND visitor = ? AND path = ? LIMIT 1")
      .bind(day, visitor, path)
      .first());
  await env.DB.prepare(
    "INSERT INTO hits (at, day, path, tag, source, event, country, city, device, visitor) VALUES (?,?,?,?,?,?,?,?,?,?)",
  )
    .bind(
      now.toISOString(),
      day,
      path,
      clip(b.t, 40).toLowerCase(),
      host(clip(b.r, 300)),
      event,
      clip(cf.country, 4),
      clip(cf.city, 60),
      device(ua),
      visitor,
    )
    .run();
  if (event === "view" && !seen && env.NTFY_TOPIC) {
    ctx.waitUntil(
      alert(env, {
        path,
        tag: clip(b.t, 40).toLowerCase(),
        source: host(clip(b.r, 300)),
        place: [cf.city, cf.country].filter(Boolean).join(", "),
        device: device(ua),
        day,
      }),
    );
  }
  return new Response(null, { status: 204, headers: { "Access-Control-Allow-Origin": origin } });
}

const ALERTS_A_DAY = 50;
const PAGE_NAMES = { "/": "your portfolio", "/bgv-cloud/": "the BGV Cloud page" };

/** A phone notification (and, with ALERT_EMAIL, an email copy) through ntfy.sh. At most ALERTS_A_DAY a day. */
async function alert(env, v) {
  try {
    const sent = await env.DB.prepare("SELECT count(*) n FROM alerts WHERE day = ?").bind(v.day).first();
    if ((sent?.n ?? 0) >= ALERTS_A_DAY) return;
    await env.DB.prepare("INSERT INTO alerts (day, at) VALUES (?, ?)").bind(v.day, new Date().toISOString()).run();
    const page = PAGE_NAMES[v.path] || v.path;
    const lines = [
      `Someone opened ${page}${v.tag ? ` from your "${v.tag}" link` : ""}.`,
      `Came from: ${v.source || "a direct link (email, text or app)"}`,
      v.place ? `Where: ${v.place}` : "",
      `Device: ${v.device}`,
    ].filter(Boolean);
    const headers = {
      Title: v.tag ? `Page view: ${v.tag}` : "Someone viewed your page",
      Tags: "eyes",
      Click: `https://page-hits.bgvgrandtimber.workers.dev/stats?key=${env.STATS_KEY}`,
    };
    if (env.ALERT_EMAIL) headers.Email = env.ALERT_EMAIL;
    await fetch(`https://ntfy.sh/${env.NTFY_TOPIC}`, { method: "POST", body: lines.join(String.fromCharCode(10)), headers });
  } catch {}
}

const esc = (s) => String(s ?? "").replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);

function table(title, head, rows) {
  if (!rows.length) return `<h2>${title}</h2><p class="m">Nothing yet.</p>`;
  return `<h2>${title}</h2><table><tr>${head.map((h) => `<th>${h}</th>`).join("")}</tr>${rows
    .map((r) => `<tr>${r.map((c) => `<td>${esc(c)}</td>`).join("")}</tr>`)
    .join("")}</table>`;
}

async function stats(env) {
  const q = (sql) => env.DB.prepare(sql).all().then((r) => r.results);
  const [tot, days, pages, tags, sources, places, devices, recent] = await Promise.all([
    q("SELECT count(*) v, count(DISTINCT visitor) u, sum(event='read') r FROM hits WHERE event='view' OR event='read'"),
    q("SELECT day, sum(event='view') v, count(DISTINCT visitor) u, sum(event='read') r FROM hits GROUP BY day ORDER BY day DESC LIMIT 30"),
    q("SELECT path, sum(event='view') v, count(DISTINCT visitor) u, sum(event='read') r FROM hits GROUP BY path ORDER BY v DESC LIMIT 20"),
    q("SELECT tag, sum(event='view') v, sum(event='read') r, max(at) last FROM hits WHERE tag<>'' GROUP BY tag ORDER BY last DESC LIMIT 50"),
    q("SELECT CASE WHEN source='' THEN 'direct / email / app' ELSE source END s, sum(event='view') v FROM hits GROUP BY s ORDER BY v DESC LIMIT 20"),
    q("SELECT country, city, sum(event='view') v FROM hits GROUP BY country, city ORDER BY v DESC LIMIT 20"),
    q("SELECT device, sum(event='view') v FROM hits GROUP BY device ORDER BY v DESC"),
    q("SELECT at, path, tag, source, country, city, device, event FROM hits ORDER BY at DESC LIMIT 40"),
  ]);
  const t = tot[0] || {};
  const mt = (iso) =>
    new Date(iso).toLocaleString("en-US", { timeZone: "America/Denver", month: "short", day: "numeric", hour: "numeric", minute: "2-digit" });
  const body = `
<h1>Who opened your pages</h1>
<p class="m">Counts only: no names, no IP addresses, no cookies. "Read" = scrolled past half the page or stayed 30 seconds. Times are Mountain Time.</p>
<div class="k"><div><b>${t.v ?? 0}</b>page opens</div><div><b>${t.u ?? 0}</b>visitor-days</div><div><b>${t.r ?? 0}</b>real reads</div></div>
${table("Tagged links (?from=…)", ["Tag", "Opens", "Reads", "Last opened"], tags.map((r) => [r.tag, r.v, r.r, mt(r.last)]))}
${table("By day", ["Day", "Opens", "Visitors", "Reads"], days.map((r) => [r.day, r.v, r.u, r.r]))}
${table("Pages", ["Page", "Opens", "Visitors", "Reads"], pages.map((r) => [r.path, r.v, r.u, r.r]))}
${table("Came from", ["Source", "Opens"], sources.map((r) => [r.s, r.v]))}
${table("Where", ["Country", "City", "Opens"], places.map((r) => [r.country, r.city, r.v]))}
${table("Device", ["Device", "Opens"], devices.map((r) => [r.device, r.v]))}
${table("Latest 40", ["When", "Page", "Tag", "From", "Where", "Device", "Event"], recent.map((r) => [mt(r.at), r.path, r.tag, r.source || "direct", [r.city, r.country].filter(Boolean).join(", "), r.device, r.event]))}`;
  return new Response(
    `<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex"><title>Page visits</title>
<style>body{font:15px/1.5 system-ui,sans-serif;max-width:900px;margin:32px auto;padding:0 16px;color:#1c2434;background:#fffdf9}h1{margin:0 0 4px}h2{margin:28px 0 8px;font-size:17px}.m{color:#556070}.k{display:flex;gap:12px;flex-wrap:wrap;margin:18px 0}.k div{flex:1;min-width:150px;padding:14px 16px;border:1px solid #ebe4d8;border-radius:12px;background:#fff;color:#556070}.k b{display:block;font-size:30px;color:#2f9a5a}table{border-collapse:collapse;width:100%;font-size:14px}th,td{text-align:left;padding:6px 8px;border-bottom:1px solid #ebe4d8}th{color:#556070;font-weight:600}</style>${body}`,
    { headers: { "Content-Type": "text/html; charset=utf-8", "Cache-Control": "no-store", "X-Robots-Tag": "noindex" } },
  );
}

export default {
  async fetch(req, env, ctx) {
    const url = new URL(req.url);
    if (url.pathname === "/hit" && req.method === "POST") return hit(req, env, ctx);
    if (url.pathname === "/hit" && req.method === "OPTIONS") {
      const o = req.headers.get("Origin") || "";
      return new Response(null, {
        status: 204,
        headers: ORIGINS.includes(o) ? { "Access-Control-Allow-Origin": o, "Access-Control-Allow-Methods": "POST" } : {},
      });
    }
    if (url.pathname === "/stats" && env.STATS_KEY && url.searchParams.get("key") === env.STATS_KEY) return stats(env);
    return new Response("Not found", { status: 404 });
  },
};
