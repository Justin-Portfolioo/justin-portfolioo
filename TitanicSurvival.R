data_dir <- paste0("C:/Users/justi/Downloads/DSS445")
data_file <- file.path(data_dir, "titanic.csv")
if (!file.exists(data_file)) {
  stop("Save titanic.csv in data_dir, or edit data_dir.")
}
titanic <- read.csv(data_file)

titanic$GenderMale <- as.numeric(titanic$Sex == 'male')

head(titanic)
str(titanic)
summary(titanic)
nrow(titanic)
colSums(is.na(titanic))

titanic$Age[is.na(titanic$Age)] <- median(titanic$Age, na.rm = TRUE)

table(titanic$Survived)
prop.table(table(titanic$Survived))

titanic$Southampton <- as.numeric(titanic$Embarked == 'S')
titanic$Cherbourg <- as.numeric(titanic$Embarked == 'C')
titanic$Queenstown <- as.numeric(titanic$Embarked == 'Q')

titanic$Pclass <- factor(titanic$Pclass)
summary(titanic)

model_logistic <- glm(Survived ~ Pclass + GenderMale + Age + SibSp + Southampton +
                        Parch + Fare + Cherbourg + Queenstown,
                      data = titanic, family = binomial(link = 'logit'))
summary(model_logistic)

model_step <- glm(Survived ~ Pclass + GenderMale + Age + SibSp,
                      data = titanic, family = binomial(link = 'logit'))
summary(model_step)

exp(coef(model_step))

100*(exp(coef(model_step)["Pclass2"])-1)
100*(exp(coef(model_step)["Pclass3"])-1)
100*(exp(coef(model_step)["GenderMale"])-1)
100*(exp(coef(model_step)["Age"])-1)
100*(exp(coef(model_step)["SibSp"])-1)

titanic$PredictedProbability <- predict(model_step, type = "response")
titanic$PredictedClass <- ifelse(titanic$PredictedProbability >= .50, 1, 0)
head(titanic[, c("Survived", "PredictedProbability", "PredictedClass")])
results <- table(Actual = factor(titanic$Survived, levels = c(0,1)), 
                 Predicted = factor(titanic$PredictedClass, levels = c(0,1)))
results

sensitivity <- results[2, 2] / sum(results[2, ])
specificity <- results[1, 1] / sum(results[1, ])
sensitivity
specificity

jack <- data.frame(
  Pclass = factor(3, levels = levels(titanic$Pclass)), GenderMale = 1, Age = 23, 
  SibSp = 0, Parch = 0, Queenstown = 1)
predict(model_step, newdata = jack, type = "response")

passenger_id <- 238  # Replace 1 with your PassengerId
# Look up the passenger by ID in the original dataset
my_passenger <- titanic[titanic$PassengerId == passenger_id, ]
if (nrow(my_passenger) == 0) {
  stop("PassengerId not found. Enter an ID from titanic$PassengerId.")
}
# Show the passenger's full row
print(my_passenger)


