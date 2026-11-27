library(shiny)
library(reactable)

ui <- fluidPage(reactableOutput("tab"))

server <- function(input, output, session) {
  output$tab <- renderReactable({
    reactable(iris, filterable = TRUE, searchable = TRUE,
              defaultPageSize = 5, striped = TRUE)
  })
}

shinyApp(ui, server)
