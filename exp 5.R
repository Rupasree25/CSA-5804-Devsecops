
# Threat Propagation Simulation and Attack Surface Analysis

nodes <- c("Server", "Database", "User PC",
           "Web App", "Firewall", "Cloud")

connections <- matrix(c(
  1, 2,
  1, 3,
  1, 4,
  4, 5,
  4, 6,
  5, 6,
  3, 4
), ncol = 2, byrow = TRUE)

risk <- c(5, 4, 3, 5, 2, 4)

# Initial Threat
infected <- c(1)

# Threat Propagation
for (step in 1:3) {
  new_infected <- infected
  
  for (i in 1:nrow(connections)) {
    if (connections[i, 1] %in% infected) {
      new_infected <- c(new_infected,
                        connections[i, 2])
    }
    if (connections[i, 2] %in% infected) {
      new_infected <- c(new_infected,
                        connections[i, 1])
    }
  }
  
  infected <- unique(new_infected)
}

status <- ifelse(1:length(nodes) %in% infected,
                 "Affected", "Safe")

data <- data.frame(
  Node = nodes,
  Risk = risk,
  Status = status
)

print(data)

# Attack Surface Analysis
barplot(risk,
        names.arg = nodes,
        col = ifelse(status == "Affected",
                     "red", "lightgreen"),
        main = "Attack Surface Risk Analysis",
        xlab = "Network Nodes",
        ylab = "Risk Score",
        ylim = c(0, 6),
        las = 2)

# Threat Propagation Visualization
plot(1:6, risk,
     type = "n",
     xlim = c(0, 7),
     ylim = c(0, 7),
     main = "Threat Propagation Simulation",
     xlab = "Network Nodes",
     ylab = "Risk Level",
     xaxt = "n")

axis(1, at = 1:6, labels = nodes, las = 2)

for (i in 1:nrow(connections)) {
  a <- connections[i, 1]
  b <- connections[i, 2]
  
  segments(a, risk[a], b, risk[b],
           col = "blue", lwd = 2)
}

points(1:6, risk,
       pch = 19,
       cex = 2,
       col = ifelse(status == "Affected",
                    "red", "green"))

text(1:6, risk,
     labels = nodes,
     pos = 3, cex = 0.8)
