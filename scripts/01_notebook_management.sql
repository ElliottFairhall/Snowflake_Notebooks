-- Create a notebook via SQL
CREATE OR REPLACE NOTEBOOK notebooks_analytics.notebooks.revenue_analysis  -- noqa: PRS
    FROM '@notebooks_analytics.stages.notebook_stage'
    MAIN_FILE = 'revenue_analysis.ipynb'
    QUERY_WAREHOUSE = 'ANALYTICS_WH';

-- Alter notebook settings
ALTER NOTEBOOK notebooks_analytics.notebooks.revenue_analysis
    SET QUERY_WAREHOUSE = 'COMPUTE_WH';

-- Drop a notebook
DROP NOTEBOOK notebooks_analytics.notebooks.revenue_analysis;
