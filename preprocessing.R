library(tidyverse)
library(dplyr)
library(ggplot2)
library(readr)

#US Census Bureau ACS Data
mr2010 <- read.csv("C:/Users/Meghan Parmer/Downloads/medianrent2010/ACSDT5Y2010.B25111-Data.csv", skip = 1, header = TRUE, sep = ",")
mr2015 <- read.csv("C:/Users/Meghan Parmer/Downloads/medianrent/ACSDT5Y2015.B25111-Data.csv", skip = 1, header = TRUE, sep = ",")
mr2020 <- read.csv("C:/Users/Meghan Parmer/Downloads/medianrent/ACSDT5Y2020.B25111-Data.csv", skip = 1, header = TRUE, sep = ",")
tr2010 <- read.csv("C:/Users/Meghan Parmer/Downloads/totalandrent/ACSDP5Y2010.DP04-Data.csv", skip = 1, header = TRUE, sep = ",")
tr2015 <- read.csv("C:/Users/Meghan Parmer/Downloads/totalandrent/ACSDP5Y2015.DP04-Data.csv", skip = 1, header = TRUE, sep = ",")
tr2020 <- read.csv("C:/Users/Meghan Parmer/Downloads/totalandrent/ACSDP5Y2020.DP04-Data.csv", skip = 1, header = TRUE, sep = ",")
mi2010 <- read.csv("C:/Users/Meghan Parmer/Downloads/medianincome/ACSDT5Y2010.B19013-Data.csv", skip = 1, header = TRUE, sep = ",")
mi2015 <- read.csv("C:/Users/Meghan Parmer/Downloads/medianincome/ACSDT5Y2015.B19013-Data.csv", skip = 1, header = TRUE, sep = ",")
mi2020 <- read.csv("C:/Users/Meghan Parmer/Downloads/medianincome/ACSDT5Y2020.B19013-Data.csv", skip = 1, header = TRUE, sep = ",")
r2010 <- read.csv("C:/Users/Meghan Parmer/Downloads/race/ACSDT5Y2010.B02001-Data.csv", skip = 1, header = TRUE, sep = ",")
r2015 <- read.csv("C:/Users/Meghan Parmer/Downloads/race/ACSDT5Y2015.B02001-Data.csv", skip = 1, header = TRUE, sep = ",")
r2020 <- read.csv("C:/Users/Meghan Parmer/Downloads/race/ACSDT5Y2020.B02001-Data.csv", skip = 1, header = TRUE, sep = ",")
as2010 <- read.csv("C:/Users/Meghan Parmer/Downloads/ageandsex/ACSDT5Y2010.B01001-Data.csv", skip = 1, header = TRUE, sep = ",")
as2015 <- read.csv("C:/Users/Meghan Parmer/Downloads/ageandsex/ACSDT5Y2015.B01001-Data.csv", skip = 1, header = TRUE, sep = ",")
as2020 <- read.csv("C:/Users/Meghan Parmer/Downloads/ageandsex/ACSDT5Y2020.B01001-Data.csv", skip = 1, header = TRUE, sep = ",")
p2010 <- read.csv("C:/Users/Meghan Parmer/Downloads/povertystatus1/ACSST1Y2010.S1701-Data.csv", skip = 1, header = TRUE, sep = ",")
p2015 <- read.csv("C:/Users/Meghan Parmer/Downloads/povertystatus/ACSST5Y2015.S1701-Data.csv", skip = 1, header = TRUE, sep = ",")
p2020 <- read.csv("C:/Users/Meghan Parmer/Downloads/povertystatus/ACSST5Y2020.S1701-Data.csv", skip = 1, header = TRUE, sep = ",")

#US IRS Migration Data
irs1011 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1011.csv", show_col_types = FALSE)
irs1011 <- rename_all(irs1011, ~ str_c(., "_1"))
irs1011 <- rename(irs1011, county_code = county_code_1)
irs1112 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1112.csv", show_col_types = FALSE)
irs1112 <- rename_all(irs1112, ~ str_c(., "_2"))
irs1112 <- rename(irs1112, county_code = county_code_2)
irs1213 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1213.csv", show_col_types = FALSE)
irs1213 <- rename_all(irs1213, ~ str_c(., "_3"))
irs1213 <- rename(irs1213, county_code = county_code_3)
irs1314 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1314.csv", show_col_types = FALSE)
irs1314 <- rename_all(irs1314, ~ str_c(., "_4"))
irs1314 <- rename(irs1314, county_code = county_code_4)
irs1415 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1415.csv", show_col_types = FALSE)
irs1415 <- rename_all(irs1415, ~ str_c(., "_5"))
irs1415 <- rename(irs1415, county_code = county_code_5)
irs1516 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1516.csv", show_col_types = FALSE)
irs1516 <- rename_all(irs1516, ~ str_c(., "_6"))
irs1516 <- rename(irs1516, county_code = county_code_6)
irs1617 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1617.csv", show_col_types = FALSE)
irs1617 <- rename_all(irs1617, ~ str_c(., "_7"))
irs1617 <- rename(irs1617, county_code = county_code_7)
irs1718 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1718.csv", show_col_types = FALSE)
irs1718 <- rename_all(irs1718, ~ str_c(., "_8"))
irs1718 <- rename(irs1718, county_code = county_code_8)
irs1819 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1819.csv", show_col_types = FALSE)
irs1819 <- rename_all(irs1819, ~ str_c(., "_9"))
irs1819 <- rename(irs1819, county_code = county_code_9)
irs1920 <- read_csv("C:/Users/Meghan Parmer/Downloads/county_migration1920.csv", show_col_types = FALSE)
irs1920 <- rename_all(irs1920, ~ str_c(., "_10"))
irs1920 <- rename(irs1920, county_code = county_code_10)

#US HUD Subsidized Housing Data
hud2010 <- read_csv("C:/Users/Meghan Parmer/Downloads/COUNTY_2010.csv", show_col_types = FALSE)
hud2015 <- read_csv("C:/Users/Meghan Parmer/Downloads/COUNTY_2015.csv", show_col_types = FALSE)
hud2020 <- read_csv("C:/Users/Meghan Parmer/Downloads/COUNTY_2020.csv", show_col_types = FALSE)

#US County Shapefile
county_shp <- county_shp <- st_read("C:/Users/Meghan Parmer/Downloads/counties/cb_2015_us_county_500k.shp")

#Select and Rename Columns
mr_sel <- c("Geography", "Geographic.Area.Name", "Estimate..Median.gross.rent..Total")
mr_sel2 <- c("Geography", "Geographic.Area.Name", "Estimate..Median.gross.rent.....Total.")
mr2010 <- mr2010[, mr_sel]
mr2015 <- mr2015[, mr_sel]
mr2020 <- mr2020[, mr_sel2]
mr2010 <- rename(mr2010, median_gross_rent = Estimate..Median.gross.rent..Total)
mr2015 <- rename(mr2015, median_gross_rent = Estimate..Median.gross.rent..Total)
mr2020 <- rename(mr2020, median_gross_rent = Estimate..Median.gross.rent.....Total.)
tr_sel <- c("Geography", "Geographic.Area.Name", "Estimate..HOUSING.OCCUPANCY..Total.housing.units", "Estimate..HOUSING.TENURE..Renter.occupied",
            "Percent..HOUSING.TENURE..Renter.occupied", "Estimate..HOUSING.TENURE..Owner.occupied", "Percent..HOUSING.TENURE..Owner.occupied", 
            "Estimate..HOUSING.TENURE..Occupied.housing.units", "Percent..HOUSING.TENURE..Occupied.housing.units")
