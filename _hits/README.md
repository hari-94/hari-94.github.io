# page-hits

A cookie-free visit counter for hari-94.github.io, as a small Cloudflare Worker
(`page-hits`) with its own D1 database, on the BGV Cloudflare account but separate
from the BGV app. The leading underscore keeps this folder off the published site.

- Pages send one beacon on open and one when read (half scrolled or 30 s).
- No IP address or cookie is stored; a visitor is a daily hash of IP + browser.
- Your own visits: open any page once with `?me=1` on each of your devices and
  browsers to stop counting them (`?me=0` to count again).
- Tag a link per person: `https://hari-94.github.io/bgv-cloud/?from=gm`.
- Stats: `https://page-hits.bgvgrandtimber.workers.dev/stats?key=<STATS_KEY>`
  (the key is a Worker secret; set a new one with `wrangler secret put STATS_KEY`).

- Alerts: the first time a visitor opens a page each day, a phone notification goes
  to a private ntfy.sh topic (Worker secret NTFY_TOPIC), at most 50 a day. ntfy.sh
  no longer forwards email for anonymous senders.

Deploy: `npx wrangler d1 execute page-hits --remote --file schema.sql`, then `npx wrangler deploy`.
