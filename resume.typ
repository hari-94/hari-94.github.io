// Résumé source. Build with Typst and the XCharter font (CTAN: fonts/xcharter):
//   typst compile --font-path <dir with XCharter-*.otf> resume.typ resume.pdf
// Figures match the portfolio: 2+ hrs + $50/day (scheduling, which runs every
// day, so 365 days), 1 hr/day + $1,500/month (budget, a 260-day working year).

#set document(title: "Hari Prasath Ulaganathan - CV", author: "Hari Prasath Ulaganathan")
#set page(paper: "us-letter", margin: (x: 0.6in, y: 0.45in))
#set text(font: "XCharter", size: 10pt, lang: "en")
#set par(leading: 0.5em, spacing: 0.78em)
#set list(indent: 0.1em, body-indent: 0.45em, spacing: 0.7em, marker: [•])
#show link: it => it

#show heading.where(level: 2): it => block(above: 1em, below: 0.62em, width: 100%)[
  #text(size: 12pt, weight: "bold", it.body)
  #v(-0.72em)
  #line(length: 100%, stroke: 0.6pt)
]

// An entry line: bold title, detail, and dates pushed to the right margin.
#let entry(title, detail, dates) = block(above: 0.95em, below: 0.6em)[*#title*#detail #h(1fr) #dates]

#align(center)[
  #text(size: 22pt)[Hari Prasath Ulaganathan]
  #v(0.2em)
  Data Analyst | Analytics Engineering, BI & Operations Analytics
  #v(0.25em)
  Silverthorne, CO #h(0.5em)|#h(0.5em)
  #link("tel:+18574688793")[(857) 468-8793] #h(0.5em)|#h(0.5em)
  #link("mailto:hari8059@gmail.com")[hari8059\@gmail.com] #h(0.5em)|#h(0.5em)
  US work authorization: EAD (I-485)
  #v(0.15em)
  #link("https://www.linkedin.com/in/hari-prasath-u--/")[#"linkedin.com/in/hari-prasath-u--"] #h(0.5em)|#h(0.5em)
  #link("https://hari-94.github.io")[hari-94.github.io] #h(0.5em)|#h(0.5em)
  #link("https://github.com/hari-94")[github.com/hari-94]
]

== Summary

Data analyst with 4+ years of turning messy operational data into tools people use every day. Most recently replaced manual housekeeping scheduling and budget tracking at Grand Colorado on Peak 8 with Python applications, including a scheduling engine 41 colleagues use daily, saving about 990 hours and \$36,250 a year. Previously built a tested dbt and Snowflake pipeline behind a project-delivery dashboard at ThoughtSpot, and ran KPI reporting for the IT infrastructure team at CMA-CGM. Equally at home designing the data model and sitting with the supervisors who use the output. Seeking data analyst, BI or analytics engineering roles; open to relocation. Case studies at #link("https://hari-94.github.io")[hari-94.github.io].

== Skills

*Languages & Databases:* SQL, Python, R, PL/SQL, PostgreSQL, MySQL, Microsoft SQL Server

*Analytics Engineering:* dbt, Snowflake, Databricks, Airflow, Azure Data Factory, Azure Data Lake, AWS, ETL, dimensional modeling, data quality testing

*BI & Reporting:* Power BI, Tableau, Looker (LookML), ThoughtSpot, Qlik Sense, QlikView, Excel (Power Query, pivot tables), KPI design

*Python & Statistics:* Pandas, NumPy, SciPy, scikit-learn, XGBoost, Statsmodels, Matplotlib, Seaborn, regression, classification, model tuning (GridSearchCV), ensembles (boosting, stacking), time series forecasting, clustering, NLP

*Automation & AI:* Google OR-Tools, Streamlit, Supabase, Cloudflare Workers and D1, TypeScript, JavaScript, Power Automate, REST APIs, LLM agents, MCP, Git/GitHub, ReportLab, openpyxl, SharePoint

*Spoken Languages:* Tamil (fluent), English (fluent), Spanish (basic communication)

== Experience