tr_sel2 <- c("Geography", "Geographic.Area.Name", "Estimate..HOUSING.OCCUPANCY..Total.housing.units", "Estimate..HOUSING.TENURE..Occupied.housing.units..Renter.occupied", 
             "Estimate..HOUSING.TENURE..Occupied.housing.units..Owner.occupied", "Estimate..HOUSING.TENURE..Occupied.housing.units", "Percent..HOUSING.TENURE..Occupied.housing.units", 
             "Percent..HOUSING.TENURE..Occupied.housing.units..Owner.occupied", "Percent..HOUSING.TENURE..Occupied.housing.units..Renter.occupied")                                                                                                                                              
tr2010 <- tr2010[, tr_sel]
tr2015 <- tr2015[, tr_sel2]
tr2020 <- tr2020[, tr_sel2]
tr2010 <- rename(tr2010, total_housing_units = Estimate..HOUSING.OCCUPANCY..Total.housing.units)
tr2010 <- rename(tr2010, total_occupied_units = Estimate..HOUSING.TENURE..Occupied.housing.units)
tr2010 <- rename(tr2010, owner_occupied_units = Estimate..HOUSING.TENURE..Owner.occupied)
tr2010 <- rename(tr2010, renter_occupied_units = Estimate..HOUSING.TENURE..Renter.occupied)
tr2010 <- rename(tr2010, pct_occupied_units = Percent..HOUSING.TENURE..Occupied.housing.units)
tr2010 <- rename(tr2010, pct_owner_occupied_units = Percent..HOUSING.TENURE..Owner.occupied)
tr2010 <- rename(tr2010, pct_renter_occupied_units = Percent..HOUSING.TENURE..Renter.occupied)
tr2015 <- rename(tr2015, total_housing_units = Estimate..HOUSING.OCCUPANCY..Total.housing.units)
tr2015 <- rename(tr2015, total_occupied_units = Estimate..HOUSING.TENURE..Occupied.housing.units)
tr2015 <- rename(tr2015, owner_occupied_units = Estimate..HOUSING.TENURE..Occupied.housing.units..Owner.occupied)
tr2015 <- rename(tr2015, renter_occupied_units = Estimate..HOUSING.TENURE..Occupied.housing.units..Renter.occupied)
tr2015 <- rename(tr2015, pct_occupied_units = Percent..HOUSING.TENURE..Occupied.housing.units)
tr2015 <- rename(tr2015, pct_owner_occupied_units = Percent..HOUSING.TENURE..Occupied.housing.units..Owner.occupied)
tr2015 <- rename(tr2015, pct_renter_occupied_units = Percent..HOUSING.TENURE..Occupied.housing.units..Renter.occupied)
tr2020 <- rename(tr2020, total_housing_units = Estimate..HOUSING.OCCUPANCY..Total.housing.units)
tr2020 <- rename(tr2020, total_occupied_units = Estimate..HOUSING.TENURE..Occupied.housing.units)
tr2020 <- rename(tr2020, owner_occupied_units = Estimate..HOUSING.TENURE..Occupied.housing.units..Owner.occupied)
tr2020 <- rename(tr2020, renter_occupied_units = Estimate..HOUSING.TENURE..Occupied.housing.units..Renter.occupied)
tr2020 <- rename(tr2020, pct_occupied_units = Percent..HOUSING.TENURE..Occupied.housing.units)
tr2020 <- rename(tr2020, pct_owner_occupied_units = Percent..HOUSING.TENURE..Occupied.housing.units..Owner.occupied)
tr2020 <- rename(tr2020, pct_renter_occupied_units = Percent..HOUSING.TENURE..Occupied.housing.units..Renter.occupied)
mi_sel1 <- c("Geography", "Geographic.Area.Name", "Estimate..Median.household.income.in.the.past.12.months..in.2010.inflation.adjusted.dollars.")
mi_sel2 <- c("Geography", "Geographic.Area.Name", "Estimate..Median.household.income.in.the.past.12.months..in.2015.Inflation.adjusted.dollars.")
mi_sel3 <- c("Geography", "Geographic.Area.Name", "Estimate..Median.household.income.in.the.past.12.months..in.2020.inflation.adjusted.dollars.")
mi2010 <- mi2010[, mi_sel1]
mi2015 <- mi2015[, mi_sel2]
mi2020 <- mi2020[, mi_sel3]
mi2010 <- rename(mi2010, median_household_income = Estimate..Median.household.income.in.the.past.12.months..in.2010.inflation.adjusted.dollars.)
mi2015 <- rename(mi2015, median_household_income = Estimate..Median.household.income.in.the.past.12.months..in.2015.Inflation.adjusted.dollars.)
mi2020 <- rename(mi2020, median_household_income = Estimate..Median.household.income.in.the.past.12.months..in.2020.inflation.adjusted.dollars.)
r_sel <- c("Geography", "Geographic.Area.Name", "Estimate..Total..White.alone", "Estimate..Total..Black.or.African.American.alone", 
           "Estimate..Total..American.Indian.and.Alaska.Native.alone", "Estimate..Total..Asian.alone", "Estimate..Total..Native.Hawaiian.and.Other.Pacific.Islander.alone",
           "Estimate..Total..Some.other.race.alone", "Estimate..Total..Two.or.more.races", "Estimate..Total..Two.or.more.races..Two.races.including.Some.other.race", 
           "Estimate..Total..Two.or.more.races..Two.races.excluding.Some.other.race..and.three.or.more.races")
r_sel2 <- c("Geography", "Geographic.Area.Name", "Estimate..Total...White.alone", "Estimate..Total...Black.or.African.American.alone", 
            "Estimate..Total...American.Indian.and.Alaska.Native.alone", "Estimate..Total...Asian.alone", "Estimate..Total...Native.Hawaiian.and.Other.Pacific.Islander.alone",
            "Estimate..Total...Some.other.race.alone", "Estimate..Total...Two.or.more.races.", "Estimate..Total...Two.or.more.races...Two.races.including.Some.other.race", 
            "Estimate..Total...Two.or.more.races...Two.races.excluding.Some.other.race..and.three.or.more.races")
