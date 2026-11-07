-- Schedule a notebook to run daily
CREATE OR REPLACE TASK run_revenue_notebook  -- noqa: PRS
    WAREHOUSE = 'COMPUTE_WH'
    SCHEDULE = 'USING CRON 0 8 * * * Europe/London'
AS
    EXECUTE NOTEBOOK notebooks_analytics.notebooks.revenue_analysis;
