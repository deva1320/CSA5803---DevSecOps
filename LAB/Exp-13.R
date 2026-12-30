
# Container Vulnerability Analysis

library(dygraphs)
library(xts)

# Sample container scan results
container <- data.frame(
  Image = c("Ubuntu", "Alpine", "Nginx",
            "MySQL", "Node"),
  Vulnerabilities = c(8, 3, 6, 9, 4)
)

# Classify vulnerability levels
container$Risk <- ifelse(
  container$Vulnerabilities >= 7, "High",
  ifelse(container$Vulnerabilities >= 4, "Medium", "Low")
)

# Display scan results
print(container)

# Create time series data
container_data <- xts(
  container$Vulnerabilities,
  order.by = as.Date("2026-01-01") + 1:5
)

colnames(container_data) <- "Vulnerabilities"

# Visualize container vulnerabilities
dygraph(
  container_data,
  main = "Container Vulnerability Analysis",
  ylab = "Number of Vulnerabilities"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 5,
    strokeWidth = 2
  )
