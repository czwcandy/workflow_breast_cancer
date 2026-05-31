## scale the datasets 

train_x <- train %>% select(-diagnosis)
test_x  <- test %>% select(-diagnosis)

train_y <- train$diagnosis
test_y  <- test$diagnosis

train_scaled <- scale(train_x)

center <- attr(train_scaled, "scaled:center")
scale_vals <- attr(train_scaled, "scaled:scale")


# scale test dataset

test_scaled<- scale(
  test_x,
  center = center,
  scale = scale_vals
)

train_scaled <- data.frame(train_scaled)
test_scaled  <- data.frame(test_scaled)

train_scaled$diagnosis <- train_y
test_scaled$diagnosis  <- test_y


# tune K
library(caret)
trainControl <- trainControl(method="repeatedcv", number=10, repeats=3)
metric <- "Accuracy"

set.seed(2026)
grid <- expand.grid(.k=seq(1,20,by=1))
fit.knn <- train(diagnosis~., data=train_scaled, method="knn", 
                 metric=metric, tuneGrid=grid, trControl=trainControl)
# best k
fit.knn$bestTune
plot(fit.knn)

# predict on test data
pred <- predict(fit.knn, newdata = test_scaled)
confusionMatrix(pred, test_scaled$diagnosis)

