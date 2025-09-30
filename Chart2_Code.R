# Ben's Code

# Add to UI

chart2_widgets <- sidebarPanel(
  radioButtons(
    inputId = "var_selection",
    label = h3("Select a Variable"),
    choices = list(
      "GDP per Capita" = "GDP_per_Capita",
      "Family Support" = "Family",
      "Life Expectancy" = "Life_Expectancy",
      "Freedom" = "Freedom",
      "Generosity" = "Generosity"
    )
  ),
  sliderInput(
    inputId = "year_selection",
    label = h3("Select a Time Interval"),
    min = min(2015),
    max = max(2019),
    sep = "",
    value = c(2015, 2019)
  )
)

chart2_main <- mainPanel(
  plotlyOutput(outputId = "chart2")
)

chart2page <- tabPanel(
  title = "How do Variables Correlate with Happiness",
  sidebarLayout(
    chart2_widgets,
    chart2_main
  )
)


# Add to Server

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
