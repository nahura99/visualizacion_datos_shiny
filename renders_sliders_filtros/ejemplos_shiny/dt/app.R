library(shiny)
library(DT)

ui <- fluidPage(
  DTOutput("tabla")
)

server <- function(input, output, session) {
  output$tabla <- renderDT({
    datatable(mtcars[, 1:6],
              options = list(pageLength = 6, lengthMenu = c(6, 12, 32)))
  })
}

shinyApp(ui, server)
