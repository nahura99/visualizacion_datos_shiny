library(shiny)

ui <- fluidPage(
  actionButton("ir", "Calcular", icon = icon("play"),
               class = "btn-primary"),
  actionLink("limpiar", "Reiniciar muestra"),
  verbatimTextOutput("valor")
)

server <- function(input, output, session) {
  output$valor <- renderPrint({
    c(boton = input$ir, enlace = input$limpiar)
  })
}

shinyApp(ui, server)