#entry[Room Quality Supervisor (RQS) and Internal Tools Developer][, Grand Colorado on Peak 8][Nov 2025 – Dec 2026]
- Built a Python scheduling engine (custom bin-packing plus a Google OR-Tools solver) that assigns every Full Clean and Daily Service room, then automated it with Power Automate: it builds at 5 AM and lands in HotSOS and Teams with no manual steps. Used by 41 colleagues; saves 2+ hours and about \$50 a day (\~\$18,000 a year).
- Added a three-week staffing forecast built from live bookings, plus per-person performance and room-timing reports, giving managers headcount and productivity figures they never had.
- Re-sequenced inspector assignments floor by floor after analyzing travel patterns, cutting unnecessary walking between floors during quality inspections.
- Built a budget application (Python, Streamlit, Supabase/PostgreSQL) that replaced an hour a day of spreadsheet entry and blocks duplicate expenses at the database level.
- Added a live budget dashboard with month-over-month trends, variance tracking, over-budget alerts and automated PDF reports (ReportLab), which helped cut spending by at least \$1,500 a month (\~\$18,000 a year).
- Turned an 85-sheet, multi-year Excel scheduling workbook into 30,401 clean shift records for 181 employees with a Python ETL (openpyxl), then used trend, clustering and workload-balance analysis to inform scheduling policy.
- Led and completed the move of the platform from Streamlit and Supabase to Cloudflare Workers and D1 (TypeScript) with no outage: a measured free-plan fit, a verified copy of 6,471 rows, a supabase/both/d1 mode switch, tests, and a written hand-over runbook.
- Deployed and maintained all three tools in production (GitHub, Streamlit Cloud, then Cloudflare).
- As RQS, inspected and signed off rooms daily and coached a largely Spanish-speaking housekeeping team on quality standards.

#entry[Solutions Analyst][, ThoughtSpot][Aug 2022 – Jun 2023]
- Turned client requirements into KPI definitions, report specs and on-schedule dashboards that client teams used for self-service analysis.
- Wrote SQL against Snowflake for ad-hoc analysis and dashboard metrics.
- Wrote the data analysis behind proposals that won new client engagements, and coached teammates on SQL and data-quality investigation.

#block(above: 0.9em, below: 0.55em)[*ThoughtSpot ETL project: delivery analytics pipeline* #h(0.3em) _Databricks · Snowflake · dbt · Python · SQL_]
Replaced untested ad-hoc SQL with a layered, tested pipeline feeding the project-delivery dashboard.
- *Raw:* Python ingestion on Databricks pulling four operational sources (projects, resources, resource allocations, support tickets) into raw tables in Snowflake.
- *Staging (dbt views):* cleaning only. Types cast, free-typed status values mapped to a controlled vocabulary, Y/N flags turned into booleans.
- *Intermediate (ephemeral dbt models):* business rules defined once, pricing each allocation at the resource’s rate and measuring ticket resolution hours against P1/P2/P3 SLA targets held in a macro.
- *Marts (dbt tables):* project and resource dimensions, allocation and ticket facts at a declared grain, and a pre-aggregated project-health table the dashboard reads as is, so every report shows the same number.
- *Tests and reports:* 51 data tests (uniqueness, referential integrity, accepted values, ranges) and two singular tests stop bad data at build time; Python scripts on the marts generate the recurring KPI reports.

#entry[PMO Senior Executive][, CMA-CGM][Jun 2020 – Nov 2021]
- Built the IT infrastructure team’s KPI dashboards and published weekly and monthly status reports on resource allocation and delivery.
- Spotted delivery risks in project and resource trends and escalated them early, so blockers were resolved faster.
- Ran contractor invoicing, SharePoint reporting and documentation, and first-round hiring interviews.

#entry[Management Trainee, Risk Management][, CMA-CGM][Jul 2019 – Jun 2020]
- Handled ad-hoc analysis, project reporting and asset tracking for leadership in the risk management team.

== Projects

