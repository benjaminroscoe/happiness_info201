library(shiny)
library(plotly)
library(bslib)

library(ggplot2)
source("server.R")
library(shinyWidgets)

# Manually Determine a BootSwatch Theme
my_theme <- bs_theme(
  bg = "#0b3d91", # background color
  fg = "white", # foreground color
  primary = "#FCC780", # primary color
)

# Update BootSwatch Theme
my_theme <- bs_theme_update(my_theme, bootswatch = "minty") %>%
  bs_add_rules(sass::sass_file("my_style.scss"))

# Make an introduction page
intro_page <- tabPanel(
  "Introduction",
  titlePanel("Analyzing Happiness"),
  sidebarLayout(
    position = "right",
    sidebarPanel(
      width = 4,
      h4("Data"),
      p(
        "Our app uses data through Kaggle, a resource that provides
                    tools to do data science work. The data is titled
                    “World Happiness Report”, it can be found through this",
        a("link.",
          href = "https://www.kaggle.com/datasets/unsdsn/world-happiness"
        )
      ),
    ),
    mainPanel(
      width = 6,
      img(src = "happiness.png", height = 100, width = 100),
      p("Our project dives into the World Happiness Report from 2015 to 2019,
      which
    takes into consideration multiple factors: life expectancy, GDP per capita,
    generosity, freedom, and government corruption. Happiness is an important
    indicator of many things, such as the quality of life — it is important
    for our brains, bodies, and society as a whole. We hope to get a better
    understanding of world happiness through our project by addressing our
    4 main questions."),
      h2("Main Questions"),
      h4("How has the happiness of the world changed throughout the years?"),
      p("We have access to a wide range of data that can tell us about how the
    happiness of the world has changed from 2015 to 2019. There will always be
    variations in happiness, so we should push to understand these differences
    in order to drive future policy decisions. The data may also reflect how
    certain events in a particular time have shaped happiness around the
    world."),
      h4("How do these factors influence the overall happiness score?"),
      p("People have different perceptions of what constitutes happiness, but we
    have been provided specific features to help identify it. This allows us to
    find patterns in the data. For example, we might acknowledge that a low
    happiness report for a certain country is attributed to a low life
    expectancy exacerbated by government corruption."),
      h4("What country has the highest happiness score, and what country has the
     lowest for each year"),
      p("In the description of the World Happiness Report dataset, there was
      mention
    of how happiness indicators could be used to inform policy-making decisions.
    Having this data, we can identify which countries have the highest happiness
    score and learn from their achievements. We can also address the issues in
    places where happiness is the lowest. By looking at these shifts in
    happiness throughout the years, we can model decisions that will ultimately
    increase happiness scores amidst hectic years, and make assumptions for
    the future."),
      h4("Which countries had the biggest increase in happiness scores and which
     country had the biggest decrease in happiness scores?"),
      p("Since our dataset only starts in 2015, every country is starting at a
    different place. Countries with lots of resources have an inherent advantage
    in producing happy people. However, by looking at the changes, we can see
    which countries are having the biggest changes in happiness, and examine
    what other factors may be contributing to these changes."),
      h2("What are possible limitations or problems with this data?"),
      HTML("<ul><li>Once again, there could be missing countries from the
      dataset.
       Many organizations have different definitions for a country, so it is
       important to know what our data describes. If countries are being left
       out on purpose, that is an ethical question that we must
       address.</li><li>It might be hard to scale how much each factor
       influences the overall happiness score. We have access to a multitude
       of factors, but it is not clear how they all add up to the happiness
       score — we removed a few columns, as well.</li></ul>"),
      HTML("<ul><li>The columns might be hard to interpret unless there is a
      good explanation of what they mean. For example, it might be hard to
       understand the generosities column and its significance in the
       data.</li><li>Another limitation is the numbers in this data set.
       There is a diverse set of columns associated with scores, but what is
       considered a good score and a low score? Life expectancy is usually
       presented in years, which is why it might be confusing to differentiate
       if a life expectancy of 0.94 is optimal.</li></ul>"),
      h2("Ethical Question"),
      HTML("<ul><li>Is there any missing data, and are there any countries being
       left out? It is important to ask this question because it could reduce
       the representativeness of the samples causing the data to change every
       year.</li><li>How much does corruption affect happiness? This data can
       show us correlations between certain factors. If corruption is relatively
       high in a certain country causing the people to be miserable, that should
       be addressed.</li></ul>"),
      HTML("<ul><li>Is the data collection process accurate and ethical? To
      inspire change in the world, the data needs to uphold these standards.
      Thus, the Gallup World poll needs to be voluntary and transparent using
      various methods to collect their data.</li><li>Will the outcome of these
      scores diminish a country’s reputation? We have to consider how these
      scores will impact a country as people might assume it is a bad place
       to live.</li></ul>"),
      HTML("<ul><li>How will these scores make people feel about their own
      lives?
       The survey and score make an individual reflect on their own lives and
       where they are living — it can cause people to make drastic changes if
       their life is not where they want it to.</li><li>How do they define
       happiness, and who makes that decision? Happiness is subjective so it is
       important that we understand how it is defined, and who is making
       that definition for everyone.</li></ul>"),
    )
  )
)

# plot 1
continental_plot_sidebar <- sidebarPanel(
  selectInput(
    inputId = "continents",
    label = h4("select a following continent to view its trend"),
    choices = list(
      "Africa" = "Africa",
      "Americas" = "Americas",
      "Asia" = "Asia",
      "Europe" = "Europe",
      "Oceania" = "Oceania"
    )
  )
)

continental_plot_main <- mainPanel(
  plotlyOutput(outputId = "continental_plot"),
  tags$p(""),
  tags$p("In this interactive page, we get to see how the average happiness
  score of each
          continent changed over the years from 2015 to 2019. It's safe to
          conclude that this
          score is quite consistent, excluding the Americas and Europe.")
)

continental_plot_tab <- tabPanel(
  "Continental Happiness Trends",
  sidebarLayout(
    continental_plot_sidebar,
    continental_plot_main
  )
)

# plot 2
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
  plotlyOutput(outputId = "chart2"),
  p("How different measures vary with happiness was one of the main lessons we
    hoped to take away from this project. Understanding what variables
    correspond to increases in happiness (or Subjective Well Being) has plenty
    of policy ramifications. By targeting more tangible variables that covary
    best with happiness, policy makers should be able to indirectly affect
    subjective well-being."),
  p("It is important to understand when looking at these graphs that some of
  these variables are used to calculate happiness score so they should correlate
  by default. The Happiness Score variable runs on a scale from 0 to 10 and each
  of the variables have been rescaled to center around the average. A Life
  Expectancy score of 1.04 for example does not mean that the average life
  expectancy is 1.04 years, but that it is 4% higher than the global average.
")
)

chart2page <- tabPanel(
  title = "How do Variables Correlate with Happiness",
  sidebarLayout(
    chart2_widgets,
    chart2_main
  )
)


sidebar_panel_widget <- sidebarPanel(
  sliderInput(
    inputId = "map_selection",
    step = 1,
    label = h3("Year Slider"),
    min = min(happiness_df$Year),
    max = max(happiness_df$Year),
    sep = "",
    value = 2017
  )
)

main_panel_plot <- mainPanel(
  # Make plot interactive
  plotlyOutput(outputId = "happiness_plot")
)

chart3_tab <- tabPanel(
  "World Happiness Map",
  sidebarLayout(
    sidebar_panel_widget,
    main_panel_plot
  ),
  p(HTML("<b>The research question we answered through our chart is:</b>
    What country has the highest happiness score, and what country has
    the lowest for each year?")),
  p("This chart reveals information about Happiness Scores from 2015 to
    2019 through an interactive world map. It allows users to pick an
    individual year and look at the happiness scores corresponding to
    specific countries. By using a world map, individuals can see how
    happiness scores compare in different countries for a specific year,
    especially since our color scheme allows for easy comparisons between
    high and low happiness scores. Having a slider widget for the year
    allows for more control over what the user wants to display, and it was
    the best widget to answer our research question. When you hover over a
    country, you get a complete description detailing the year, the happiness
    scores, and the country name keeping only the most relevant information
    present."),
  p("The chart features a title and legend, but it does not contain labels
    for the x and the y-axis since they represent longitude and latitude to
    form the map. We note that some data for countries are unavailable, so
    it is colored gray. In the data, the United States and the United Kingdom
    were under abbreviations, which meant we had to rename them, or they
    would not have shown up on the map. "),
  img(src = "Smile.PNG", class = "smile-image")
)

# Conclusion
conclusion_tab <- tabPanel(
  title = "Conclusion and Insights",
  h1("Conclusion"),
  p("One insight that can be seen in the data is the fact that globally,
  happiness
  has remained relatively stagnant throughout all years present in the dataset.
  This can be seen from the the contiental trends graph. In fact, from 2015 to
  2019, the average happiness score among all countries increased by a mere .03
  points. Furthermore, there was not a consistent global trend during that time
  period. However, when looking at specific continents, bigger changes can be
  seen. For instance, in Europe, that same change between 2015 and 2019 was 0.22
  points, nearly 10 times greater than the global increase. Conversely, in the
  Americas, the average happiness score decreased by .19 points. This leads to
  the more nuanced insight that although overall global happiness is stagnant,
  it is diverging amongst continents."),
  p("In addition to learning about changes in happiness, our analysis shows
    what factors lead to those happiness changes. As clearly shown by the how do
  variables correlate with happiness charts, GDP per capita and life expectancy
  are the strongest predictors of happiness, while generosity is the least.
  This is a pretty intuitive result since the countries that have the highest
  GDPs per capita and life expectancy are wealthier, and thus able to provide
  better standards of living for their citizens. Although there is not a causal
  relationship between GDP per capita or life expectancy and happiness, they
  maintain a correlated relationship that is indicative of the broader causes of
      happiness."),
  p("Our analysis also showed which countries were the most, and least happy.
  While the Nordic countries were the happiest as a group, Denmark stood out as
  the happiest among that group. Although Denmark was traditionally a poorer
  country, relatively recent developments have provided Danish residents with an
  extremely high quality of life. The Nordic countries' high happiness scores
  may
  have been at least somewhat responsible for increasing Europe's average
  happiness score. Additionally, as demonstrated by the happiness map Thailand
  stands out in the region as uniquely happy compared to its neighbors. This
  shows the disparity that exists within regions. Unfortunately, the least happy
  country was the Central African Republic, which is not an outlier amongst its
  African neighbors who comprise the least happy continent on average."),
  p("The most important insight from our analysis comes from the regression
  analyses which shows which factors correlate the strongest to happiness.
  Since this chart clearly identifies GDP per capita and life expectancy as
  having the strongest relationships, governments seeking to increase their
  countries' happiness should make investments in these areas. Although there
  is nothing inherent about having a high GDP per capita and life expectancy
  that inherently creates happiness, these factors are indicative of broader
  economic
  and social development that are the underlying causes. Although this means
  there is not one quick fix to make people happy, it provides potential
  governments and NGOs with a broad roadmap for the areas that will make the
  biggest change in producing happier people.")
)


ui <- navbarPage(
  theme = my_theme,
  inverse = TRUE,
  # Home page title
  "World Happiness Project",
  intro_page,
  continental_plot_tab,
  chart2page,
  chart3_tab,
  conclusion_tab
)
