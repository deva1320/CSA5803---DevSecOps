
# Dynamic Application Security Testing (DAST)

library(dygraphs)
library(xts)

# Sample DAST scan results
scan <- data.frame(
  Test = c("SQL Injection", "XSS", "Authentication",
           "Session Security", "Access Control"),
  Vulnerabilities = c(8, 6, 4, 7, 3)
)

# Classify security risks
scan$Risk <- ifelse(
  scan$Vulnerabilities >= 7, "High",
  ifelse(scan$Vulnerabilities >= 4, "Medium", "Low")
)

# Display scan results
print(scan)

# Create time series data
scan_data <- xts(
  scan$Vulnerabilities,
  order.by = as.Date("2026-01-01") + 1:5
)

colnames(scan_data) <- "Vulnerabilities"

# Visualize DAST results
dygraph(
  scan_data,
  main = "DAST Vulnerability Analysis",
  ylab = "Number of Vulnerabilities"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 5,
    strokeWidth = 2
  )
