library(shiny)

ui <- fluidPage(
  selectInput("esp", "Especie:", levels(iris$Species)),
  downloadButton("bajar", "Descargar CSV")
)

server <- function(input, output, session) {
  output$bajar <- downloadHandler(
    filename = function() paste0("iris_", input$esp, ".csv"),
    content  = function(file) {
      write.csv(subset(iris, Species == input$esp), file,
                row.names = FALSE)
    }
  )
}

shinyApp(ui, server)
