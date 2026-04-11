import streamlit as st

# Display a metric
st.metric("Total Revenue", "£2.1M", "+12% MoM")

# Display a bar chart
# st.bar_chart(summary, x="REGION", y="total_revenue")

# Display a line chart
# st.line_chart(monthly_df, x="MONTH", y="REVENUE")

# Using Matplotlib

# fig, ax = plt.subplots(figsize=(10, 6))
# ax.bar(summary["REGION"], summary["total_revenue"])
# ax.set_title("Revenue by Region")
# ax.set_ylabel("Revenue (£)")
# st.pyplot(fig)

# Using Altair

# chart = alt.Chart(summary).mark_bar().encode(
#     x="REGION:N",
#     y="total_revenue:Q",
#     color="REGION:N",
# ).properties(title="Revenue by Region")

# st.altair_chart(chart, use_container_width=True)
