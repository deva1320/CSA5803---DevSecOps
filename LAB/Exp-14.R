
# Security Logs and Anomaly Detection

library(dygraphs)
library(xts)

# Create sample security log data
logs <- data.frame(
  Time = 1:8,
  Login_Attempts = c(5, 6, 4, 7, 5, 25, 6, 30)
)

# Detect anomalies
logs$Status <- ifelse(
  logs$Login_Attempts > 15,
  "Anomaly",
  "Normal"
)

# Display security logs
print(logs)

# Create time series data
log_data <- xts(
  logs$Login_Attempts,
  order.by = as.Date("2026-01-01") + 1:8
)

colnames(log_data) <- "Login Attempts"

# Visualize security logs
dygraph(
  log_data,
  main = "Security Log Anomaly Detection",
  ylab = "Login Attempts"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 5,
    strokeWidth = 2
  ) %>%
  dyLimit(15, label = "Anomaly Threshold")
