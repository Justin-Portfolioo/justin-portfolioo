packages <- c("data.table", "plotly", "pROC")
missing_packages <- packages[!vapply(packages, requireNamespace,
                                     logical(1), quietly = TRUE)]
if (length(missing_packages) > 0) install.packages(missing_packages)

library(data.table) # Efficiently handles large datasets and data manipulation
library(ggplot2)    # Creates graphs and visualizations
library(plotly)     # Creates interactive graphs and visualizations
library(pROC)       # Evaluates model performance using ROC curves and AUC
library(mgcv)       # Builds Generalized Additive Models (GAMs)

setwd("C:/Users/justi/Downloads/DSS445Final")

nhl_data <- fread("shots_2021-2025.csv")

dim(nhl_data)
colnames(nhl_data)

# Select variables for the project
# Create a smaller dataset
model_variables <- c(
  "season", "goal", "shotDistance", "shotAngle",
  "shotType", "shotOnEmptyNet", "shotRebound",
  "shotRush", "offWing", "period", "isPlayoffGame",
  "lastEventCategory", "distanceFromLastEvent",
  "speedFromLastEvent", "shooterLeftRight",
  "shooterTimeOnIce"
)

nhl_project <- nhl_data[, ..model_variables]

# Correct empty shotType
table(nhl_data$shotType)
nhl_project$shotType <- as.character(nhl_project$shotType)
nhl_project$shotType[trimws(nhl_project$shotType) == ""] <- "UNKNOWN"

# Convert categorical variables to factors
nhl_project$shotType <- as.factor(nhl_project$shotType)

nhl_project$lastEventCategory <- as.factor(
  nhl_project$lastEventCategory
)

nhl_project$shooterLeftRight <- as.factor(
  nhl_project$shooterLeftRight
)

# Check cleaned data
dim(nhl_project)
summary(nhl_project)

# Percentage of shots that result in goals
mean(nhl_project$goal == 1) * 100

# Number of goals and non-goals
table(nhl_project$goal)

# Histogram of shot distances
ggplot(nhl_project, aes(x = shotDistance)) +
  geom_histogram(bins = 30, fill = "green", color = "black") +
  labs(
    title = "Distribution of NHL Shot Distances",
    x = "Shot Distance",
    y = "Number of Shots"
  )

# Shot distance compared to whether a goal was scored
ggplot(nhl_project, aes(x = factor(goal), y = shotDistance, fill = factor(goal))) +
  geom_boxplot() +
  labs(
    title = "Shot Distance by Goal Outcome",
    x = "Goal (0 = No, 1 = Yes)",
    y = "Shot Distance"
  ) + scale_fill_manual(
    values = c("steelblue", "orange"),
    guide = "none"
  )

# Goal percentage by shot type
ggplot(goal_by_type, aes(x = shotType, y = goal)) +
  geom_col(fill = "purple") +
  labs(
    title = "Goal Percentage by Shot Type",
    x = "Shot Type",
    y = "Goal Percentage"
  )

# Training data: 2021-2024
train_data <- subset(nhl_project, season < 2025)

# Testing data: 2025
test_data <- subset(nhl_project, season == 2025)

# Check sample sizes
dim(train_data)
dim(test_data)

# Basic logistic regression
model1 <- glm(
  goal ~ shotDistance + shotAngle + shotType,
  data = train_data,
  family = binomial
)

# Model results
summary(model1)

# Predict goal probabilities
pred1 <- predict(
  model1,
  newdata = test_data,
  type = "response"
)

# Expanded logistic regression
model2 <- glm(
  goal ~ shotDistance + shotAngle + shotType +
    shotOnEmptyNet + shotRebound + shotRush +
    offWing + period + isPlayoffGame +
    lastEventCategory + distanceFromLastEvent +
    speedFromLastEvent + shooterLeftRight +
    shooterTimeOnIce,
  data = train_data,
  family = binomial
)

# Model results
summary(model2)

# Predict goal probabilities
pred2 <- predict(
  model2,
  newdata = test_data,
  type = "response"
)

# Generalized Additive Model
model3 <- bam(
  goal ~
    s(shotDistance) +
    s(shotAngle) +
    shotType +
    shotOnEmptyNet +
    shotRebound +
    shotRush +
    offWing +
    period +
    isPlayoffGame +
    lastEventCategory +
    distanceFromLastEvent +
    speedFromLastEvent +
    shooterLeftRight +
    shooterTimeOnIce,
  data = train_data,
  family = binomial,
  method = "fREML",
  discrete = TRUE
)

# Model results
summary(model3)

# Predict goal probabilities
pred3 <- predict(
  model3,
  newdata = test_data,
  type = "response"
)

