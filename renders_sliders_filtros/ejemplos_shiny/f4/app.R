library(shiny)

ui <- fluidPage(
  actionButton("todo", "Todo"), actionButton("nada", "Limpiar"),
  checkboxGroupInput("esp", "Especies:", levels(iris$Species),
                     selected = "setosa"),
  textOutput("n")
)

server <- function(input, output, session) {
  observeEvent(input$todo, updateCheckboxGroupInput(
    session, "esp", selected = levels(iris$Species)))
  observeEvent(input$nada, updateCheckboxGroupInput(
    session, "esp", selected = character(0)))
  output$n <- renderText(
    paste("Filas:", sum(iris$Species %in% input$esp)))
}

shinyApp(ui, server)
