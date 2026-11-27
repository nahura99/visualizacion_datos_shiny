library(shiny)
library(wordcloud2)

ui <- fluidPage(wordcloud2Output("nube"))

server <- function(input, output, session) {
  output$nube <- renderWordcloud2({
    d <- data.frame(
      word = c("democracia", "salarios", "trabajo", "Estado",
               "partidos", "sindicatos", "reforma", "bienestar"),
      freq = c(40, 30, 28, 26, 22, 20, 18, 17))
    wordcloud2(d, size = 0.5)
  })
}

shinyApp(ui, server)
