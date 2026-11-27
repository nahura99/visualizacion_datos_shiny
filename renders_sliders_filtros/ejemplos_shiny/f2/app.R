library(shiny)

ui <- fluidPage(
  selectInput("cil", "1. Cilindros:", c(4, 6, 8), selected = 6),
  selectInput("auto", "2. Modelo:", choices = NULL),
  br(), br(), br(), br(), br(), br(), br()
)

server <- function(input, output, session) {
  observeEvent(input$cil, {
    modelos <- rownames(mtcars)[mtcars$cyl == input$cil]
    updateSelectInput(session, "auto", choices = modelos)
  })
}

shinyApp(ui, server)
