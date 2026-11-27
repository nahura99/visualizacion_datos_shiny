library(shiny)

ui <- fluidPage(
  sliderInput("n", "Filas:", 1, 20, 5),
  actionButton("aplicar", "Aplicar filtro"),
  tableOutput("t")
)

server <- function(input, output, session) {
  datos <- reactive({
    head(mtcars[, 1:4], input$n)
  }) |>
    bindEvent(input$aplicar, ignoreNULL = FALSE)

  output$t <- renderTable(datos(), rownames = TRUE)
}

shinyApp(ui, server)
