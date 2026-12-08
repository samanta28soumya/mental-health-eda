install.packages(c("tidyverse", "corrplot", "skimr"))
library(tidyverse)
library(corrplot)
library(skimr)

df <- read.csv("mental_health_extended.csv")
dim(df)
summary(df)
colSums(is.na(df))

ggplot(df, aes(x=Sleep_Hours, y=Anxiety_Score)) +
  geom_point(alpha=0.5, color="blue") + geom_smooth(color="red") +
  labs(title="Sleep Hours vs Anxiety Score")

ggplot(df, aes(x=Gender, y=Depression_Score, fill=Gender)) +
  geom_boxplot() + labs(title="Gender vs Depression")

ggplot(df, aes(x=Loneliness_Score, y=Life_Satisfaction_Score)) +
  geom_point(alpha=0.5) + geom_smooth() +
  labs(title="Loneliness vs Life Satisfaction")

num <- df[, sapply(df, is.numeric)]
corrplot(cor(num, use="complete.obs"), method="color", type="upper")

write.csv(df, "output/cleaned_data.csv", row.names=FALSE)
