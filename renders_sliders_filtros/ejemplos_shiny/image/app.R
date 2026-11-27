library(shiny)

ui <- fluidPage(
  sliderInput("n", "Puntos:", 50, 1000, 300),
  imageOutput("img", height = "auto")
)

server <- function(input, output, session) {
  output$img <- renderImage({
    archivo <- tempfile(fileext = ".png")
    png(archivo, width = 500, height = 300)
    set.seed(1)
    plot(rnorm(input$n), rnorm(input$n), pch = 19,
         col = "#7B3294AA", xlab = "x", ylab = "y")
    dev.off()
    list(src = archivo, contentType = "image/png",
         width = "100%", alt = "Nube de puntos")
  }, deleteFile = TRUE)
}

shinyApp(ui, server)
