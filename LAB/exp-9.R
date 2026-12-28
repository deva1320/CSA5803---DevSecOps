
# Vulnerability Trends Analysis

library(dygraphs)
library(xts)

# Create vulnerability dataset
vulnerability <- data.frame(
  Month = 1:6,
  Critical = c(8, 7, 6, 5, 3, 2),
  High = c(12, 10, 9, 7, 6, 4),
  Medium = c(15, 14, 12, 10, 8, 7)
)

# Display vulnerability data
print(vulnerability)

# Create time series data
vul_data <- xts(
  vulnerability[, -1],
  order.by = as.Date("2026-01-01") + 1:6
)

# Visualize vulnerability trends
dygraph(
  vul_data,
  main = "Security Vulnerability Trends",
  ylab = "Number of Vulnerabilities"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 4,
    strokeWidth = 2
  ) %>%
  dyLegend(show = "always")
