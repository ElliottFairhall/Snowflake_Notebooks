# The session is automatically available
from snowflake.snowpark.context import get_active_session

session = get_active_session()

# Query data into a Snowpark DataFrame
df = session.table("NOTEBOOKS_ANALYTICS.MARTS.FCT_ORDERS")
df.show()

# Reference SQL cell results in Python cells
# If a SQL cell named 'cell1' returns results, you can access them as:
# cell1_df = cell1.to_pandas()  # noqa: ERA001

# Or convert to a Snowpark DataFrame
# cell1_snowpark = session.create_dataframe(cell1_df)  # noqa: ERA001