r2010 <- r2010[, r_sel]
r2015 <- r2015[, r_sel]
r2020 <- r2020[, r_sel2]
r2010 <- rename(r2010, white_alone = Estimate..Total..White.alone)
r2010 <- rename(r2010, black_or_african_american_alone = Estimate..Total..Black.or.African.American.alone)
r2010 <- rename(r2010, american_indian_and_alaska_native_alone = Estimate..Total..American.Indian.and.Alaska.Native.alone)
r2010 <- rename(r2010, asian_alone = Estimate..Total..Asian.alone)
r2010 <- rename(r2010, native_hawaiian_and_other_pacific_islander_alone = Estimate..Total..Native.Hawaiian.and.Other.Pacific.Islander.alone)
r2010 <- rename(r2010, some_other_race_alone = Estimate..Total..Some.other.race.alone)
r2010 <- rename(r2010, two_or_more_races = Estimate..Total..Two.or.more.races)
r2010 <- rename(r2010, two_races_including_some_other_race = Estimate..Total..Two.or.more.races..Two.races.including.Some.other.race)
r2010 <- rename(r2010, two_races_excluding_some_other_race_and_three_or_more_races = Estimate..Total..Two.or.more.races..Two.races.excluding.Some.other.race..and.three.or.more.races)
r2015 <- rename(r2015, white_alone = Estimate..Total..White.alone)
r2015 <- rename(r2015, black_or_african_american_alone = Estimate..Total..Black.or.African.American.alone)
r2015 <- rename(r2015, american_indian_and_alaska_native_alone = Estimate..Total..American.Indian.and.Alaska.Native.alone)
r2015 <- rename(r2015, asian_alone = Estimate..Total..Asian.alone)
r2015 <- rename(r2015, native_hawaiian_and_other_pacific_islander_alone = Estimate..Total..Native.Hawaiian.and.Other.Pacific.Islander.alone)
r2015 <- rename(r2015, some_other_race_alone = Estimate..Total..Some.other.race.alone)
r2015 <- rename(r2015, two_or_more_races = Estimate..Total..Two.or.more.races)
r2015 <- rename(r2015, two_races_including_some_other_race = Estimate..Total..Two.or.more.races..Two.races.including.Some.other.race)
r2015 <- rename(r2015, two_races_excluding_some_other_race_and_three_or_more_races = Estimate..Total..Two.or.more.races..Two.races.excluding.Some.other.race..and.three.or.more.races)
r2020 <- rename(r2020, white_alone = Estimate..Total...White.alone)
r2020 <- rename(r2020, black_or_african_american_alone = Estimate..Total...Black.or.African.American.alone)
r2020 <- rename(r2020, american_indian_and_alaska_native_alone = Estimate..Total...American.Indian.and.Alaska.Native.alone)
r2020 <- rename(r2020, asian_alone = Estimate..Total...Asian.alone)
r2020 <- rename(r2020, native_hawaiian_and_other_pacific_islander_alone = Estimate..Total...Native.Hawaiian.and.Other.Pacific.Islander.alone)
r2020 <- rename(r2020, some_other_race_alone = Estimate..Total...Some.other.race.alone)
r2020 <- rename(r2020, two_or_more_races = Estimate..Total...Two.or.more.races.)
r2020 <- rename(r2020, two_races_including_some_other_race = Estimate..Total...Two.or.more.races...Two.races.including.Some.other.race)
r2020 <- rename(r2020, two_races_excluding_some_other_race_and_three_or_more_races = Estimate..Total...Two.or.more.races...Two.races.excluding.Some.other.race..and.three.or.more.races)
as_sel <- c("Geography", "Geographic.Area.Name", "Estimate..Total", "Estimate..Total..Male", "Estimate..Total..Female", 
            "Estimate..Total..Male..Under.5.years", "Estimate..Total..Male..5.to.9.years", "Estimate..Total..Male..10.to.14.years",
            "Estimate..Total..Male..15.to.17.years", "Estimate..Total..Male..18.and.19.years", "Estimate..Total..Male..20.years",
            "Estimate..Total..Male..21.years", "Estimate..Total..Male..22.to.24.years", "Estimate..Total..Male..25.to.29.years",
            "Estimate..Total..Male..30.to.34.years", "Estimate..Total..Male..35.to.39.years", "Estimate..Total..Male..40.to.44.years",
            "Estimate..Total..Male..45.to.49.years", "Estimate..Total..Male..50.to.54.years", "Estimate..Total..Male..55.to.59.years",
            "Estimate..Total..Male..60.and.61.years", "Estimate..Total..Male..62.to.64.years", "Estimate..Total..Male..65.and.66.years",
            "Estimate..Total..Male..67.to.69.years", "Estimate..Total..Male..70.to.74.years", "Estimate..Total..Male..75.to.79.years",
            "Estimate..Total..Male..80.to.84.years", "Estimate..Total..Male..85.years.and.over", "Estimate..Total..Female..Under.5.years",
            "Estimate..Total..Female..5.to.9.years", "Estimate..Total..Female..10.to.14.years", "Estimate..Total..Female..15.to.17.years",
            "Estimate..Total..Female..18.and.19.years", "Estimate..Total..Female..20.years", "Estimate..Total..Female..21.years",
            "Estimate..Total..Female..22.to.24.years", "Estimate..Total..Female..25.to.29.years", "Estimate..Total..Female..30.to.34.years",
            "Estimate..Total..Female..35.to.39.years", "Estimate..Total..Female..40.to.44.years", "Estimate..Total..Female..45.to.49.years",
            "Estimate..Total..Female..50.to.54.years", "Estimate..Total..Female..55.to.59.years", "Estimate..Total..Female..60.and.61.years",
            "Estimate..Total..Female..62.to.64.years", "Estimate..Total..Female..65.and.66.years", "Estimate..Total..Female..67.to.69.years", 
            "Estimate..Total..Female..70.to.74.years", "Estimate..Total..Female..75.to.79.years", "Estimate..Total..Female..80.to.84.years", 
            "Estimate..Total..Female..85.years.and.over")
as_sel2 <- c("Geography", "Geographic.Area.Name", "Estimate..Total.", "Estimate..Total...Male.", "Estimate..Total...Female.", 
            "Estimate..Total...Male...Under.5.years", "Estimate..Total...Male...5.to.9.years", "Estimate..Total...Male...10.to.14.years",
            "Estimate..Total...Male...15.to.17.years", "Estimate..Total...Male...18.and.19.years", "Estimate..Total...Male...20.years",
            "Estimate..Total...Male...21.years", "Estimate..Total...Male...22.to.24.years", "Estimate..Total...Male...25.to.29.years",
            "Estimate..Total...Male...30.to.34.years", "Estimate..Total...Male...35.to.39.years", "Estimate..Total...Male...40.to.44.years",
            "Estimate..Total...Male...45.to.49.years", "Estimate..Total...Male...50.to.54.years", "Estimate..Total...Male...55.to.59.years",
            "Estimate..Total...Male...60.and.61.years", "Estimate..Total...Male...62.to.64.years", "Estimate..Total...Male...65.and.66.years",
            "Estimate..Total...Male...67.to.69.years", "Estimate..Total...Male...70.to.74.years", "Estimate..Total...Male...75.to.79.years",
            "Estimate..Total...Male...80.to.84.years", "Estimate..Total...Male...85.years.and.over", "Estimate..Total...Female...Under.5.years",
            "Estimate..Total...Female...5.to.9.years", "Estimate..Total...Female...10.to.14.years", "Estimate..Total...Female...15.to.17.years",
            "Estimate..Total...Female...18.and.19.years", "Estimate..Total...Female...20.years", "Estimate..Total...Female...21.years",
            "Estimate..Total...Female...22.to.24.years", "Estimate..Total...Female...25.to.29.years", "Estimate..Total...Female...30.to.34.years",
            "Estimate..Total...Female...35.to.39.years", "Estimate..Total...Female...40.to.44.years", "Estimate..Total...Female...45.to.49.years",
            "Estimate..Total...Female...50.to.54.years", "Estimate..Total...Female...55.to.59.years", "Estimate..Total...Female...60.and.61.years",
            "Estimate..Total...Female...62.to.64.years", "Estimate..Total...Female...65.and.66.years", "Estimate..Total...Female...67.to.69.years", 
            "Estimate..Total...Female...70.to.74.years", "Estimate..Total...Female...75.to.79.years", "Estimate..Total...Female...80.to.84.years", 
            "Estimate..Total...Female...85.years.and.over")
