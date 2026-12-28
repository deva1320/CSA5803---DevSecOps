
# Threat Propagation Simulation

library(dygraphs)
library(xts)

# Generate threat propagation data
time <- 1:10

Network_A <- c(2, 4, 7, 12, 18, 25, 30, 35, 38, 40)
Network_B <- c(1, 2, 4, 8, 13, 19, 24, 28, 32, 35)
Network_C <- c(0, 1, 3, 5, 9, 14, 18, 22, 25, 28)

# Create dataset
threat <- data.frame(
  Time = time,
  Network_A = Network_A,
  Network_B = Network_B,
  Network_C = Network_C
)

# Display results
print(threat)

# Create time series data
threat_data <- xts(
  threat[, -1],
  order.by = as.Date("2026-01-01") + time
)

# Visualize threat propagation
dygraph(
  threat_data,
  main = "Threat Propagation Across Networks",
  xlab = "Time",
  ylab = "Number of Infected Systems"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 4,
    strokeWidth = 2
  ) %>%
  dyLegend(show = "always")
