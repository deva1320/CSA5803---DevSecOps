
# Static Application Security Testing (SAST)

library(dygraphs)
library(xts)

# Sample security scan results
scan <- data.frame(
  File = c("login.R", "database.R", "payment.R",
           "admin.R", "user.R"),
  Vulnerabilities = c(5, 8, 3, 7, 2)
)

# Classify vulnerability levels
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

# Visualize SAST results
dygraph(
  scan_data,
  main = "SAST Vulnerability Analysis",
  ylab = "Number of Vulnerabilities"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 5,
    strokeWidth = 2
  )