as2010 <- as2010[, as_sel]
as2010 <- rename(as2010, total_pop = Estimate..Total)
as2010 <- rename(as2010, total_male = Estimate..Total..Male)
as2010 <- rename(as2010, total_female = Estimate..Total..Female)
as2010 <- rename(as2010, m04 = Estimate..Total..Male..Under.5.years)
as2010 <- rename(as2010, f04 = Estimate..Total..Female..Under.5.years)
as2010 <- rename(as2010, m59 = Estimate..Total..Male..5.to.9.years)
as2010 <- rename(as2010, f59 = Estimate..Total..Female..5.to.9.years)
as2010 <- rename(as2010, m1014 = Estimate..Total..Male..10.to.14.years)
as2010 <- rename(as2010, f1014 = Estimate..Total..Female..10.to.14.years)
as2010 <- rename(as2010, m1517 = Estimate..Total..Male..15.to.17.years)
as2010 <- rename(as2010, f1517 = Estimate..Total..Female..15.to.17.years)
as2010 <- rename(as2010, m1819 = Estimate..Total..Male..18.and.19.years)
as2010 <- rename(as2010, f1819 = Estimate..Total..Female..18.and.19.years)
as2010 <- rename(as2010, m20 = Estimate..Total..Male..20.years)
as2010 <- rename(as2010, f20 = Estimate..Total..Female..20.years)
as2010 <- rename(as2010, m21 = Estimate..Total..Male..21.years)
as2010 <- rename(as2010, f21 = Estimate..Total..Female..21.years)
as2010 <- rename(as2010, m2224 = Estimate..Total..Male..22.to.24.years)
as2010 <- rename(as2010, f2224 = Estimate..Total..Female..22.to.24.years)
as2010 <- rename(as2010, m2529 = Estimate..Total..Male..25.to.29.years)
as2010 <- rename(as2010, f2529 = Estimate..Total..Female..25.to.29.years)
as2010 <- rename(as2010, m3034 = Estimate..Total..Male..30.to.34.years)
as2010 <- rename(as2010, f3034 = Estimate..Total..Female..30.to.34.years)
as2010 <- rename(as2010, m3539 = Estimate..Total..Male..35.to.39.years)
as2010 <- rename(as2010, f3539 = Estimate..Total..Female..35.to.39.years)
as2010 <- rename(as2010, m4044 = Estimate..Total..Male..40.to.44.years)
as2010 <- rename(as2010, f4044 = Estimate..Total..Female..40.to.44.years)
as2010 <- rename(as2010, m4549 = Estimate..Total..Male..45.to.49.years)
as2010 <- rename(as2010, f4549 = Estimate..Total..Female..45.to.49.years)
as2010 <- rename(as2010, m5054 = Estimate..Total..Male..50.to.54.years)
as2010 <- rename(as2010, f5054 = Estimate..Total..Female..50.to.54.years)
as2010 <- rename(as2010, m5559 = Estimate..Total..Male..55.to.59.years)
as2010 <- rename(as2010, f5559 = Estimate..Total..Female..55.to.59.years)
as2010 <- rename(as2010, m6061 = Estimate..Total..Male..60.and.61.years)
as2010 <- rename(as2010, f6061 = Estimate..Total..Female..60.and.61.years)
as2010 <- rename(as2010, m6264 = Estimate..Total..Male..62.to.64.years)
as2010 <- rename(as2010, f6264 = Estimate..Total..Female..62.to.64.years)
as2010 <- rename(as2010, m6566 = Estimate..Total..Male..65.and.66.years)
as2010 <- rename(as2010, f6566 = Estimate..Total..Female..65.and.66.years)
as2010 <- rename(as2010, m6769 = Estimate..Total..Male..67.to.69.years)
as2010 <- rename(as2010, f6769 = Estimate..Total..Female..67.to.69.years)
as2010 <- rename(as2010, m7074 = Estimate..Total..Male..70.to.74.years)
as2010 <- rename(as2010, f7074 = Estimate..Total..Female..70.to.74.years)
as2010 <- rename(as2010, m7579 = Estimate..Total..Male..75.to.79.years)
as2010 <- rename(as2010, f7579 = Estimate..Total..Female..75.to.79.years)
as2010 <- rename(as2010, m8084 = Estimate..Total..Male..80.to.84.years)
as2010 <- rename(as2010, f8084 = Estimate..Total..Female..80.to.84.years)
as2010 <- rename(as2010, m85plus = Estimate..Total..Male..85.years.and.over)
as2010 <- rename(as2010, f85plus = Estimate..Total..Female..85.years.and.over)
as2010 <- mutate(as2010, pop_0_14 = m04 + f04 + m59 + f59 + m1014 + f1014)
as2010 <- mutate(as2010, pop_15_24 = m1517 + f1517 + m1819 + f1819 + m20 + f20 + m21 + f21 + m2224 + f2224)
as2010 <- mutate(as2010, pop_25_44 = m2529 + f2529 + m3034 + f3034 + m3539 + f3539 + m4044 + f4044)
as2010 <- mutate(as2010, pop_45_64 = m4549 + f4549 + m5054 + f5054 + m5559 + f5559 + m6061 + f6061 + m6264 + f6264)
as2010 <- mutate(as2010, pop_65_84 = m6566 + f6566 + m6769 + f6769 + m7074 + f7074 + m7579 + f7579 + m8084 + f8084)
as2010 <- mutate(as2010, pop_85_plus = m85plus + f85plus)
as2015 <- as2015[, as_sel]
as2015 <- rename(as2015, total_pop = Estimate..Total)
as2015 <- rename(as2015, total_male = Estimate..Total..Male)
as2015 <- rename(as2015, total_female = Estimate..Total..Female)
as2015 <- rename(as2015, m04 = Estimate..Total..Male..Under.5.years)
as2015 <- rename(as2015, f04 = Estimate..Total..Female..Under.5.years)
as2015 <- rename(as2015, m59 = Estimate..Total..Male..5.to.9.years)
as2015 <- rename(as2015, f59 = Estimate..Total..Female..5.to.9.years)
as2015 <- rename(as2015, m1014 = Estimate..Total..Male..10.to.14.years)
as2015 <- rename(as2015, f1014 = Estimate..Total..Female..10.to.14.years)
as2015 <- rename(as2015, m1517 = Estimate..Total..Male..15.to.17.years)
as2015 <- rename(as2015, f1517 = Estimate..Total..Female..15.to.17.years)
as2015 <- rename(as2015, m1819 = Estimate..Total..Male..18.and.19.years)
as2015 <- rename(as2015, f1819 = Estimate..Total..Female..18.and.19.years)
as2015 <- rename(as2015, m20 = Estimate..Total..Male..20.years)
as2015 <- rename(as2015, f20 = Estimate..Total..Female..20.years)
as2015 <- rename(as2015, m21 = Estimate..Total..Male..21.years)
as2015 <- rename(as2015, f21 = Estimate..Total..Female..21.years)
as2015 <- rename(as2015, m2224 = Estimate..Total..Male..22.to.24.years)
as2015 <- rename(as2015, f2224 = Estimate..Total..Female..22.to.24.years)
as2015 <- rename(as2015, m2529 = Estimate..Total..Male..25.to.29.years)
as2015 <- rename(as2015, f2529 = Estimate..Total..Female..25.to.29.years)
as2015 <- rename(as2015, m3034 = Estimate..Total..Male..30.to.34.years)
as2015 <- rename(as2015, f3034 = Estimate..Total..Female..30.to.34.years)
as2015 <- rename(as2015, m3539 = Estimate..Total..Male..35.to.39.years)
as2015 <- rename(as2015, f3539 = Estimate..Total..Female..35.to.39.years)
as2015 <- rename(as2015, m4044 = Estimate..Total..Male..40.to.44.years)
as2015 <- rename(as2015, f4044 = Estimate..Total..Female..40.to.44.years)
as2015 <- rename(as2015, m4549 = Estimate..Total..Male..45.to.49.years)
as2015 <- rename(as2015, f4549 = Estimate..Total..Female..45.to.49.years)
as2015 <- rename(as2015, m5054 = Estimate..Total..Male..50.to.54.years)
as2015 <- rename(as2015, f5054 = Estimate..Total..Female..50.to.54.years)
as2015 <- rename(as2015, m5559 = Estimate..Total..Male..55.to.59.years)
as2015 <- rename(as2015, f5559 = Estimate..Total..Female..55.to.59.years)
as2015 <- rename(as2015, m6061 = Estimate..Total..Male..60.and.61.years)
as2015 <- rename(as2015, f6061 = Estimate..Total..Female..60.and.61.years)
as2015 <- rename(as2015, m6264 = Estimate..Total..Male..62.to.64.years)
as2015 <- rename(as2015, f6264 = Estimate..Total..Female..62.to.64.years)
as2015 <- rename(as2015, m6566 = Estimate..Total..Male..65.and.66.years)
as2015 <- rename(as2015, f6566 = Estimate..Total..Female..65.and.66.years)
as2015 <- rename(as2015, m6769 = Estimate..Total..Male..67.to.69.years)
as2015 <- rename(as2015, f6769 = Estimate..Total..Female..67.to.69.years)
as2015 <- rename(as2015, m7074 = Estimate..Total..Male..70.to.74.years)
as2015 <- rename(as2015, f7074 = Estimate..Total..Female..70.to.74.years)
as2015 <- rename(as2015, m7579 = Estimate..Total..Male..75.to.79.years)
as2015 <- rename(as2015, f7579 = Estimate..Total..Female..75.to.79.years)
as2015 <- rename(as2015, m8084 = Estimate..Total..Male..80.to.84.years)
as2015 <- rename(as2015, f8084 = Estimate..Total..Female..80.to.84.years)
as2015 <- rename(as2015, m85plus = Estimate..Total..Male..85.years.and.over)
as2015 <- rename(as2015, f85plus = Estimate..Total..Female..85.years.and.over)
as2015 <- mutate(as2015, pop_0_14 = m04 + f04 + m59 + f59 + m1014 + f1014)
as2015 <- mutate(as2015, pop_15_24 = m1517 + f1517 + m1819 + f1819 + m20 + f20 + m21 + f21 + m2224 + f2224)
as2015 <- mutate(as2015, pop_25_44 = m2529 + f2529 + m3034 + f3034 + m3539 + f3539 + m4044 + f4044)
as2015 <- mutate(as2015, pop_45_64 = m4549 + f4549 + m5054 + f5054 + m5559 + f5559 + m6061 + f6061 + m6264 + f6264)
as2015 <- mutate(as2015, pop_65_84 = m6566 + f6566 + m6769 + f6769 + m7074 + f7074 + m7579 + f7579 + m8084 + f8084)
as2015 <- mutate(as2015, pop_85_plus = m85plus + f85plus)
as2020 <- as2020[, as_sel2]
as2020 <- rename(as2020, total_pop = Estimate..Total.)
as2020 <- rename(as2020, total_male = Estimate..Total...Male.)
as2020 <- rename(as2020, total_female = Estimate..Total...Female.)
as2020 <- rename(as2020, m04 = Estimate..Total...Male...Under.5.years)
as2020 <- rename(as2020, f04 = Estimate..Total...Female...Under.5.years)
as2020 <- rename(as2020, m59 = Estimate..Total...Male...5.to.9.years)
as2020 <- rename(as2020, f59 = Estimate..Total...Female...5.to.9.years)
as2020 <- rename(as2020, m1014 = Estimate..Total...Male...10.to.14.years)
as2020 <- rename(as2020, f1014 = Estimate..Total...Female...10.to.14.years)
as2020 <- rename(as2020, m1517 = Estimate..Total...Male...15.to.17.years)
as2020 <- rename(as2020, f1517 = Estimate..Total...Female...15.to.17.years)
as2020 <- rename(as2020, m1819 = Estimate..Total...Male...18.and.19.years)
as2020 <- rename(as2020, f1819 = Estimate..Total...Female...18.and.19.years)
as2020 <- rename(as2020, m20 = Estimate..Total...Male...20.years)
as2020 <- rename(as2020, f20 = Estimate..Total...Female...20.years)
as2020 <- rename(as2020, m21 = Estimate..Total...Male...21.years)
as2020 <- rename(as2020, f21 = Estimate..Total...Female...21.years)
as2020 <- rename(as2020, m2224 = Estimate..Total...Male...22.to.24.years)
as2020 <- rename(as2020, f2224 = Estimate..Total...Female...22.to.24.years)
as2020 <- rename(as2020, m2529 = Estimate..Total...Male...25.to.29.years)
as2020 <- rename(as2020, f2529 = Estimate..Total...Female...25.to.29.years)
as2020 <- rename(as2020, m3034 = Estimate..Total...Male...30.to.34.years)
as2020 <- rename(as2020, f3034 = Estimate..Total...Female...30.to.34.years)
as2020 <- rename(as2020, m3539 = Estimate..Total...Male...35.to.39.years)
as2020 <- rename(as2020, f3539 = Estimate..Total...Female...35.to.39.years)
as2020 <- rename(as2020, m4044 = Estimate..Total...Male...40.to.44.years)
as2020 <- rename(as2020, f4044 = Estimate..Total...Female...40.to.44.years)
as2020 <- rename(as2020, m4549 = Estimate..Total...Male...45.to.49.years)
as2020 <- rename(as2020, f4549 = Estimate..Total...Female...45.to.49.years)
as2020 <- rename(as2020, m5054 = Estimate..Total...Male...50.to.54.years)
as2020 <- rename(as2020, f5054 = Estimate..Total...Female...50.to.54.years)
as2020 <- rename(as2020, m5559 = Estimate..Total...Male...55.to.59.years)
as2020 <- rename(as2020, f5559 = Estimate..Total...Female...55.to.59.years)
as2020 <- rename(as2020, m6061 = Estimate..Total...Male...60.and.61.years)
as2020 <- rename(as2020, f6061 = Estimate..Total...Female...60.and.61.years)
as2020 <- rename(as2020, m6264 = Estimate..Total...Male...62.to.64.years)
as2020 <- rename(as2020, f6264 = Estimate..Total...Female...62.to.64.years)
as2020 <- rename(as2020, m6566 = Estimate..Total...Male...65.and.66.years)
as2020 <- rename(as2020, f6566 = Estimate..Total...Female...65.and.66.years)
as2020 <- rename(as2020, m6769 = Estimate..Total...Male...67.to.69.years)
as2020 <- rename(as2020, f6769 = Estimate..Total...Female...67.to.69.years)
as2020 <- rename(as2020, m7074 = Estimate..Total...Male...70.to.74.years)
as2020 <- rename(as2020, f7074 = Estimate..Total...Female...70.to.74.years)
as2020 <- rename(as2020, m7579 = Estimate..Total...Male...75.to.79.years)
as2020 <- rename(as2020, f7579 = Estimate..Total...Female...75.to.79.years)
as2020 <- rename(as2020, m8084 = Estimate..Total...Male...80.to.84.years)
as2020 <- rename(as2020, f8084 = Estimate..Total...Female...80.to.84.years)
as2020 <- rename(as2020, m85plus = Estimate..Total...Male...85.years.and.over)
as2020 <- rename(as2020, f85plus = Estimate..Total...Female...85.years.and.over)
as2020 <- mutate(as2020, pop_0_14 = m04 + f04 + m59 + f59 + m1014 + f1014)
as2020 <- mutate(as2020, pop_15_24 = m1517 + f1517 + m1819 + f1819 + m20 + f20 + m21 + f21 + m2224 + f2224)
as2020 <- mutate(as2020, pop_25_44 = m2529 + f2529 + m3034 + f3034 + m3539 + f3539 + m4044 + f4044)
as2020 <- mutate(as2020, pop_45_64 = m4549 + f4549 + m5054 + f5054 + m5559 + f5559 + m6061 + f6061 + m6264 + f6264)
as2020 <- mutate(as2020, pop_65_84 = m6566 + f6566 + m6769 + f6769 + m7074 + f7074 + m7579 + f7579 + m8084 + f8084)
as2020 <- mutate(as2020, pop_85_plus = m85plus + f85plus)
p_sel <- c("Geography", "Geographic.Area.Name", "Below.poverty.level..Estimate..Population.for.whom.poverty.status.is.determined", "Percent.below.poverty.level..Estimate..Population.for.whom.poverty.status.is.determined")
p_sel2 <- c("Geography", "Geographic.Area.Name", "Estimate..Below.poverty.level..Population.for.whom.poverty.status.is.determined", "Estimate..Percent.below.poverty.level..Population.for.whom.poverty.status.is.determined") 
p2010 <- p2010[, p_sel]
p2010 <- rename(p2010, pop_below_poverty_level = Below.poverty.level..Estimate..Population.for.whom.poverty.status.is.determined)
p2010 <- rename(p2010, pct_pop_below_poverty_level = Percent.below.poverty.level..Estimate..Population.for.whom.poverty.status.is.determined)
p2015 <- p2015[, p_sel]
p2015 <- rename(p2015, pop_below_poverty_level = Below.poverty.level..Estimate..Population.for.whom.poverty.status.is.determined)
p2015 <- rename(p2015, pct_pop_below_poverty_level = Percent.below.poverty.level..Estimate..Population.for.whom.poverty.status.is.determined)
p2020 <- p2020[, p_sel2]
p2020 <- rename(p2020, pop_below_poverty_level = Estimate..Below.poverty.level..Population.for.whom.poverty.status.is.determined)
p2020 <- rename(p2020, pct_pop_below_poverty_level = Estimate..Percent.below.poverty.level..Population.for.whom.poverty.status.is.determined)

