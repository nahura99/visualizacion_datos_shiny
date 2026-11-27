library(shiny)

ui <- fluidPage(
  selectInput("tipo", "Filtrar por:", c("Número", "Categoría")),
  uiOutput("control")
)

server <- function(input, output, session) {
  output$control <- renderUI({
    if (input$tipo == "Número") {
      sliderInput("v", "Rango de mpg:", 10, 35, c(15, 25))
    } else {
      checkboxGroupInput("v", "Cilindros:", c(4, 6, 8),
                         selected = 4, inline = TRUE)
    }
  })
}

shinyApp(ui, server)
