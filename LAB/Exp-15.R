
# Security Monitoring Dashboard

library(dygraphs)
library(xts)

# Create security metrics
security <- data.frame(
  Day = 1:7,
  Attacks = c(12, 15, 10, 20, 18, 25, 14),
  Blocked = c(10, 13, 9, 18, 16, 23, 12),
  Alerts = c(3, 5, 2, 7, 6, 9, 4)
)

# Display security metrics
print(security)

# Create time series data
security_data <- xts(
  security[, -1],
  order.by = as.Date("2026-01-01") + 1:7
)

# Visualize security dashboard
dygraph(
  security_data,
  main = "Security Monitoring Dashboard",
  ylab = "Number of Events"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 4,
    strokeWidth = 2
  ) %>%
  dyLegend(show = "always")