hud2010 <- rename(hud2010, county_code = code)
hud2010 <- rename(hud2010, county_name = name)
hud2015 <- rename(hud2015, county_code = code)
hud2015 <- rename(hud2015, county_name = name)
hud2020 <- rename(hud2020, county_code = code)
hud2020 <- rename(hud2020, county_name = name)

county_shp <- rename(county_shp, county_code = GEOID)

#Merging
c2010 <- mr2010 %>%
  left_join(select(tr2010, -starts_with("Geographic")), by = "Geography")
c2010 <- c2010 %>%
  left_join(select(mi2010, -starts_with("Geographic")), by = "Geography")
c2010 <- c2010 %>%
  left_join(select(r2010, -starts_with("Geographic")), by = "Geography")
c2010 <- c2010 %>%
  left_join(select(as2010, -starts_with("Geographic")), by = "Geography")
c2010 <- c2010 %>%
  left_join(select(p2010, -starts_with("Geographic")), by = "Geography")
c2010$Geography <- substr(c2010$Geography, nchar(c2010$Geography) - 4, nchar(c2010$Geography))
c2010 <- rename(c2010, county_code = Geography)
c2010 <- rename(c2010, county_name = Geographic.Area.Name)
c2010 <- c2010 %>%
  mutate(median_gross_rent = as.numeric(median_gross_rent)) %>%
  mutate(median_household_income = as.numeric(median_household_income))
