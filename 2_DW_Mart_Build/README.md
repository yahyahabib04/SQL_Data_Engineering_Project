# 📊 Jobs Data Warehouse & Marts Pipeline

An **🔄 ETL pipeline** and star-schema data warehouse built with **🦆 DuckDB** and served on **🐐 MotherDuck**, transforming raw job postings data into analytics-ready marts for skills demand and priority-role tracking.

---

## 🏗️ Architecture (ETL Flow)

```
📥 EXTRACT              🔧 TRANSFORM                  📤 LOAD
Raw CSVs (GCS)  →  🦆 DuckDB (build & shape)  →  🐐 MotherDuck (served)
                            │
                            ▼
                  ⭐ Star Schema (main)
                            │
            ┌───────────────┼───────────────┐
            ▼               ▼               ▼
      📦 flat_mart    🛠️ skills_mart   🎯 priority_mart
```

| Stage | What Happens |
|---|---|
| 📥 **Extract** | Raw job-posting CSVs pulled directly from cloud storage via `read_csv()` |
| 🔧 **Transform** | Data shaped into a star schema, then aggregated/joined into purpose-built marts |
| 📤 **Load** | Final tables loaded into DuckDB / MotherDuck for querying and sharing |

---

## 📁 ETL Pipeline Scripts

| # | Script | Purpose |
|---|--------|---------|
| 1️⃣ | `01_create_tables_dw.sql` | 🏛️ Defines the star schema (fact + dimension tables) |
| 2️⃣ | `02_load_schema_dw.sql` | 📥 Loads raw CSVs from cloud storage into the warehouse |
| 3️⃣ | `03_create_flat_mart.sql` | 📄 Builds a single denormalized, analyst-friendly table |
| 4️⃣ | `04_create_skills_mart.sql` | 🧩 Builds monthly skill-demand fact table |
| 5️⃣ | `05_create_priority_mart.sql` | 🎯 Builds the priority-roles snapshot |
| 6️⃣ | `06_update_priority_mart.sql` | 🔄 Incrementally updates the snapshot via `MERGE` |
| 🧰 | `build_dw_marts.sql` | ▶️ Orchestrates the full build end-to-end |

---

## ⭐ Data Warehouse: Star Schema

```
        🏢 company_dim              🏷️ skills_dim
              │                          │
              │                          │
              ▼                          ▼
     ┌──────────────────────────────────────────┐
     │        💼 job_postings_fact               │
     │  (title, location, salary, dates, etc.)   │
     └──────────────────────────────────────────┘
                        ▲
                        │
              🔗 skills_job_dim (bridge)
```

- **🏢 `company_dim`** — company reference data
- **🏷️ `skills_dim`** — skill names and categories
- **💼 `job_postings_fact`** — one row per job posting
- **🔗 `skills_job_dim`** — bridge table (many-to-many jobs ↔ skills)

---

## 🧱 Data Marts

### 📄 `flat_mart` — Analyst-Friendly Flat Table
One wide table joining fact + dimensions, with skills nested as a `STRUCT` array per job — no joins needed for downstream analysis.

### 🛠️ `skills_mart` — Skills Demand Over Time
| Table | Description |
|---|---|
| 🏷️ `dim_skills` | Skill reference |
| 📅 `dim_date_month` | Month/quarter calendar dimension |
| 📈 `fact_skill_demand_monthly` | Monthly postings count per skill × role, plus remote / health-insurance / no-degree flags |

### 🎯 `priority_mart` — Priority Role Tracking
| Table | Description |
|---|---|
| 🥇 `priority_roles` | Manually maintained role → priority level mapping |
| 📸 `priority_jobs_snapshot` | Live snapshot of postings for priority roles, kept in sync via `MERGE` (insert/update/delete) |

---

## 🔄 Incremental Updates

The priority mart uses a **`MERGE`** pattern to keep the snapshot current without a full rebuild:

- ✏️ **Matched + changed** → update `priority_level` and `updated_at`
- ➕ **New source rows** → insert
- 🗑️ **Missing from source** → delete

This mirrors how real DE pipelines handle slowly-changing, incrementally-refreshed tables.

---

## 🛠️ Tech Stack

| Tool | Role |
|---|---|
| 🦆 **DuckDB** | SQL engine for building and transforming the warehouse |
| 🐐 **MotherDuck** | Cloud-hosted DuckDB — serves the warehouse for querying/sharing |
| ☁️ **Google Cloud Storage** | Source CSV hosting, read directly via `read_csv()` |

---

## ▶️ Running the Pipeline

Run scripts **in order** (or use the orchestrator):

```sql
-- from a DuckDB / MotherDuck session
.read 01_create_tables_dw.sql
.read 02_load_schema_dw.sql
.read 03_create_flat_mart.sql
.read 04_create_skills_mart.sql
.read 05_create_priority_mart.sql
.read 06_update_priority_mart.sql
```

Or simply:

```sql
.read build_dw_marts.sql
```

---

## 📌 Notes

- 🌱 Built as part of a **Data Engineering learning project**, following an **ETL** → DW & Mart build pattern (extract from GCS → transform into star schema & marts → load into MotherDuck).
- 🔁 Designed to be re-run safely — tables/schemas are dropped and recreated (or merged) rather than appended blindly.
- 🎯 Next step: apply the same DW → mart → incremental-merge pattern to another dataset for a second portfolio project.

---

## 🧠 Skills Demonstrated

| Skill | Where It Shows Up |
|---|---|
| 🔄 **ETL / ELT Pipeline Design** | Extract (GCS CSVs) → Transform (DuckDB) → Load (MotherDuck) |
| ⭐ **Dimensional Modelling (Star Schema)** | Fact + dimension tables, bridge table for many-to-many relationships |
| 🧱 **Data Warehousing** | Layered `main` → mart architecture (`flat_mart`, `skills_mart`, `priority_mart`) |
| ♻️ **Idempotency** | `DROP TABLE/SCHEMA IF EXISTS` + `CREATE OR REPLACE` ensure re-runs produce the same result without duplicates |
| 🔁 **Incremental Loading / CDC-style Updates** | `MERGE` statement handles inserts, updates, and deletes in one pass |
| 🔀 **SCD-style Snapshotting** | `priority_jobs_snapshot` reflects current state, refreshed rather than appended |
| 🔑 **Schema Design & Referential Integrity** | Primary keys, foreign keys, composite keys across fact/dim tables |
| 🗃️ **SQL Transformation Logic** | Joins, aggregations (`GROUP BY ALL`), `ARRAY_AGG`/`STRUCT_PACK` for semi-structured output |
| ☁️ **Cloud-Native Data Ingestion** | Direct `read_csv()` from cloud object storage, no manual downloads |
| 🐐 **Cloud Data Warehouse Deployment** | Local DuckDB build served via MotherDuck |
| ✅ **Data Validation & QA** | Row-count checks and sample queries after each load step |
| 📐 **Pipeline Orchestration** | Numbered, sequential build scripts + single orchestrator entry point |

> 💡 **Keywords for job descriptions:** ETL/ELT, data pipeline, dimensional modelling, star schema, data warehouse, data mart, idempotent, incremental load, change data capture (CDC), MERGE/upsert, slowly changing dimensions (SCD), schema design, referential integrity, data validation, cloud data warehouse, DuckDB, MotherDuck, SQL.