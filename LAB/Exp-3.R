
# Security Risk Matrix Simulation

library(dygraphs)
library(xts)

# Create security risk dataset
risk <- data.frame(
  Risk = c("Data Breach", "Malware", "Phishing",
           "SQL Injection", "Unauthorized Access",
           "Password Attack"),
  Likelihood = c(5, 4, 3, 5, 2, 4),
  Impact = c(5, 4, 3, 5, 4, 3)
)

# Calculate risk score
risk$Risk_Score <- risk$Likelihood * risk$Impact

# Classify security risks
risk$Risk_Level <- ifelse(
  risk$Risk_Score >= 20, "Critical",
  ifelse(risk$Risk_Score >= 15, "High",
         ifelse(risk$Risk_Score >= 8, "Medium", "Low"))
)

# Display risk matrix
print(risk)

# Create interactive risk graph
risk_data <- xts(
  risk$Risk_Score,
  order.by = as.Date("2026-01-01") + 1:6
)

colnames(risk_data) <- "Risk Score"

dygraph(
  risk_data,
  main = "Security Risk Matrix Simulation",
  ylab = "Risk Score",
  xlab = "Security Risks"
) %>%
  dyOptions(
    drawPoints = TRUE,
    pointSize = 5,
    strokeWidth = 2
  ) %>%
  dyLimit(8, label = "Medium Risk") %>%
  dyLimit(15, label = "High Risk") %>%
  dyLimit(20, label = "Critical Risk")
