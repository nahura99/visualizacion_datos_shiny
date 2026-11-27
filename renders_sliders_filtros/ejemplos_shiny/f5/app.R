library(shiny)

ui <- fluidPage(
  checkboxGroupInput("cil", "Cilindros:", c(4, 6, 8),
                     inline = TRUE),
  plotOutput("g", height = "200px")
)

server <- function(input, output, session) {
  output$g <- renderPlot({
    validate(need(input$cil,
                  "Elegí al menos una opción de cilindros."))
    hist(mtcars$mpg[mtcars$cyl %in% input$cil],
         main = "", xlab = "mpg")
  })
}

shinyApp(ui, server)
