-- Grant access to a notebook
GRANT USAGE ON NOTEBOOK notebooks_analytics.notebooks.revenue_analysis TO ROLE analyst;

-- Grant access to run (execute) the notebook
GRANT MONITOR ON NOTEBOOK notebooks_analytics.notebooks.revenue_analysis TO ROLE analyst;