c2015 <- mr2015 %>%
  left_join(select(tr2015, -starts_with("Geographic")), by = "Geography")
c2015 <- c2015 %>%
  left_join(select(mi2015, -starts_with("Geographic")), by = "Geography")
c2015 <- c2015 %>%
  left_join(select(r2015, -starts_with("Geographic")), by = "Geography")
c2015 <- c2015 %>%
  left_join(select(as2015, -starts_with("Geographic")), by = "Geography")
c2015 <- c2015 %>%
  left_join(select(p2015, -starts_with("Geographic")), by = "Geography")
c2015$Geography <- substr(c2015$Geography, nchar(c2015$Geography) - 4, nchar(c2015$Geography))
c2015 <- rename(c2015, county_code = Geography)
c2015 <- rename(c2015, county_name = Geographic.Area.Name)
c2015 <- c2015 %>%
  mutate(median_gross_rent = as.numeric(median_gross_rent)) %>%
  mutate(median_household_income = as.numeric(median_household_income))
c2020 <- mr2020 %>%
  left_join(select(tr2020, -starts_with("Geographic")), by = "Geography")
c2020 <- c2020 %>%
  left_join(select(mi2020, -starts_with("Geographic")), by = "Geography")
c2020 <- c2020 %>%
  left_join(select(r2020, -starts_with("Geographic")), by = "Geography")
c2020 <- c2020 %>%
  left_join(select(as2020, -starts_with("Geographic")), by = "Geography")
c2020 <- c2020 %>%
  left_join(select(p2020, -starts_with("Geographic")), by = "Geography")
