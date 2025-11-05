library(tidyverse)
library(stringr)
library(readr)

library(readxl)



df <- read_xls("Fert_rate.xls")



df_saudi <- df %>%
  filter(`Country Name` == "Saudi Arabia") %>%
  pivot_longer(
    cols = all_of(as.character(1960:2023)),  # all year columns
    names_to = "year",
    values_to = "value",
    values_drop_na = TRUE
  ) %>%
  mutate(year = as.integer(year)) %>%  # convert year to numeric
  arrange(year) %>% select(year, value)

Fert_ts <- ts(df_saudi$value, start=1960, frequency = 1) 



plot(Fert_ts, type = "l", col = "blue", lwd = 2,
     main = "Time Series of Fertility rate KSA 1960-2023",
     xlab = "Time", ylab = "Fertility rate")



save(df_saudi, file = "project1_data.RData")

