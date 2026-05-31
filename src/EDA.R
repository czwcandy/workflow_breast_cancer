# have a glimpse for the dataset

glimpse(cancer)
# check NA value 
colSums(is.na(cancer))

# check class balance 
table(cancer$diagnosis)
prop.table(table(cancer$diagnosis))

summary(cancer)

library(ggplot2)

ggplot(cancer, aes(diagnosis)) +
  geom_bar()

ggplot(cancer, aes(x = radius_mean, fill = diagnosis)) +
  geom_density(alpha = 0.4)
