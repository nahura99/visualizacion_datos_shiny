library(shiny)
library(networkD3)

ui <- fluidPage(simpleNetworkOutput("red"))

server <- function(input, output, session) {
  output$red <- renderSimpleNetwork({
    d <- data.frame(origen  = c("A", "A", "B", "C"),
                    destino = c("B", "C", "D", "D"))
    simpleNetwork(d, zoom = TRUE, fontSize = 18,
                  opacity = 1, linkDistance = 130,
                  charge = -400)
  })
}

shinyApp(ui, server)
