library(ggplot2)
library(plotly)
library(dplyr)
library(scales)
library(maps)
library(mapproj)
library(stringr)
library(tidyverse)
library(rsconnect)
library(gapminder)

happiness_df <- read.csv(
  "Dataset/2015-2019_Happiness_Data.csv",
  stringsAsFactors = FALSE
)

server <- function(input, output) {
  output$happiness_plot <- renderPlotly({
    happiness_scores <- happiness_df %>%
      filter(Year == input$map_selection)

    world_shape <- map_data("world") %>%
      mutate("Country" = region) %>%
      select(-c(region, subregion))

    world_shape$Country[world_shape$Country == "USA"] <- "United States"
    world_shape$Country[world_shape$Country == "UK"] <- "United Kingdom"

    joined_df <- full_join(happiness_scores, world_shape, by = "Country")

    happiness_map <- ggplotly(ggplot(data = joined_df, mapping = aes(
      text = paste0(
        "Country: ", Country,
        "<br>Year: ", Year,
        "<br>Happiness Score: ", round(Happiness_Score, digits = 2)
      )
    )) +
      geom_polygon(mapping = aes(
        x = long, y = lat, group = group, fill = Happiness_Score,
      ), size = 0.2) +
      coord_map() +
      labs(
        title = "Happiness Score by Country over the Years",
        fill = "Happiness Score"
      ) +
      scale_fill_continuous(
        low = "Pink", high = "Purple",
        labels = label_number_si()
      ) +
      theme(
        axis.title.x = element_blank(), axis.text.x = element_blank(),
        axis.ticks.x = element_blank(), axis.title.y = element_blank(),
        axis.text.y = element_blank(),
        axis.ticks.y = element_blank(), panel.background = element_blank()
      ),
    tooltip = "text"
    )

    return(happiness_map)
  })

  # Below is Chart 1 Code

  world_data <- gapminder %>%
    filter(year == max(year)) %>%
    select(country, continent)

  happiness_and_continents_df <-
    left_join(x = happiness_df, y = world_data, by = c("Country" = "country"))

  happiness_per_continent <- na.omit(happiness_and_continents_df) %>%
    group_by(Year, continent) %>%
    summarise(avg_per_year = mean(Happiness_Score))


  output$continental_plot <- renderPlotly({
    happiness_per_continent <- happiness_per_continent %>%
      group_by(Year) %>%
      filter(continent %in% input$continents)
    graph_continents <- ggplot(data = happiness_per_continent) +
      geom_line(mapping = aes(x = Year, y = avg_per_year)) +
      theme(
        axis.text = element_text(size = 10, color = "black"),
        legend.text = element_text(size = 8, color = "black")
      ) +
      labs(
        title = "average happiness score of each continent from 2015 to 2019",
        x = "Year",
        y = "Average Happiness Score",
        color = "Continent"
      )
  })

  # Below is Chart 2 Code

  output$chart2 <- renderPlotly({
    filtered_df <- happiness_df %>%
      filter(Year >= input$year_selection[1] & Year <= input$year_selection[2])

    chart <- ggplot(data = filtered_df) +
      geom_point(mapping = aes(
        x = Happiness_Score,
        y = !!as.name(input$var_selection),
        color = Year,
        text = paste(
          "Country:", Country,
          "\nYear:", Year,
          "\nHappiness Rank:", Happiness_Rank,
          "\nHappiness Score", Happiness_Score
        )
      )) +
      stat_smooth(mapping = aes(
        x = Happiness_Score,
        y = !!as.name(input$var_selection)
      ), method = "lm") +
      labs(x = "Happiness Score") +
      if (input$var_selection == "GDP_per_Capita") {
        labs(y = "GDP per Capita", title = "GDP per Capita vs. Happiness")
      } else if (input$var_selection == "Family") {
        labs(y = "Family Support", title = "Family Support vs. Happiness")
      } else if (input$var_selection == "Life_Expectancy") {
        labs(y = "Life Expectancy", title = "Life Expectancy vs. Happiness")
      } else if (input$var_selection == "Freedom") {
        labs(y = "Freedom", title = "Freedom vs. Happiness")
      } else if (input$var_selection == "Generosity") {
        labs(y = "Generosity", title = "Generosity vs. Happiness")
      }

    ggplotly(chart, tooltip = "text")
  })
}
