
# Comparative Analysis of DevOps and DevSecOps

approach <- c("DevOps", "DevSecOps")

development_time <- c(10, 12)
security_testing <- c(40, 90)
vulnerabilities <- c(15, 4)
deployment_efficiency <- c(85, 95)

data <- data.frame(
  Approach = approach,
  Development_Time = development_time,
  Security_Testing = security_testing,
  Vulnerabilities = vulnerabilities,
  Deployment_Efficiency = deployment_efficiency
)

print(data)

par(mfrow = c(2, 2))

barplot(data$Development_Time,
        names.arg = approach,
        col = c("orange", "blue"),
        main = "Development Time",
        ylab = "Days")

barplot(data$Security_Testing,
        names.arg = approach,
        col = c("orange", "blue"),
        main = "Security Testing",
        ylab = "Security Percentage")

barplot(data$Vulnerabilities,
        names.arg = approach,
        col = c("orange", "blue"),
        main = "Vulnerabilities",
        ylab = "Number of Vulnerabilities")

barplot(data$Deployment_Efficiency,
        names.arg = approach,
        col = c("orange", "blue"),
        main = "Deployment Efficiency",
        ylab = "Efficiency Percentage")

par(mfrow = c(1, 1))