// A project line: bold name, italic stack, and the repo pushed to the right margin.
#let project(name, stack, repo) = block(above: 0.95em, below: 0.5em)[*#name* #h(0.3em) #emph(stack) #h(1fr) #link("https://github.com/hari-94/" + repo.text)[github.com/hari-94/#repo]]

#block(above: 1em, below: 0.5em)[*AI Job-Search Agent* #h(0.3em) _LLM agent · MCP · Python · REST API · Task Scheduler_]
- Designed an LLM agent that runs 10+ nationwide searches each morning through Indeed and ZipRecruiter MCP connectors, screens each posting against written rules (experience, pay, recency, clearance), skips repeats and sends ranked matches with a fit-and-gap note to WhatsApp: 40 vetted matches in its first six days.
- Moved 186 scheduled reminders from GitHub Actions, whose cron ran hours late, to Windows Task Scheduler, and traced intermittent 403 errors to the message gateway’s command-injection filter, fixing them and verifying the fix with a dry run over every message.

#project[Loan Default Risk Model and Data Science Portfolio][Python · scikit-learn · XGBoost · Statsmodels][DS-Projects]
- Predicted default on 252,000 loan applicants (12% defaulters): a baseline with 88% accuracy caught none, so I scored models on defaulter recall, precision, ROC-AUC and Cohen's kappa. After VIF checks, the best model, a class-weighted stack with a gradient-boosting meta-learner, caught 67% of defaulters at 59% precision (kappa 0.57).
- Tuned with 5-fold GridSearchCV, ROC thresholds and class weights; found that tuning a tree on accuracy cut recall from 82% to 4%, and a tuned forest overfit (kappa 0.72 train, 0.51 test).
- Also: SARIMA forecasts (RMSE 4.75 vs 9.73 for ARIMA), OLS (adj. R² 0.83), NLP tagging, clustering.

#block(above: 0.95em, below: 0.5em)[*Self-Service BI, CMA-CGM* #h(0.3em) _Looker · Snowflake · SQL_]
- Built LookML Explores and metric definitions on curated Snowflake tables so PMO and infrastructure teams could pull ticketing and resource KPIs themselves, and profiled source data to fix upstream quality issues.

#project[Stock Data Pipeline and Strategy Backtest][Python · Pandas · Snowflake][ETL]
- Python ETL from the Yahoo Finance API into Snowflake (7-day moving average, auto-created tables, credentials in environment variables), then a moving-average crossover backtest on six stocks (#link("https://github.com/hari-94/Golden-Crossover-Analysis")[notebook]): buy-and-hold won on five of six.

#project[BI Dashboards][Power BI · Tableau · Snowflake · DirectQuery][PowerBI-Dashboard]
- Power BI star-schema mart on Snowflake’s TPC-H data over DirectQuery, comparing spending and savings by country with Sankey and waterfall views, and a #link("https://public.tableau.com/views/Sales_17411241874230/Dashboard1")[Tableau Public] sales dashboard with year-over-year KPIs.

== Education

#entry[Colorado State University][, MS in Management and Computer Information Systems (MCIS)][Aug 2023 – Dec 2024]
#entry[Great Learning][, PG in Data Science and Engineering][Jun 2021 – May 2022]
#entry[SRM Institute of Science and Technology, Chennai][, MBA in Systems and Marketing][2017 – 2019]
#entry[Rajiv Gandhi College of Engineering and Technology][, BE in Computer Science][2012 – 2016]

== Certifications

- Claude Academy: Claude Code 101 course completion badge (Dec 2026) (#link("https://academy.claude.com/verify/574bc7979537b67ec6879c356d7b507d")[verify])
- ThoughtSpot Business Analyst Certification (Mar 2025) (#link("https://www.credly.com/badges/a31ffc1a-b648-4161-9a2f-426c6435ca65/linked_in_profile")[verify])
- Databricks Academy: Lakehouse Fundamentals (Dec 2024) (#link("https://credentials.databricks.com/f39db06c-d0e3-4e46-af63-5615ef6732b4")[verify]), Generative AI Fundamentals (Feb 2025) (#link("https://credentials.databricks.com/30820618-6dfb-45bd-b318-d4c98c722e17")[verify])
