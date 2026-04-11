-- Create a notebook via SQL
CREATE OR REPLACE NOTEBOOK analytics.notebooks.revenue_analysis
    FROM '@analytics.stages.notebook_stage'
    MAIN_FILE = 'revenue_analysis.ipynb'
    QUERY_WAREHOUSE = 'ANALYTICS_WH';

-- Alter notebook settings
ALTER NOTEBOOK analytics.notebooks.revenue_analysis
    SET QUERY_WAREHOUSE = 'COMPUTE_WH';

-- Drop a notebook
DROP NOTEBOOK analytics.notebooks.revenue_analysis;
