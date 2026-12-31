
# DevSecOps Lifecycle Visualization

stages <- c("PLAN", "CODE", "BUILD", "TEST",
            "RELEASE", "DEPLOY", "OPERATE", "MONITOR")

colors <- rainbow(8)

plot(1:8, rep(5, 8), type = "n",
     xlim = c(0, 9), ylim = c(1, 9),
     axes = FALSE, xlab = "", ylab = "",
     main = "DevSecOps Lifecycle Workflow")

for (i in 1:8) {
  rect(i - 0.4, 4.5, i + 0.4, 5.5,
       col = colors[i], border = "black", lwd = 2)
  
  text(i, 5, stages[i], cex = 0.8, font = 2)
  
  if (i < 8) {
    arrows(i + 0.4, 5, i + 0.6, 5,
           length = 0.12, lwd = 2)
  }
}

text(4.5, 3,
     "Security is integrated at every stage",
     col = "red", cex = 1.2, font = 2)

text(4.5, 2,
     "Continuous Development + Continuous Security",
     col = "blue", cex = 1, font = 2)
