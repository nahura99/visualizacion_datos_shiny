library(shiny)
library(ggplot2)

ui <- fluidPage(sidebarLayout(
  sidebarPanel(width = 4,
    sliderInput("hp", "Potencia:", 50, 340, c(60, 250)),
    checkboxGroupInput("cil", "Cilindros:", c(4, 6, 8),
                       selected = c(4, 6, 8))
  ),
  mainPanel(width = 8,
    textOutput("n"),
    plotOutput("g", height = "260px"),
    tableOutput("t")
  )
))

server <- function(input, output, session) {
  datos <- reactive({
    subset(mtcars, hp >= input$hp[1] & hp <= input$hp[2] &
             cyl %in% input$cil)
  })
  output$n <- renderText(paste("Casos:", nrow(datos())))
  output$g <- renderPlot({
    ggplot(datos(), aes(wt, mpg)) + geom_point(size = 3) +
      theme_minimal()
  }, res = 96)
  output$t <- renderTable(head(datos()[, 1:4], 4), rownames = TRUE)
}

shinyApp(ui, server)
