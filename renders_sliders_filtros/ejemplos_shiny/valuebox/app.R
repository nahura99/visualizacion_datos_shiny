library(shiny)
library(shinydashboard)

ui <- dashboardPage(
  dashboardHeader(title = "Tablero"),
  dashboardSidebar(sliderInput("cil", "Cilindros", 4, 8, 4, step = 2)),
  dashboardBody(fluidRow(
    valueBoxOutput("n", width = 6),
    infoBoxOutput("mpg", width = 6)
  ))
)

server <- function(input, output, session) {
  datos <- reactive(subset(mtcars, cyl == input$cil))
  output$n <- renderValueBox(
    valueBox(nrow(datos()), "Autos", icon = icon("car"),
             color = "blue"))
  output$mpg <- renderInfoBox(
    infoBox("Media mpg", round(mean(datos()$mpg), 1),
            icon = icon("gas-pump"), color = "green"))
}

shinyApp(ui, server)
