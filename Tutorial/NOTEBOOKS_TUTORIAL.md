# 🚀 Snowflake Notebooks Tutorial

## 🎯 Learning Objectives

1. 🧠 Understand the concept of Snowflake Notebooks and how they provide an interactive development environment within
   Snowsight.

2. 🛠️ Master creating notebooks with SQL, Python, and Markdown cells for data exploration and analysis.

3. 🔗 Learn how to use Snowpark, visualisations, and package imports within Snowflake Notebooks.

## 📚 Table of Contents

- [🚀 Snowflake Notebooks Tutorial](#-snowflake-notebooks-tutorial)
  - [🎯 Learning Objectives](#-learning-objectives)
  - [📚 Table of Contents](#-table-of-contents)
    - [🎉 Introduction](#-introduction)
    - [📝 Introduction to Snowflake Notebooks](#-introduction-to-snowflake-notebooks)
    - [📓 Creating and Managing Notebooks](#-creating-and-managing-notebooks)
    - [🗂️ Cell Types](#%EF%B8%8F-cell-types)
    - [🐍 Python Cells and Snowpark](#-python-cells-and-snowpark)
    - [📊 Visualisations](#-visualisations)
    - [📦 Package Management](#-package-management)
    - [🔗 Sharing and Collaboration](#-sharing-and-collaboration)
  - [💡 Tutorial](#-tutorial)
  - [🎈 Conclusion](#-conclusion)
  - [📖 Additional Resources](#-additional-resources)
  - [⚠️ Disclaimer](#%EF%B8%8F-disclaimer)

### 🎉 Introduction

Welcome to this tutorial on Snowflake Notebooks! This tutorial is designed to help you understand and use Snowflake's
built-in notebook interface for interactive data exploration, analysis, and pipeline development. By the end of this
tutorial, you'll be able to confidently create notebooks that combine SQL, Python, and Markdown to build reproducible
analytical workflows. So, let's dive in! 🏊‍♀️

### 📝 Introduction to Snowflake Notebooks

Snowflake Notebooks provide a cell-based, interactive development environment directly within Snowsight — Snowflake's
web interface. They support SQL, Python, and Markdown cells, allowing you to combine queries, code, and documentation in
a single, shareable document.

Key characteristics:

- **Native to Snowflake**: No external tools required — notebooks run entirely within Snowsight.
- **Multi-language support**: Combine SQL, Python, and Markdown cells in the same notebook.
- **Snowpark integration**: Python cells have access to the active Snowpark session automatically.
- **Built-in visualisations**: Chart SQL results directly within the notebook using Streamlit-based widgets.
- **Version control**: Notebooks are stored as Snowflake objects and can be versioned.
- **Collaboration**: Share notebooks with colleagues via role-based access.

### 📓 Creating and Managing Notebooks

Notebooks are created within Snowsight under the **Notebooks** section. Each notebook is associated with a database,
schema, warehouse, and role.

```sql
-- Create a notebook via SQL
CREATE OR REPLACE NOTEBOOK notebooks_analytics.notebooks.revenue_analysis
    FROM '@notebooks_analytics.stages.notebook_stage'
    MAIN_FILE = 'revenue_analysis.ipynb'
    QUERY_WAREHOUSE = 'ANALYTICS_WH';

-- Alter notebook settings
ALTER NOTEBOOK notebooks_analytics.notebooks.revenue_analysis
    SET QUERY_WAREHOUSE = 'COMPUTE_WH';

-- Drop a notebook
DROP NOTEBOOK notebooks_analytics.notebooks.revenue_analysis;
```

### 🗂️ Cell Types

| Cell Type    | Language | Purpose                                  | Prefix |
| ------------ | -------- | ---------------------------------------- | ------ |
| **SQL**      | SQL      | Query data, DDL/DML operations           | None   |
| **Python**   | Python   | Data processing, ML, Snowpark operations | None   |
| **Markdown** | Markdown | Documentation, headers, explanations     | None   |

### 🐍 Python Cells and Snowpark

Python cells in Snowflake Notebooks have automatic access to the active Snowpark session. You do not need to create a
connection — it is provided for you.

```python
# The session is automatically available
from snowflake.snowpark.context import get_active_session

session = get_active_session()

# Query data into a Snowpark DataFrame
df = session.table("NOTEBOOKS_ANALYTICS.MARTS.FCT_ORDERS")
df.show()
```

```python
# Reference SQL cell results in Python cells
# If a SQL cell named 'cell1' returns results, you can access them as:
cell1_df = cell1.to_pandas()

# Or convert to a Snowpark DataFrame
cell1_snowpark = session.create_dataframe(cell1_df)
```

```python
# Use pandas for analysis
import pandas as pd

orders_pdf = session.table("NOTEBOOKS_ANALYTICS.MARTS.FCT_ORDERS").to_pandas()

# Group and summarise
summary = orders_pdf.groupby("REGION").agg(
    total_revenue=("TOTAL_AMOUNT", "sum"),
    order_count=("ORDER_ID", "count"),
    avg_order_value=("TOTAL_AMOUNT", "mean"),
).reset_index()

summary
```

### 📊 Visualisations

Snowflake Notebooks support built-in charting through Streamlit-based visualisation widgets and popular Python
libraries.

```python
import streamlit as st

# Display a metric
st.metric("Total Revenue", "£2.1M", "+12% MoM")

# Display a bar chart
st.bar_chart(summary, x="REGION", y="total_revenue")

# Display a line chart
st.line_chart(monthly_df, x="MONTH", y="REVENUE")
```

```python
# Using Matplotlib
import matplotlib.pyplot as plt

fig, ax = plt.subplots(figsize=(10, 6))
ax.bar(summary["REGION"], summary["total_revenue"])
ax.set_title("Revenue by Region")
ax.set_ylabel("Revenue (£)")
st.pyplot(fig)
```

```python
# Using Altair
import altair as alt

chart = alt.Chart(summary).mark_bar().encode(
    x="REGION:N",
    y="total_revenue:Q",
    color="REGION:N",
).properties(title="Revenue by Region")

st.altair_chart(chart, use_container_width=True)
```

### 📦 Package Management

Snowflake Notebooks come with a set of pre-installed packages. You can add additional packages from the Snowflake
Anaconda channel.

```python
# View available packages
# Use the Packages panel in the notebook UI to search and add packages

# Common pre-installed packages include:
# - snowflake-snowpark-python
# - pandas
# - numpy
# - matplotlib
# - streamlit
# - altair
# - scipy
# - scikit-learn
```

To add a package, use the **Packages** dropdown in the notebook toolbar and search for the package you need. Packages
are sourced from the Snowflake Anaconda channel.

### 🔗 Sharing and Collaboration

Notebooks integrate with Snowflake's RBAC model for sharing and collaboration:

```sql
-- Grant access to a notebook
GRANT USAGE ON NOTEBOOK notebooks_analytics.notebooks.revenue_analysis TO ROLE analyst;

-- Grant access to run (execute) the notebook
GRANT MONITOR ON NOTEBOOK notebooks_analytics.notebooks.revenue_analysis TO ROLE analyst;
```

Notebooks can also be scheduled to run automatically using Snowflake Tasks:

```sql
-- Schedule a notebook to run daily
CREATE OR REPLACE TASK run_revenue_notebook
    WAREHOUSE = 'COMPUTE_WH'
    SCHEDULE = 'USING CRON 0 8 * * * Europe/London'
AS
    EXECUTE NOTEBOOK notebooks_analytics.notebooks.revenue_analysis;
```

## 💡 Tutorial

In this tutorial, we'll be exploring how to create a Snowflake Notebook that combines SQL queries, Python data
processing, and rich visualisations to analyse revenue data. We'll query data with SQL cells, process it with Snowpark
in Python cells, and create charts to visualise the results — all within a single, interactive document.

By the end of this tutorial, you'll have gained a comprehensive understanding of how to use Snowflake Notebooks as an
interactive development environment for data exploration, analysis, and collaboration.

## 🎈 Conclusion

In conclusion, Snowflake Notebooks provide a powerful, native development environment for interactive data exploration
and analysis. By combining SQL, Python, and Markdown in a single document, Notebooks enable Data Engineers, Analysts,
and Data Scientists to build reproducible analytical workflows without leaving the Snowflake platform. With built-in
Snowpark integration, Streamlit-based visualisations, and Anaconda package support, Notebooks are a versatile tool for
everything from ad-hoc analysis to production-quality data processing.

## 📖 Additional Resources

- [Snowflake Notebooks Documentation](https://docs.snowflake.com/en/user-guide/ui-snowsight/notebooks-in-workspaces/notebooks-in-workspaces-overview)
- [Snowflake docs - Notebooks](https://docs.snowflake.com/en/user-guide/ui-snowsight/notebooks-in-workspaces/notebooks-in-workspaces-overview)
- [Snowpark Python in Notebooks](https://docs.snowflake.com/en/developer-guide/snowpark/python/index)

## ⚠️ Disclaimer

Please note that whilst we strive to keep this tutorial up-to-date, Snowflake's features and capabilities may change
over time. Always refer to the [official Snowflake documentation](https://docs.snowflake.com/) for the most accurate and
current information.
