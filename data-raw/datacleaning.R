library(tidyverse)
library(readxl)



WorldPopulation<-read_xlsx("data-raw/World_Population.xlsx",sheet="ESTIMATES",range="A17:BZ306",col_names=TRUE) %>%
  filter(Type=="Country/Area") %>%
  select("Region, subregion, country or area *","1950":"2020")%>%
  rename("Country/Area" = "Region, subregion, country or area *")

usethis::use_data(WorldPopulation, overwrite = TRUE)