c2020$Geography <- substr(c2020$Geography, nchar(c2020$Geography) - 4, nchar(c2020$Geography))
c2020 <- rename(c2020, county_code = Geography)
c2020 <- rename(c2020, county_name = Geographic.Area.Name)
c2020 <- c2020 %>%
  mutate(median_gross_rent = as.numeric(median_gross_rent)) %>%
  mutate(median_household_income = as.numeric(median_household_income))
irs1012 <- left_join(irs1011, irs1112, by = "county_code")
irs1013 <- left_join(irs1012, irs1213, by = "county_code")
irs1014 <- left_join(irs1013, irs1314, by = "county_code")
irs1015 <- left_join(irs1014, irs1415, by = "county_code")
irs1015 <- mutate(irs1015, inflow_returns_1015 = inflow_returns_1 + inflow_returns_2 + inflow_returns_3 + inflow_returns_4 + inflow_returns_5)
irs1015 <- mutate(irs1015, inflow_exemptions_1015 = inflow_exemptions_1 + inflow_exemptions_2 + inflow_exemptions_3 + inflow_exemptions_4 + inflow_exemptions_5)
irs1015 <- mutate(irs1015, outflow_returns_1015 = outflow_returns_1 + outflow_returns_2 + outflow_returns_3 + outflow_returns_4 + outflow_returns_5)
irs1015 <- mutate(irs1015, outflow_exemptions_1015 = outflow_exemptions_1 + outflow_exemptions_2 + outflow_exemptions_3 + outflow_exemptions_4 + outflow_exemptions_5)
irs1015 <- mutate(irs1015, net_returns_1015 = net_returns_1 + net_returns_2 + net_returns_3 + net_returns_4 + net_returns_5)
irs1015 <- mutate(irs1015, net_exemptions_1015 = net_exemptions_1 + net_exemptions_2 + net_exemptions_3 + net_exemptions_4 + net_exemptions_5)
irs1517 <- left_join(irs1516, irs1617, by = "county_code")
irs1518 <- left_join(irs1517, irs1718, by = "county_code")
irs1519 <- left_join(irs1518, irs1819, by = "county_code")
irs1520 <- left_join(irs1519, irs1920, by = "county_code")
irs1520 <- mutate(irs1520, inflow_returns_1520 = inflow_returns_6 + inflow_returns_7 + inflow_returns_8 + inflow_returns_9 + inflow_returns_10)
irs1520 <- mutate(irs1520, inflow_exemptions_1520 = inflow_exemptions_6 + inflow_exemptions_7 + inflow_exemptions_8 + inflow_exemptions_9 + inflow_exemptions_10)
irs1520 <- mutate(irs1520, outflow_returns_1520 = outflow_returns_6 + outflow_returns_7 + outflow_returns_8 + outflow_returns_9 + outflow_returns_10)
irs1520 <- mutate(irs1520, outflow_exemptions_1520 = outflow_exemptions_6 + outflow_exemptions_7 + outflow_exemptions_8 + outflow_exemptions_9 + outflow_exemptions_10)
irs1520 <- mutate(irs1520, net_returns_1520 = net_returns_6 + net_returns_7 + net_returns_8 + net_returns_9 + net_returns_10)
irs1520 <- mutate(irs1520, net_exemptions_1520 = net_exemptions_6 + net_exemptions_7 + net_exemptions_8 + net_exemptions_9 + net_exemptions_10)
irs1020 <- left_join(irs1015, irs1520, by = "county_code")
irs1020 <- mutate(irs1020, inflow_returns_10yr = inflow_returns_1015 + inflow_returns_1520)
irs1020 <- mutate(irs1020, inflow_exemptions_10yr = inflow_exemptions_1015 + inflow_exemptions_1520)
irs1020 <- mutate(irs1020, outflow_returns_10yr = outflow_returns_1015 + outflow_returns_1520)
irs1020 <- mutate(irs1020, outflow_exemptions_10yr = outflow_exemptions_1015 + outflow_exemptions_1520)
irs1020 <- mutate(irs1020, net_returns_10yr = net_returns_1015 + net_returns_1520)
irs1020 <- mutate(irs1020, net_exemptions_10yr = net_exemptions_1015 + net_exemptions_1520)
write_csv(irs1020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/irs1020.csv")

hud_2010 <- hud2010 %>%
  pivot_wider(
    id_cols = c(county_code, states),
    names_from = program_label,
    values_from = -c(states, county_name, county_code, program_label, gsl, entities, sumlevel, sub_program),
    names_glue = "{program_label}_{.value}",
    values_fill = NA
  )
hud_2010 <- hud_2010 %>%
  mutate(state = sub(" .*", "", states))
hud_2015 <- hud2015 %>%
  pivot_wider(
    id_cols = c(county_code, states),
    names_from = program_label,
    values_from = -c(states, county_name, county_code, program_label, gsl, entities, sumlevel, sub_program),
    names_glue = "{program_label}_{.value}",
    values_fill = NA
  )
hud_2015 <- hud_2015 %>%
  mutate(state = sub(" .*", "", states))
hud_2020 <- hud2020 %>%
  pivot_wider(
    id_cols = c(county_code, states),
    names_from = program_label,
    values_from = -c(states, county_name, county_code, program_label, gsl, entities, sumlevel, sub_program),
    names_glue = "{program_label}_{.value}",
    values_fill = NA
  )
hud_2020 <- hud_2020 %>%
  mutate(state = sub(" .*", "", states))

cirs2010 <- left_join(c2010, irs1015, by = "county_code")
cirshud2010 <- left_join(cirs2010, hud_2010, by = "county_code")
cirshud2010 <- left_join(cirshud2010, county_shp, by = "county_code")
write_csv(cirshud2010, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2010.csv")
cirs2015 <- left_join(c2015, irs1520, by = "county_code")
cirshud2015 <- left_join(cirs2015, hud_2015, by = "county_code")
cirshud2015 <- left_join(cirshud2015, county_shp, by = "county_code")
write_csv(cirshud2015, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2015.csv")
cirs2020 <- cirs2020 %>%
  left_join(select(irs1020, county_code, inflow_returns_10yr, outflow_returns_10yr, inflow_exemptions_10yr, outflow_exemptions_10yr, net_returns_10yr, net_exemptions_10yr), by = "county_code")
cirshud2020 <- left_join(cirs2020, hud_2020, by = "county_code")
cirshud2020 <- left_join(cirshud2020, county_shp, by = "county_code")
write_csv(cirshud2020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/cirshud2020.csv")

#Counties Studied Subset
sel_counties <- c("06001", "06013", "06041", "06075", "06081", "09001", "09009", "09005", "11001", "17031", 
                  "17037", "17043", "17063", "17089", "17093", "17097", "17111", "17197", "17091", "18073", 
                  "18089", "18091", "18127", "24009", "24017", "24021", "24031", "24033", "34003", "34013", 
                  "34017", "34019", "34023", "34025", "34027", "34029", "34031", "34035", "34037", "34039", 
                  "36005", "36047", "36059", "36061", "36081", "36085", "36103", "36119", "36079", "48015", 
                  "48039", "48071", "48157", "48167", "48201", "48291", "48339", "48407", "48473", "51059", 
                  "51013", "51153", "51107", "51043", "51061", "51177", "51179", "51187", "51600", "51610", 
                  "51630", "51683", "51685", "54037", "55059")
counties2010 <- cirshud2010[cirshud2010$county_code %in% sel_counties, ] 
counties2010 <- counties2010 %>%
  mutate(
    metro_area = case_when(
      county_code %in% c("17031", "17037", "17043", "17063", "17089", "17093", "17097", "17111", "17197", "17091", 
                         "18073", "18089", "18091", "18127", "55059") ~ "Chicago",
      county_code %in% c("48015", "48039", "48071", "48157", "48167", "48201", "48291", "48339", "48407", "48473") ~ "Houston",
      county_code %in% c("09001", "09009", "09005", "34003", "34013", "34017", "34019", "34023", "34025", "34027", 
                         "34029", "34031", "34035", "34037", "34039", "36005", "36047", "36059", "36061", "36081", 
                         "36085", "36103", "36119", "36079") ~ "New York City",
      county_code %in% c("06001", "06013", "06041", "06075", "06081") ~ "San Francisco",
      county_code %in% c("24009", "24017", "24021", "24031", "24033", "11001", "51059", "51013", "51153", "51107", 
                         "51043", "51061", "51177", "51179", "51187", "51600", "51610", "51630", "51683", "51685", 
                         "54037") ~ "Washington D.C.",
      TRUE ~ "Other"
    )
  )
write_csv(counties2010, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2010.csv")
counties2015 <- cirshud2015[cirshud2015$county_code %in% sel_counties, ] 
counties2015 <- counties2015 %>%
  mutate(
    metro_area = case_when(
      county_code %in% c("17031", "17037", "17043", "17063", "17089", "17093", "17097", "17111", "17197", "17091", 
                         "18073", "18089", "18091", "18127", "55059") ~ "Chicago",
      county_code %in% c("48015", "48039", "48071", "48157", "48167", "48201", "48291", "48339", "48407", "48473") ~ "Houston",
      county_code %in% c("09001", "09009", "09005", "34003", "34013", "34017", "34019", "34023", "34025", "34027", 
                         "34029", "34031", "34035", "34037", "34039", "36005", "36047", "36059", "36061", "36081", 
                         "36085", "36103", "36119", "36079") ~ "New York City",
      county_code %in% c("06001", "06013", "06041", "06075", "06081") ~ "San Francisco",
      county_code %in% c("24009", "24017", "24021", "24031", "24033", "11001", "51059", "51013", "51153", "51107", 
                         "51043", "51061", "51177", "51179", "51187", "51600", "51610", "51630", "51683", "51685", 
                         "54037") ~ "Washington D.C.",
      TRUE ~ "Other"
    )
  )
write_csv(counties2015, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2015.csv")
counties2020 <- cirshud2020[cirshud2020$county_code %in% sel_counties, ] 
counties2020 <- counties2020 %>%
  mutate(
    metro_area = case_when(
      county_code %in% c("17031", "17037", "17043", "17063", "17089", "17093", "17097", "17111", "17197", "17091", 
                         "18073", "18089", "18091", "18127", "55059") ~ "Chicago",
      county_code %in% c("48015", "48039", "48071", "48157", "48167", "48201", "48291", "48339", "48407", "48473") ~ "Houston",
      county_code %in% c("09001", "09009", "09005", "34003", "34013", "34017", "34019", "34023", "34025", "34027", 
                         "34029", "34031", "34035", "34037", "34039", "36005", "36047", "36059", "36061", "36081", 
                         "36085", "36103", "36119", "36079") ~ "New York City",
      county_code %in% c("06001", "06013", "06041", "06075", "06081") ~ "San Francisco",
      county_code %in% c("24009", "24017", "24021", "24031", "24033", "11001", "51059", "51013", "51153", "51107", 
                         "51043", "51061", "51177", "51179", "51187", "51600", "51610", "51630", "51683", "51685", 
                         "54037") ~ "Washington D.C.",
      TRUE ~ "Other"
    )
  )
write_csv(counties2020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/counties2020.csv")

#Separate Into Metropolitan Areas
chi_counties <- c("17031", "17037", "17043", "17063", "17089", "17093", "17097", "17111", "17197", "17091", 
                  "18073", "18089", "18091", "18127", "55059")
chicago2010 <- cirshud2010[cirshud2010$county_code %in% chi_counties, ]
write_csv(chicago2010, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/chicago2010.csv")
chicago2015 <- cirshud2015[cirshud2015$county_code %in% chi_counties, ]
write_csv(chicago2015, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/chicago2015.csv")
chicago2020 <- cirshud2020[cirshud2020$county_code %in% chi_counties, ]
write_csv(chicago2020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/chicago2020.csv")

dc_counties <- c("24009", "24017", "24021", "24031", "24033", "11001", "51059", "51013", "51153", "51107", 
                 "51043", "51061", "51177", "51179", "51187", "51600", "51610", "51630", "51683", "51685", 
                 "54037")
dc2010 <- cirshud2010[cirshud2010$county_code %in% dc_counties, ]
write_csv(dc2010, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/dc2010.csv")
dc2015 <- cirshud2015[cirshud2015$county_code %in% dc_counties, ]
write_csv(dc2015, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/dc2015.csv")
dc2020 <- cirshud2020[cirshud2020$county_code %in% dc_counties, ]
write_csv(dc2020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/dc2020.csv")

hou_counties <- c("48015", "48039", "48071", "48157", "48167", "48201", "48291", "48339", "48407", "48473")
houston2010 <- cirshud2010[cirshud2010$county_code %in% hou_counties, ]
write_csv(houston2010, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/houston2010.csv")
houston2015 <- cirshud2015[cirshud2015$county_code %in% hou_counties, ]
write_csv(houston2015, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/houston2015.csv")
houston2020 <- cirshud2020[cirshud2020$county_code %in% hou_counties, ]
write_csv(houston2020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/houston2020.csv")

nyc_counties <- c("09001", "09009", "09005", "34003", "34013", "34017", "34019", "34023", "34025", "34027", 
                  "34029", "34031", "34035", "34037", "34039", "36005", "36047", "36059", "36061", "36081", 
                  "36085", "36103", "36119", "36079")
nyc2010 <- cirshud2010[cirshud2010$county_code %in% nyc_counties, ]
write_csv(nyc2010, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/nyc2010.csv")
nyc2015 <- cirshud2015[cirshud2015$county_code %in% nyc_counties, ]
write_csv(nyc2015, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/nyc2015.csv")
nyc2020 <- cirshud2020[cirshud2020$county_code %in% nyc_counties, ]
write_csv(nyc2020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/nyc2020.csv")

sf_counties <- c("06001", "06013", "06041", "06075", "06081")
sf2010 <- cirshud2010[cirshud2010$county_code %in% sf_counties, ]
write_csv(sf2010, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/sf2010.csv")
sf2015 <- cirshud2015[cirshud2015$county_code %in% sf_counties, ]
write_csv(sf2015, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/sf2015.csv")
sf2020 <- cirshud2020[cirshud2020$county_code %in% sf_counties, ]
write_csv(sf2020, "C:/Users/Meghan Parmer/Downloads/school stuff/ERP/sf2020.csv")

