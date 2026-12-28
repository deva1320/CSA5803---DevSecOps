
# DevOps vs DevSecOps Comparative Analysis

library(MASS)
library(dygraphs)

set.seed(123)

# Generate MVN data
n <- 12

devops <- mvrnorm(n, mu = c(10, 8, 12),
                  Sigma = diag(c(2, 2, 3)))

devsecops <- mvrnorm(n, mu = c(5, 3, 6),
                     Sigma = diag(c(1, 1, 2)))

# Create performance dataset
data <- data.frame(
  Sprint = 1:n,
  DevOps = round(devops[,1]),
  DevSecOps = round(devsecops[,1])
)

# Rule-Based Simulation
data$DevOps_Risk <- ifelse(data$DevOps >= 10, "High",
                           ifelse(data$DevOps >= 5, "Medium", "Low"))

data$DevSecOps_Risk <- ifelse(data$DevSecOps >= 10, "High",
                              ifelse(data$DevSecOps >= 5, "Medium", "Low"))

# Display results
print(data)

# Visualize comparison
dygraph(
  xts::xts(data[, c("DevOps", "DevSecOps")],
           order.by = as.Date("2026-01-01") + 1:n),
  main = "DevOps vs DevSecOps Comparison",
  ylab = "Security Risk"
) %>%
  dyOptions(drawPoints = TRUE, pointSize = 4)
