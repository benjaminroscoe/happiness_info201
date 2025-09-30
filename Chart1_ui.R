library(ggplot2)
library(plotly)
library(bslib)
source("Chart1_server.R")
library(shinyWidgets)

plot_sidebar <- sidebarPanel(
  selectInput(
    inputId = "continents",
    label = h4("select a following continent to view its trend"),
    choices = list('Africa' = 'Africa',
                   'Americas' = 'Americas',
                   'Asia' = 'Asia',
                   'Europe' = 'Europe',
                   'Oceania' = 'Oceania'
    )
  )
)

plot_main <- mainPanel(
  plotlyOutput(outputId = "Plot1"),
  tags$p(""),
  tags$p("In this interactive page, we get to see how the average happiness score of each 
          continent changed over the years from 2015 to 2019. It's safe to conclude that this
          score is quite consistent, excluding the Americas and Europe.")
)

plot_tab <- tabPanel(
  "Chart 1 Interactive Visualization",
  fluidPage(theme = bs_theme(bg = "#0b3d91", fg = "white", primary = "#FCC780",
                             base_font = font_google("Open Sans"))),
  sidebarLayout(
    plot_sidebar,
    plot_main
  )
)

ui <- navbarPage(
  "put group project name here?",
  plot_tab
)