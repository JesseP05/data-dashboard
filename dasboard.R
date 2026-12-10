library(shiny)
library(bslib)
library(DT)
library(dplyr)

# init files
clin_samps <- read.csv("~/Desktop/PanCan_samples_RNA.csv", header = T)
clin_samps <- clin_samps[!grepl("Normal", clin_samps$Sample), ] # verwijder normaal samples
clin_samps <- clin_samps %>%
  mutate(across(where(is.character), ~ na_if(.x, "'--"))) # verwijder '-- 

ui <- navbarPage(
  title = "Humane Kanker",
  theme = bs_theme(version = version_default(), preset = "united"),
  tabPanel("Dashboard",
             layout_columns(
               col_widths = c(6,2,4),
               
               card(
                 dataTableOutput("clin"), width = "80%"
               ),
               card(
                 plotOutput("pie")
               ),
               card(
                 "imaging", row_span = 2
               ),
               card(
                 "kmeier"
               ),
               card(
                 "bars"
               ),
               row_heigths = c(1,1)
             )
  ),
  tabPanel("About")
)
# Define server logic ----
server <- function(input, output) {
  output$clin <- renderDataTable(clin_samps)
  df <- iris
  output$pie <- renderPlot({
    ggplot(df, aes(x = "", fill = Species)) +
    geom_bar() +
    coord_polar(theta = "y")
  })
}

# Run the app ----
shinyApp(ui = ui, server = server)