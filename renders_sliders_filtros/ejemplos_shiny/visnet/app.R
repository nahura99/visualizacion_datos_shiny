library(shiny)
library(visNetwork)

ui <- fluidPage(visNetworkOutput("red"))

server <- function(input, output, session) {
  output$red <- renderVisNetwork({
    nodos <- data.frame(id = 1:5,
      label = c("UI", "Input", "Server", "Output", "Datos"))
    lazos <- data.frame(from = c(1, 2, 3, 4, 5),
                        to   = c(2, 3, 4, 1, 3))
    visNetwork(nodos, lazos)
  })
}

shinyApp(ui, server)
