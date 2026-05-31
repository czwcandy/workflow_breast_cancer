library(tidyverse)
library(rsample)
cancer <- read.csv(
  "data/raw/wdbc.data"
)
glimpse(cancer)

colnames(cancer) <- c( "id", "diagnosis",
                       "radius_mean", "texture_mean", "perimeter_mean", "area_mean",
                       "smoothness_mean", "compactness_mean", "concavity_mean",
                       "concave_points_mean", "symmetry_mean", "fractal_dimension_mean",
                       "radius_se", "texture_se", "perimeter_se", "area_se",
                       "smoothness_se", "compactness_se", "concavity_se",
                       "concave_points_se", "symmetry_se", "fractal_dimension_se",
                       "radius_worst", "texture_worst", "perimeter_worst", "area_worst",
                       "smoothness_worst", "compactness_worst", "concavity_worst",
                       "concave_points_worst", "symmetry_worst", "fractal_dimension_worst"
)

cancer <- cancer %>% select (-id) %>% mutate(diagnosis = as.factor (diagnosis))

set.seed(2026)

data_split <- cancer %>% initial_split(prop =0.7)
train <- training (data_split)
test <- testing(data_split)

 



