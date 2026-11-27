library(shiny)

ui <- fluidPage(
  selectInput("cil", "Cilindros:", c(4, 6, 8)),
  plotOutput("g", height = "300px")
)

server <- function(input, output, session) {
  output$g <- renderCachedPlot({
    d <- subset(mtcars, cyl == input$cil)
    barplot(d$mpg, names.arg = rownames(d), las = 2, cex.names = .7,
            col = "#41AB5D", ylab = "mpg")
  },
  cacheKeyExpr = { input$cil })
}

shinyApp(ui, server)
