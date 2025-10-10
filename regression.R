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

chud2010 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/chud2010.csv", show_col_types = FALSE)
cirshud2015 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2015.csv", show_col_types = FALSE)
cirshud2020 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2020.csv", show_col_types = FALSE)
counties2010 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2010.csv", show_col_types = FALSE)
counties2015 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2015.csv", show_col_types = FALSE)
counties2020 <- read_csv("C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2020.csv", show_col_types = FALSE)

data_scaled1 <- cirshud2015 %>%
  mutate(across(where(is.numeric), scale))
model1 <- lm(inflow_returns_1015 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled1)
summary(model1)
plot(model1, which = 1)
plot(model1, which = 2)
vif(model1)
bptest(model1)

data_scaled2 <- cirshud2020 %>%
  mutate(across(where(is.numeric), scale))
model2 <- lm(inflow_returns_1520 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled2)
summary(model2)
plot(model2, which = 1)
plot(model2, which = 2)
vif(model2)
bptest(model2)

data_scaled3 <- counties2015 %>%
  mutate(across(where(is.numeric), scale))
model3 <- lm(inflow_returns_1015 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled3)
summary(model3)
plot(model3, which = 1)
plot(model3, which = 2)
vif(model3)
bptest(model3)

data_scaled4 <- counties2020 %>%
  mutate(across(where(is.numeric), scale))
model4 <- lm(inflow_returns_1520 ~ median_gross_rent + (median_gross_rent / median_household_income) + `Summary of All HUD Programs_total_units` +
               median_household_income + pct_renter_occupied_units + (black_or_african_american_alone / total_pop) + (asian_alone / total_pop) + (two_or_more_races / total_pop), data = data_scaled4)
summary(model4)
plot(model4, which = 1)
plot(model4, which = 2)
vif(model4)
bptest(model4)

AIC(model1, model2, model3, model4)

