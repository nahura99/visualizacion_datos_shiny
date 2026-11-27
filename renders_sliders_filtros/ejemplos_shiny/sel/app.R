library(shiny)

ui <- fluidPage(
  selectInput("sel", "Variable:",
    choices = c("Peso" = "wt", "Potencia" = "hp",
                "Cilindros" = "cyl")),
  br(), br(), br(), br(),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    input$sel
  })
}

shinyApp(ui, server)
