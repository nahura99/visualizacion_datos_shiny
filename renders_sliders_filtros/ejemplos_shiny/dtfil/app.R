library(shiny)
library(DT)

ui <- fluidPage(
  DTOutput("tabla"),
  textOutput("n")
)

server <- function(input, output, session) {
  output$tabla <- renderDT({
    datatable(iris, filter = "top", rownames = FALSE,
              selection = "multiple",
              options = list(pageLength = 5))
  })
  output$n <- renderText(
    paste("Filas tras el filtro:", length(input$tabla_rows_all)))
}

shinyApp(ui, server)
