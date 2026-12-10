# 02_sales_summary.R
# Summarizes the synthetic cafe sales data by month, store and product category.
#
# Input : data/cafe_sales_synthetic.csv
# Output: output/monthly_revenue.csv
#         output/category_summary.csv
#         output/revenue_by_category.png

library(readr)
library(dplyr)
library(ggplot2)

# 1. Load ---------------------------------------------------------------------
sales <- read_csv("data/cafe_sales_synthetic.csv", show_col_types = FALSE)

# 2. Check --------------------------------------------------------------------
required_cols <- c("date", "store", "product_category",
                   "units_sold", "unit_price", "revenue")
stopifnot(all(required_cols %in% names(sales)))
stopifnot(!anyNA(sales[required_cols]))
stopifnot(all(sales$units_sold >= 0))

# 3. Monthly revenue by store -------------------------------------------------
monthly_revenue <- sales %>%
  mutate(month = format(date, "%Y-%m")) %>%
  group_by(month, store) %>%
  summarise(units   = sum(units_sold),
            revenue = round(sum(revenue), 2),
            .groups = "drop")

# 4. Category summary ---------------------------------------------------------
category_summary <- sales %>%
  group_by(product_category) %>%
  summarise(units       = sum(units_sold),
            revenue     = round(sum(revenue), 2),
            avg_price   = round(revenue / units, 2),
            .groups     = "drop") %>%
  mutate(revenue_share = round(revenue / sum(revenue) * 100, 1)) %>%
  arrange(desc(revenue))

# 5. Chart --------------------------------------------------------------------
revenue_plot <- ggplot(category_summary,
                       aes(x = reorder(product_category, revenue), y = revenue)) +
  geom_col(fill = "#2E6F9E") +
  coord_flip() +
  scale_y_continuous(labels = scales::dollar) +
  labs(title = "Total revenue by product category (Jan-Jun 2025)",
       subtitle = "Synthetic cafe sales data, all three stores",
       x = NULL, y = "Revenue") +
  theme_minimal(base_size = 12)

# 6. Save ---------------------------------------------------------------------
dir.create("output", showWarnings = FALSE)
write_csv(monthly_revenue,  "output/monthly_revenue.csv")
write_csv(category_summary, "output/category_summary.csv")
ggsave("output/revenue_by_category.png", revenue_plot,
       width = 7, height = 4, dpi = 150, bg = "white")

message("Saved 3 files to output/")
