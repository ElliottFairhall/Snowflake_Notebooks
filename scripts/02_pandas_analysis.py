# Use pandas for analysis
from snowflake.snowpark.context import get_active_session

session = get_active_session()
orders_pdf = session.table("NOTEBOOKS_ANALYTICS.MARTS.FCT_ORDERS").to_pandas()

# Group and summarise
summary = (
    orders_pdf.groupby("REGION")
    .agg(
        total_revenue=("TOTAL_AMOUNT", "sum"),
        order_count=("ORDER_ID", "count"),
        avg_order_value=("TOTAL_AMOUNT", "mean"),
    )
    .reset_index()
)

summary  # noqa: B018
