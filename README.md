# 📓 Snowflake Notebooks

> Architecture and design rationale: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)

[![Snowflake](https://img.shields.io/badge/Snowflake-Cloud%20Data%20Platform-29B5E8?style=flat&logo=snowflake)](https://www.snowflake.com/)
[![Python](https://img.shields.io/badge/Python-3.8%2B-blue)](https://www.python.org/)
[![Status](https://img.shields.io/badge/Status-Educational-success)](https://github.com/ElliottFairhall/Snowflake_Notebooks)

A guide to using **Snowflake Notebooks** for interactive data exploration, analysis, and pipeline development within
Snowsight. Learn how to combine SQL, Python (Snowpark), and Markdown to build reproducible analytical workflows.

______________________________________________________________________

## Key Features

- **Multi-Language Cells**: Seamlessly switching between SQL, Python, and Markdown.
- **Snowpark Integration**: Automatic session handling for Python-based data processing.
- **Interactive Visualisations**: Using Streamlit, Matplotlib, and Altair directly in-cell.
- **Collaboration & Scheduling**: Sharing notebooks and automating execution via Snowflake Tasks.

______________________________________________________________________

## Project Structure

```text
Snowflake_Notebooks/
├── README.md               # You are here
├── Tutorial/
│   └── NOTEBOOKS_TUTORIAL.md # Step-by-step walkthrough
├── scripts/                # Extracted SQL and Python code
│   ├── 01_notebook_management.sql
│   ├── 01_snowpark_context.py
│   ├── 02_notebook_access_grants.sql
│   ├── 02_pandas_analysis.py
│   ├── 03_notebook_scheduling_task.sql
│   └── 03_streamlit_charts.py
└── data/                   # Initialised as empty
```

______________________________________________________________________

## Getting Started

> **Environment Setup:** Before beginning, execute `scripts/00_setup_environment.sql` to provision the necessary
> databases, schemas, and sample data for this project.

1. Open the [Tutorial](Tutorial/NOTEBOOKS_TUTORIAL.md) for a complete walkthrough of the Snowsight Notebook interface.
2. Explore the `scripts/` folder for snippets you can copy-paste into your cellular logic.

______________________________________________________________________

## Licence

Licensed under the [PolyForm Noncommercial License 1.0.0](LICENSE). You may use, copy and change the code for personal,
educational and research purposes and for other noncommercial uses. Commercial use is not permitted. This is a
source-available licence, not an open source one.

______________________________________________________________________

## Author

**Elliott Fairhall** *Data Engineering Educational Series*

______________________________________________________________________

More projects on [Data Flakes](https://www.data-flakes.dev/projects/).
