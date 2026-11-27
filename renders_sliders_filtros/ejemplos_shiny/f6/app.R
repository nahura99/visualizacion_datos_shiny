library(shiny)

ui <- fluidPage(
  checkboxInput("avanzado", "Opciones avanzadas", FALSE),
  conditionalPanel("input.avanzado == true",
    sliderInput("alfa", "Transparencia:", 0, 1, 0.6),
    selectInput("tema", "Tema:", c("minimal", "classic"))
  )
)

server <- function(input, output, session) {

}

shinyApp(ui, server)
