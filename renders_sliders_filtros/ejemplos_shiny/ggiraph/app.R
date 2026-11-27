library(shiny)
library(ggplot2)
library(ggiraph)

ui <- fluidPage(girafeOutput("g"), textOutput("sel"))

server <- function(input, output, session) {
  output$g <- renderGirafe({
    d <- transform(mtcars, auto = rownames(mtcars))
    p <- ggplot(d, aes(wt, mpg)) +
      geom_point_interactive(aes(tooltip = auto, data_id = auto))
    girafe(ggobj = p,
      options = list(opts_selection(type = "multiple")))
  })
  output$sel <- renderText(input$g_selected)
}

shinyApp(ui, server)