# Interaction Logistic Regression
model4 <- glm(
  goal ~ shotDistance * shotAngle + shotType +
    shotOnEmptyNet + shotRebound + shotRush +
    offWing + period + isPlayoffGame +
    lastEventCategory + distanceFromLastEvent +
    speedFromLastEvent + shooterLeftRight +
    shooterTimeOnIce,
  data = train_data,
  family = binomial
)
summary(model4)

pred4 <- predict(
  model4,
  newdata = test_data,
  type = "response")

# Calculate AUC for each model
roc1 <- roc(test_data$goal, pred1, quiet = TRUE)
roc2 <- roc(test_data$goal, pred2, quiet = TRUE)
roc3 <- roc(test_data$goal, pred3, quiet = TRUE)
roc4 <- roc(test_data$goal, pred4, quiet = TRUE)

# Plot ROC curves for all four models
plot(roc1, col = "blue", main = "ROC Curve Comparison")
plot(roc2, col = "red", add = TRUE)
plot(roc3, col = "green", add = TRUE)
plot(roc4, col = "purple", add = TRUE)

legend(
  "bottomright",
  legend = c(
    "Model 1: Basic Logistic",
    "Model 2: Expanded Logistic",
    "Model 3: GAM",
    "Model 4: Interaction Logistic"
  ),
  col = c("blue", "red", "green", "purple"),
  lty = 1
)

# Calculate Brier scores
brier1 <- mean((test_data$goal - pred1)^2)
brier2 <- mean((test_data$goal - pred2)^2)
brier3 <- mean((test_data$goal - pred3)^2)
brier4 <- mean((test_data$goal - pred4)^2)

# Compare model performance
model_comparison <- data.frame(
  Model = c(
    "Model 1: Basic Logistic",
    "Model 2: Expanded Logistic",
    "Model 3: GAM",
    "Model 4: Interaction Logistic"
  ),
  AUC = c(
    auc(roc1),
    auc(roc2),
    auc(roc3),
    auc(roc4)
  ),
  Brier_Score = c(
    brier1,
    brier2,
    brier3,
    brier4
  )
)
model_comparison

# Function to calculate classification metrics
evaluate_model <- function(actual, predicted, threshold = 0.10) {
  predicted_class <- ifelse(predicted >= threshold, 1, 0)
  confusion <- table(
    Actual = actual,
    Predicted = predicted_class
  )
  accuracy <- mean(predicted_class == actual)
  precision <- sum(predicted_class == 1 & actual == 1) /
    max(sum(predicted_class == 1), 1)
  recall <- sum(predicted_class == 1 & actual == 1) /
    max(sum(actual == 1), 1)
  print(confusion)
  return(c(
    Accuracy = accuracy,
    Precision = precision,
    Recall = recall
  ))
}

# Evaluate each model
evaluate_model(test_data$goal, pred1)
evaluate_model(test_data$goal, pred2)
evaluate_model(test_data$goal, pred3)
evaluate_model(test_data$goal, pred4)

# Add predictions to testing data
test_data$predicted_xG <- pred3

# Add additional variables needed for player analysis and visualization
test_data$shooterName <- nhl_data$shooterName[
  nhl_data$season == 2025
]
test_data$arenaAdjustedXCord <- nhl_data$arenaAdjustedXCord[
  nhl_data$season == 2025
]
test_data$arenaAdjustedYCord <- nhl_data$arenaAdjustedYCord[
  nhl_data$season == 2025
]
# Calculate player statistics
player_results <- test_data[
  !is.na(shooterName),
  .(
    Shots = .N,
    Goals = sum(goal),
    ExpectedGoals = sum(predicted_xG)
  ),
  by = shooterName
]

# Only include players with at least 100 shots
player_results <- player_results[Shots >= 100]

# Calculate goals above expected
player_results$GoalsAboveExpected <-
  player_results$Goals - player_results$ExpectedGoals

# Sort players by goals above expected
setorder(player_results, -GoalsAboveExpected)

# Display top 15 players
head(player_results, 15)

# Display players with the lowest goals above expected
tail(player_results, 15)

# Select a sample of 5,000 shots
set.seed(445)

shot_sample <- test_data[
  sample(.N, min(5000, .N))
]

# Interactive shot visualization
plot_ly(
  data = shot_sample,
  x = ~arenaAdjustedXCord,
  y = ~arenaAdjustedYCord,
  color = ~predicted_xG,
  colors = colorRamp(c("blue", "yellow", "red")),
  type = "scatter",
  mode = "markers",
  text = ~paste(
    "Shot Type:", shotType,
    "<br>Shot Distance:", shotDistance,
    "<br>Actual Goal:", goal,
    "<br>Predicted xG:", round(predicted_xG, 3)
  ),
  hoverinfo = "text"
) %>%
  layout(
    title = "Interactive NHL Shot Locations and Expected Goals",
    xaxis = list(title = "Rink X Coordinate"),
    yaxis = list(title = "Rink Y Coordinate")
  )


