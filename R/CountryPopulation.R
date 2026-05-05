#' CountryPopulation
#'
#' This function takes an inputted country name (string) and uses the
#' WorldPopulation dataframe to create a plot of the inputted country's
#' population from 1950 to 2020.
#'
#'
#' @param country is the input country
#' @return a line graph of the inputted country's population from 1950 to 2020
#' @examples
#' CountryPopulation("Brazil")
#'
#' @export

CountryPopulation <-function(country){
  WorldPopulation %>%
    pivot_longer(cols="1950":"2020",names_to="Year",values_to="Population")%>%
    mutate(Year= as.numeric(Year))%>%
    mutate(Population=as.numeric(Population))%>%
    filter(`Country/Area`== country)%>%
    ggplot(aes(x= Year, y=Population)) +
    geom_line() +
    labs(x= "Year", y= "Population",title= paste("Population Over Time: ", country))+
    theme_bw()
}
