library(ggplot2)
library(plotly)
library(dplyr)
library(scales)
library(stringr)
library(tidyverse)
library(rsconnect)
library(gapminder)

happiness_df <- read.csv("Dataset/2015-2019_Happiness_Data.csv", stringsAsFactors = FALSE)
world_data <- gapminder %>%
  filter(year == max(year)) %>%
  select(country, continent)

happiness_and_continents_df <-
  left_join(x = happiness_df, y = world_data, by = c("Country" = "country"))

happiness_per_continent <- na.omit(happiness_and_continents_df) %>%
  group_by(Year, continent) %>%
  summarise(avg_per_year = mean(Happiness_Score))

server <- function(input, output) {
  output$Plot1 <- renderPlotly({
    happiness_per_continent  <- happiness_per_continent  %>% 
      group_by(Year) %>% filter(continent %in% input$continents)
    graph_continents <- ggplot(data = happiness_per_continent) +
      geom_line(mapping = aes(x = Year, y = avg_per_year)) + 
      theme(axis.text = element_text(size = 10, color = 'black'),
            legend.text = element_text(size = 8, color = 'black')) +
      labs(
        title = "average happiness score of each continent from 2015 to 2019",
        x = "Year",
        y = "Average Happiness Score",
        color = "Continent"
      )
  })
}