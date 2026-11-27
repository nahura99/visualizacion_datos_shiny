library(shiny)
library(formattable)

ui <- fluidPage(
  sliderInput("filas", "Filas:", 3, 10, 5),
  formattableOutput("tab")
)

server <- function(input, output, session) {
  output$tab <- renderFormattable({
    d <- head(mtcars[, c("mpg", "hp", "wt")], input$filas)
    formattable(d, list(
      mpg = color_tile("#EFF3FF", "#6BAED6"),
      hp  = color_bar("#FDBE85")
    ))
  })
}

shinyApp(ui, server)
