
# Security Risk Assessment and Risk Matrix Simulation

threats <- c("Phishing", "Malware", "Data Breach",
             "Weak Password", "Insider Attack")

likelihood <- c(4, 3, 5, 4, 2)
impact <- c(4, 5, 5, 3, 4)

risk_score <- likelihood * impact

risk_level <- ifelse(risk_score >= 20, "Critical",
                     ifelse(risk_score >= 12, "High",
                            ifelse(risk_score >= 6, "Medium", "Low")))

data <- data.frame(
  Threat = threats,
  Likelihood = likelihood,
  Impact = impact,
  Risk_Score = risk_score,
  Risk_Level = risk_level
)

print(data)

# Risk Assessment Bar Chart

barplot(risk_score,
        names.arg = threats,
        col = c("orange", "red", "red", "yellow", "orange"),
        main = "Security Risk Assessment",
        xlab = "Security Threats",
        ylab = "Risk Score",
        ylim = c(0, 25),
        las = 2)

# Risk Matrix Simulation

matrix <- matrix(0, nrow = 5, ncol = 5)

for (i in 1:length(likelihood)) {
  matrix[likelihood[i], impact[i]] <-
    matrix[likelihood[i], impact[i]] + 1
}

image(1:5, 1:5, matrix,
      col = c("lightgreen", "yellow", "orange", "red"),
      main = "Security Risk Matrix",
      xlab = "Impact",
      ylab = "Likelihood",
      axes = FALSE)

axis(1, at = 1:5, labels = 1:5)
axis(2, at = 1:5, labels = 1:5)
box()
