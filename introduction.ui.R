

introduction_tab <- tabPanel(
  fluidPage(
    titlePanel("Analyzing Happiness"),
    sidebarLayout(position = "right",
                  sidebarPanel(
                    width = 4,
                    h4("Data"),
                    p("Our app uses data through Kaggle, a resource that 
                      provides tools to do data science work. The data is titled
                      “World Happiness Report”, it can be found through this",
                      a("link.", 
                        href = "https://www.kaggle.com/datasets/unsdsn/world-happiness")),
                  ),
                  mainPanel(
                    width = 6,
                    img(src = "happiness.png", height = 100, width = 100),
                    p("Our project dives into the World Happiness Report from 
                    2015 to 2019, which 
    takes into consideration multiple factors: life expectancy, GDP per capita, 
    generosity, freedom, and government corruption. Happiness is an important 
    indicator of many things, such as the quality of life — it is important 
    for our brains, bodies, and society as a whole. We hope to get a better
    understanding of world happiness through our project by addressing our
    4 main questions."),
                    h2("Main Questions"),
                    h4("How has the happiness of the world changed throughout 
                       the years?"),
                    p("We have access to a wide range of data that can tell us 
                      about how the happiness of the world has changed from 2015
                      to 2019. There will always be variations in happiness, so 
                      we should push to understand these differences in order to
                      drive future policy decisions. The data may also reflect
                      how certain events in a particular time have shaped 
                      happiness around the world."),
                    h4("How do these factors influence the overall happiness 
                       score?"),
                    p("People have different perceptions of what constitutes
                      happiness, but we have been provided specific features to 
                      help identify it. This allows us to find patterns in the
                      data. For example, we might acknowledge that a low 
                      happiness report for a certain country is attributed to a 
                      low life expectancy exacerbated by government 
                      corruption."),
                    h4("What country has the highest happiness score, and what 
                       country has the lowest for each year"),
                    p("In the description of the World Happiness Report dataset,
                      there was mention of how happiness indicators could be 
                      used to inform policy-making decisions. Having this data,
                      we can identify which countries have the highest happiness 
                      score and learn from their achievements. We can also 
                      address the issues in places where happiness is the 
                      lowest. By looking at these shifts in happiness throughout
                      the years, we can model decisions that will ultimately 
                      increase happiness scores amidst hectic years, and make 
                      assumptions for the future."),
                    h4("Which countries had the biggest increase in happiness 
                       scores and which country had the biggest decrease in 
                       happiness scores?"),
                    p("Since our dataset only starts in 2015, every country is 
                      starting at a different place. Countries with lots of 
                      resources have an inherent advantage in producing happy 
                      people. However, by looking at the changes, we can see 
                      which countries are having the biggest changes in 
                      happiness, and examine what other factors may be 
                      contributing to these changes."),
                    h2("What are possible limitations or problems with 
                       this data?"),
                    HTML("<ul><li>Once again, there could be missing countries 
                         from the dataset. Many organizations have different 
                         definitions for a country, so it is important to know 
                         what our data describes. If countries are being left 
                         out on purpose, that is an ethical question that we 
                         must address.</li><li>It might be hard to scale how 
                         much each factor influences the overall happiness 
                         score. We have access to a multitude of factors, but 
                         it is not clear how they all add up to the happiness 
                         score — we removed a few columns, as well.</li></ul>"),
                    HTML("<ul><li>The columns might be hard to interpret unless
                         there is a good explanation of what they mean. For
                         example, it might be hard to understand the 
                         generosities column and its significance in 
                         the data.</li><li>Another limitation is the numbers
                         in this data set. There is a diverse set of columns 
                         associated with scores, but what is considered a good 
                         score and a low score? Life expectancy is usually 
                         presented in years, which is why it might be confusing 
                         to differentiate if a life expectancy of 0.94 
                         is optimal.</li></ul>"),
                    
                    h2("Ethical Question"),
                    HTML("<ul><li>Is there any missing data, and are there any 
                         countries being left out? It is important to ask this 
                         question because it could reduce the representativeness
                         of the samples causing the data to change every year.
                         </li><li>How much does corruption affect happiness? 
                         This data can show us correlations between certain 
                         factors. If corruption is relatively high in a certain
                         country causing the people to be miserable, that should 
                         be addressed.</li></ul>"),
                    HTML("<ul><li>Is the data collection process accurate and
                         ethical? To inspire change in the world, the data needs
                         to uphold these standards. Thus, the Gallup World poll
                         needs to be voluntary and transparent using various
                         methods to collect their data.</li><li>Will the outcome
                         of these scores diminish a country’s reputation? We
                         have to consider how these scores will impact a country
                         as people might assume it is a bad place to live
                         .</li></ul>"),
                    HTML("<ul><li>How will these scores make people feel about 
                         their own lives? The survey and score make an 
                         individual reflect on their own lives and where they 
                         are living — it can cause people to make drastic 
                         changes if their life is not where they want it to.
                         </li><li>How do they define happiness, and who makes 
                         that decision? Happiness is subjective so it is 
                         important that we understand how it is defined, and 
                         who is making that definition for 
                         everyone.</li></ul>"),
                  )
    )
  ),


ui <- navbarPage(
  
  
  introduction_tab
)
)