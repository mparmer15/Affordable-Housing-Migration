library(tidyverse)
library(dplyr)
library(ggplot2)
library(readr)
library(purrr)
library(tinytex)
library(corrplot)
library(sf)
library(FactoMineR)
library(factoextra)
library(lmtest)
library(sandwich)
library(stargazer)

cirshud2010 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2010.csv", show_col_types = FALSE)
cirshud2015 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2015.csv", show_col_types = FALSE)
cirshud2020 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2020.csv", show_col_types = FALSE)
counties2010 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2010.csv", show_col_types = FALSE)
counties2015 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2015.csv", show_col_types = FALSE)
counties2020 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2020.csv", show_col_types = FALSE)

data_scaled1 <- cirshud2010 %>%
  mutate(across(where(is.numeric), scale))
model1 <- lm(inflow_returns_1015 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pop_below_poverty_level + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled1)
summary(model1)
plot(model1, which = 1)
plot(model1, which = 2)
bptest(model1)
coeftest(model1, vcov = vcovHC(model1, type = "HC1"))

data_scaled2 <- cirshud2015 %>%
  mutate(across(where(is.numeric), scale))
model2 <- lm(inflow_returns_1520 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pop_below_poverty_level + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled2)
summary(model2)
plot(model2, which = 1)
plot(model2, which = 2)
bptest(model2)
coeftest(model2, vcov = vcovHC(model2, type = "HC1"))

data_scaled3 <- cirshud2020 %>%
  mutate(across(where(is.numeric), scale))
model3 <- lm(inflow_returns_10yr ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pop_below_poverty_level + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled3)
summary(model3)
plot(model3, which = 1)
plot(model3, which = 2)
bptest(model3)
coeftest(model3, vcov = vcovHC(model3, type = "HC1"))

data_scaled4 <- counties2010 %>%
  mutate(across(where(is.numeric), scale))
model4 <- lm(inflow_returns_1015 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pop_below_poverty_level + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled4)
summary(model4)
plot(model4, which = 1)
plot(model4, which = 2)
bptest(model4)
coeftest(model4, vcov = vcovHC(model4, type = "HC1"))

data_scaled5 <- counties2015 %>%
  mutate(across(where(is.numeric), scale))
model5 <- lm(inflow_returns_1520 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pop_below_poverty_level + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled5)
summary(model5)
plot(model5, which = 1)
plot(model5, which = 2)
bptest(model5)
coeftest(model5, vcov = vcovHC(model5, type = "HC1"))

data_scaled6 <- counties2020 %>%
  mutate(across(where(is.numeric), scale))
model6 <- lm(inflow_returns_10yr ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pop_below_poverty_level + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled6)
summary(model6)
plot(model6, which = 1)
plot(model6, which = 2)
bptest(model6)
coeftest(model6, vcov = vcovHC(model6, type = "HC1"))

AIC(model1, model2, model3, model4, model5, model6)

