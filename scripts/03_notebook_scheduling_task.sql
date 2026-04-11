-- Schedule a notebook to run daily
CREATE OR REPLACE TASK run_revenue_notebook
    WAREHOUSE = 'COMPUTE_WH'
    SCHEDULE = 'USING CRON 0 8 * * * Europe/London'
AS
    EXECUTE NOTEBOOK analytics.notebooks.revenue_analysis;
