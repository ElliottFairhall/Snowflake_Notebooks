# Snowflake Notebooks - Architecture and design rationale

*Last updated: 2026-11-07 · commit 2edefc322*

## 1. Purpose and scope

A learning tutorial on Snowflake Notebooks in Snowsight: creating and managing a notebook object in SQL, using Snowpark
and pandas from Python cells, drawing charts with Streamlit, controlling access, and scheduling a notebook with a task.
It is for someone who knows SQL and wants to see how a notebook fits into the Snowflake object and security model.

It does not contain a notebook. There is no `.ipynb` file in the repository; the folder holds snippets to paste into
notebook cells. It is not a production scheduling design. The repository does not say what kind of account was used
(`TODO: verify`).

## 2. How this project was built

This project was built with Claude Code (Anthropic's AI coding assistant) in a complementary role. Elliott Fairhall is
the author and owner: the project is debugged, tested and used by him for learning and development, and the design
decisions below are explained so that they can be understood, questioned and learned from. AI assistance does not
replace that work. The repository does not record how much of each snippet was run or reviewed, so the document makes no
claim about that beyond the statement above.

## 3. Architecture at a glance

```mermaid
graph LR
    setup["00 setup - SQL, SYSADMIN"] -->|creates| env[("NOTEBOOKS_ANALYTICS schemas, stage - two XSMALL warehouses")]
    setup -->|loads| orders[("NOTEBOOKS_ANALYTICS.MARTS.FCT_ORDERS - Snowflake table")]
    stage["NOTEBOOK_STAGE - Snowflake stage"] -->|supplies main file to| nbobj["Notebook object - CREATE NOTEBOOK"]
    nbobj -->|runs on| env
    nbobj -->|reads via Snowpark| orders
    py["Python cells - Snowpark, pandas, Streamlit"] -->|draw charts from| orders
    task["Task - CRON, EXECUTE NOTEBOOK"] -->|runs daily| nbobj
    grants["Grants - USAGE, MONITOR"] -->|open to a role| nbobj
```

A notebook object lives in a schema, takes its main file from a stage and runs on a named query warehouse. Python cells
use the session Snowsight provides; a task can execute the notebook on a schedule; privileges are granted on the
notebook like any other object.

## 4. Learning path

The scripts carry two-digit prefixes that group files by theme, not strict sequence; the `01` to `03` pairs are one SQL
and one Python file.

| Order | File                              | Teaches                                                                                      | Why here                                                                      |
| ----- | --------------------------------- | -------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| 00    | `00_setup_environment.sql`        | Schemas `NOTEBOOKS`, `STAGES`, `MARTS`; two XSMALL warehouses; a stage; five order rows      | A notebook object needs a schema, a stage and a warehouse before it can exist |
| 01    | `01_notebook_management.sql`      | `CREATE NOTEBOOK ... FROM stage MAIN_FILE`, `ALTER ... SET QUERY_WAREHOUSE`, `DROP NOTEBOOK` | The object lifecycle first, so later steps have something to refer to         |
| 01    | `01_snowpark_context.py`          | `get_active_session()`, `session.table`, SQL cell results in Python                          | The first thing any Python cell does                                          |
| 02    | `02_pandas_analysis.py`           | `to_pandas()` then a pandas `groupby`                                                        | Moves from the Snowflake DataFrame to a local one for analysis                |
| 02    | `02_notebook_access_grants.sql`   | `GRANT USAGE` and `GRANT MONITOR` on a notebook                                              | Sharing follows analysis                                                      |
| 03    | `03_streamlit_charts.py`          | `st.metric`, bar and line charts with Streamlit, Matplotlib, Altair                          | Presentation of the analysis, mostly commented examples                       |
| 03    | `03_notebook_scheduling_task.sql` | A task using a cron schedule to `EXECUTE NOTEBOOK`                                           | Automation last, once the notebook is worth running unattended                |

The theme order is create, analyse, present, share, automate. The tutorial itself orders sharing after packages and
visualisation, the same shape as the files.

## 5. Isolation, idempotency and cleanup

- **Isolation:** namespaced (changed 2026-11-07). Schemas `NOTEBOOKS`, `STAGES` and `MARTS` live in
  `NOTEBOOKS_ANALYTICS`, so `FCT_ORDERS` no longer collides with the same-named tables, with different columns, in the
  Materialised Views and Data Sharing tutorials.
- **Warehouses:** `ANALYTICS_WH` and `COMPUTE_WH`, both XSMALL with a 60 second auto-suspend, both `IF NOT EXISTS`. An
  existing `COMPUTE_WH` is left untouched, so its size and settings may differ from what the script implies.
- **Re-running:** setup is repeatable (table reloaded each time). `CREATE OR REPLACE NOTEBOOK` and
  `CREATE OR REPLACE TASK` replace the object.
- **Cleanup:** only `DROP NOTEBOOK` appears (as an example). No script drops the task, stage, warehouses, tables or
  database.
- **Cost:** XSMALL warehouses that suspend quickly. The task is the risk: a task that runs daily keeps using the
  warehouse once resumed. The script does not resume it (`TODO: verify` that a new task starts suspended).

## 6. Design rationale

### Snippets rather than a committed notebook

- **Why (reconstructed):** SQL and Python snippets are readable in a repository and diffable, whereas a notebook file is
  JSON. The README describes `scripts/` as "snippets you can copy-paste into your cellular logic".
- **Gave up:** nothing runs end to end from the repository. `CREATE NOTEBOOK ... MAIN_FILE = 'revenue_analysis.ipynb'`
  refers to a file that does not exist in the repository, and the stage created by script 00 is empty.
- **Alternative not taken:** commit a notebook, as the Dynamic Tables and RBAC tutorials do.
- **Evidence:** documented (README) for the description.

### Show Snowpark first, then drop to pandas

- **Why:** `session.table` keeps work in Snowflake; `to_pandas()` brings the result locally for pandas, which is
  familiar to most analysts. The order shows the choice being made.
- **Gave up:** `to_pandas()` copies the whole table to the notebook's memory, which is fine for five rows and not a
  pattern to copy at scale; the tutorial does not say so.
- **Alternative not taken:** do the aggregation in Snowpark and convert only the result.
- **Evidence:** inferred from the code.

### Charts as mostly commented examples

- **Why (reconstructed):** each library (Streamlit, Matplotlib, Altair) needs the `summary` DataFrame from the previous
  cell, so as stand-alone files they cannot run.
- **Gave up:** `03_streamlit_charts.py` shows a hard-coded metric, "£2.1M, +12% MoM", that does not come from the sample
  data (the five rows total under £700). It is a placeholder, not a computed result.
- **Alternative not taken:** compute the figure from `FCT_ORDERS` in the same file.
- **Evidence:** inferred from the code.

### Access through `USAGE` and `MONITOR`; scheduling through a task

- **Why:** a notebook is a schema object, so sharing is the normal grant model and scheduling uses the normal task
  mechanism.
- **Gave up:** both files assume a role `analyst` that no script creates. The tutorial calls `MONITOR` the privilege to
  run a notebook; whether `MONITOR` allows execution or only viewing history is not established here (`TODO: verify`
  against current documentation).
- **Alternative not taken:** a sharing model through Snowsight only.
- **Evidence:** documented (tutorial) for the grants; the rest inferred.

### Trade-offs against production practice

| Tutorial choice                                  | Production practice                                                          |
| ------------------------------------------------ | ---------------------------------------------------------------------------- |
| Tutorial-prefixed `NOTEBOOKS_ANALYTICS` database | Dedicated project database or schema                                         |
| Task defined, never resumed or removed           | Task owned by a service role, monitored, with a teardown path                |
| `SYSADMIN` for everything                        | Separate roles for objects, tasks and notebooks                              |
| Hard-coded warehouse names                       | Names in configuration; warehouse sized for the job                          |
| Packages from the Snowflake channel              | Pinned, reviewed dependency lists (`TODO: verify` the current package model) |

## 7. Quality and testing

No automated tests and no notebook to run. Each Python snippet is a few lines, with no recorded output. Because the
notebook file is absent, the `CREATE NOTEBOOK` statement cannot be verified from the repository alone (`TODO: verify`).

## 8. Constraints, limitations and known gaps

- No `.ipynb` file; `CREATE NOTEBOOK` points at `revenue_analysis.ipynb`, which is not present.
- Grants refer to a role `analyst` that is not created.
- The README tree omits `00_setup_environment.sql` and lists a `data/` folder that does not exist.
- The task is never resumed or dropped; no cleanup script exists.
- `FCT_ORDERS` no longer collides with other tutorials' tables of the same name (fixed 2026-11-07).
- Hard-coded metric in the Streamlit snippet; most chart code is commented out.
- The tutorial's statements on package sources, notebook runtime and Streamlit support may have changed
  (`TODO: verify`).

## 9. Running and extending

See the [README](../README.md) and the [tutorial](../Tutorial/NOTEBOOKS_TUTORIAL.md). To make the project runnable, add
the notebook file, a stage upload step, a role-creation step and a teardown script, and move the objects to a
tutorial-named database. Change the notebook name in script 01, 02 and 03 together.

## 10. Rationale (confirmed by the owner)

Confirmed by Elliott Fairhall on 2026-11-07. This reasoning was first reconstructed from the code and commit history;
the owner has since agreed it is correct, so it is now the stated rationale rather than an inference.

- Snippets were kept as separate files for readability instead of committing a notebook file.
- `COMPUTE_WH` was created with `IF NOT EXISTS` so the scripts work on an account where it already exists.
- The hard-coded Streamlit metric is a placeholder for the shape of the output, not an intended result.
- Scheduling is last because it only makes sense for a notebook already worth running unattended.
- `ANALYTICS` was originally reused for convenience, accepting the collision risk. It is now `NOTEBOOKS_ANALYTICS`
  (changed 2026-11-07).
- The account used was a personal or trial-style one (confirmed by the owner).
