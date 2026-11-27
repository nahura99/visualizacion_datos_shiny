library(shiny)

ui <- fluidPage(
  fileInput("archivo", "Subí un CSV:", accept = ".csv",
            buttonLabel = "Buscar...",
            placeholder = "Ningún archivo"),
  tableOutput("vista")
)

server <- function(input, output, session) {
  output$vista <- renderTable({
    req(input$archivo)
    head(read.csv(input$archivo$datapath), 5)
  })
}

shinyApp(ui, server)
