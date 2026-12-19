#Load required libraries
library(haven)
library(ggplot2)
library(stringr)
library(dplyr)
library(readxl)
library(BradleyTerry2)

#Load pairwise comparison results
results <- read.csv("all_country_comparisons.csv")

#Standardize responses from pairwise comparisons
results$Winner <- ifelse(
  str_starts(results$Winner, fixed(results$Country.A)), results$Country.A,
  ifelse(str_starts(results$Winner, fixed(results$Country.B)), results$Country.B,
         ifelse(str_starts(results$Winner, "Tie"), "Tie", NA)))

head(results)

names(results)

#Determine winners using majority voting across the three model runs
overall_winners <- results |>
  group_by(Country.A, Country.B) |>
  summarise(
    winner_a = sum(Winner == Country.A, na.rm = TRUE),
    winner_b = sum(Winner == Country.B, na.rm = TRUE),
    tie = sum(Winner == "Tie", na.rm = TRUE),
    Overall_Winner = case_when(
      winner_a >= 2 ~ first(Country.A),
      winner_b >= 2 ~ first(Country.B),
      TRUE ~ "Tie"),
    .groups = "drop")

#Convert comparison outcomes to scores
overall_winners$a_winner <- ifelse(overall_winners$Overall_Winner == overall_winners$Country.A, 1,
                                   ifelse(overall_winners$Overall_Winner == "Tie", 0.5, 0))
overall_winners$b_winner <- ifelse(overall_winners$Overall_Winner == overall_winners$Country.B, 1,
                                   ifelse(overall_winners$Overall_Winner == "Tie", 0.5, 0))

countries <- sort(unique(c(overall_winners$Country.A, overall_winners$Country.B)))
overall_winners$Country.A <- factor(overall_winners$Country.A, levels = countries)
overall_winners$Country.B <- factor(overall_winners$Country.B, levels = countries)

#Fit the Bradley-Terry model to estimate a country's restrictiveness
fit <- BTm(
  cbind(a_winner, b_winner),
  player1 = Country.A,
  player2 = Country.B,
  id = "country",
  br = TRUE,
  data = overall_winners)

summary(fit)

#Create and rank estimated country abilities
abilities <- BTabilities(fit)

rankings <- as.data.frame(abilities)
rankings$country <- rownames(rankings)
rankings <- rankings[order(rankings$ability, decreasing = TRUE), ]
rankings$Rank <- rank(-round(rankings$ability, 6), ties.method = "min")

rankings <- rankings[, c("Rank", "country", "ability", "s.e.")]
rownames(rankings) <- NULL

print(rankings)
write.csv(rankings, "Total Country Rankings.csv", row.names = FALSE)

#Create a bar chart with estimated country restrictiveness rankings
barplot(
  rankings$ability,
  names.arg = rankings$country,
  horiz = TRUE,
  las = 1,
  main = "Bradley-Terry Country Rankings",
  xlab = "Estimated Restrictiveness",
  cex.names = 0.7)

#Load Hurka and Knill gun control scores for validation
gun_control <- read_dta("gun_control_rg_2020.dta")

ggplot(
  subset(gun_control, Year == 2010),
  aes(x = reorder(Country, GUN_CONTROL), y = GUN_CONTROL)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Gun Control Scores by Country (2010)",
    x = "Country",
    y = "Gun Control Score") +
  theme_minimal()

#Prepare the data from Hurka and Knill's rankings for comparison
hurka_knill <- subset(gun_control, Year == 2010)
hurka_knill$Country[hurka_knill$Country == "England & Wales"] <- "United Kingdom"
hurka_knill <- hurka_knill[c("Country", "GUN_CONTROL")]
hurka_knill <- hurka_knill[order(hurka_knill$GUN_CONTROL, decreasing = TRUE), ]
hurka_knill$Rank <- rank(-hurka_knill$GUN_CONTROL, ties.method = "min")

comparison <- merge(
  hurka_knill,
  rankings,
  by.x = "Country",
  by.y = "country")

#Compare country rankings using Spearman and Kendall rank correlations
spearman <- cor.test(
  comparison$Rank.x,
  comparison$Rank.y,
  method = "spearman",
  exact = FALSE)

kendall <- cor.test(
  comparison$Rank.x,
  comparison$Rank.y,
  method = "kendall",
  exact = FALSE)

spearman
kendall

#Load firearm outcome and population data
firearm_outcomes <- read_excel("Firearm_Related_Outcomes.xlsx")
population_data <- read.csv("UN Population Data.csv")

population_data <- population_data |>
  select(Location, Value)

#Merge country rankings with firearm outcomes and population data
firearm_outcomes_merged <- merge(
  rankings,
  firearm_outcomes,
  by.x = "country",
  by.y = "Country")

firearm_outcomes_merged <- merge(
  firearm_outcomes_merged,
  population_data,
  by.x = "country",
  by.y = "Location")

firearm_outcomes_merged <- firearm_outcomes_merged |>
  mutate(
    Illicit_Firearms_Per_100k = (`Estimated Number of Illicit Firearms (2017)`/Value) * 100000,
    Firearm_Deaths_Per_100k = (`Total Number of Firearm Deaths (2017)`/Value) * 100000)

#Examine the relationship between country restrictiveness and illicit and unregisetered firearms
illicit_firearm_regression <- lm(
  Illicit_Firearms_Per_100k ~ ability,
  data = firearm_outcomes_merged)

summary(illicit_firearm_regression)

#Examine the relationship between country restrictiveness and firearm-related deaths
firearms_deaths_regression <- lm(
  Firearm_Deaths_Per_100k ~ ability,
  data = firearm_outcomes_merged)

summary(firearms_deaths_regression)
