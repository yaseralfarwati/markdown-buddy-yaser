# 01_generate_data.R
# Creates the synthetic cafe sales dataset used in this project.
# All values are randomly generated. No real business or customer data is used.

set.seed(400)

dates      <- seq(as.Date("2025-01-01"), as.Date("2025-06-30"), by = "day")
stores     <- c("Downtown", "Campus", "Plaza")
categories <- c("Coffee", "Tea", "Bakery", "Sandwiches")

# Average daily units and list price for each category
avg_units  <- c(Coffee = 120, Tea = 45, Bakery = 70, Sandwiches = 40)
list_price <- c(Coffee = 3.25, Tea = 2.95, Bakery = 3.50, Sandwiches = 8.75)

# Store size factor (Campus is busier on weekdays, Plaza on weekends)
store_factor <- c(Downtown = 1.00, Campus = 0.85, Plaza = 0.70)

sales <- expand.grid(
  date             = dates,
  store            = stores,
  product_category = categories,
  stringsAsFactors = FALSE
)

weekday <- weekdays(sales$date) %in% c("Saturday", "Sunday")
day_adj <- ifelse(sales$store == "Campus" & weekday, 0.55,
           ifelse(sales$store == "Plaza"  & weekday, 1.35, 1))

lambda <- avg_units[sales$product_category] * store_factor[sales$store] * day_adj
sales$units_sold <- rpois(nrow(sales), lambda)

# Small price noise to imitate promotions and rounding at the register
sales$unit_price <- round(list_price[sales$product_category] *
                            runif(nrow(sales), 0.95, 1.02), 2)
sales$revenue    <- round(sales$units_sold * sales$unit_price, 2)

sales <- sales[order(sales$date, sales$store, sales$product_category), ]

dir.create("data", showWarnings = FALSE)
write.csv(sales, "data/cafe_sales_synthetic.csv", row.names = FALSE)

message("Wrote ", nrow(sales), " rows to data/cafe_sales_synthetic.csv")
