library(shiny)
library(bslib)

ui <- page_fluid(
  theme = bs_theme(version = 5, bootswatch = "flatly"),
  selectInput("esp", "Especie:", levels(iris$Species)),
  layout_columns(
    value_box("Observaciones", textOutput("n"), theme = "primary"),
    value_box("Largo medio del pétalo", textOutput("m"),
              theme = "success")
  )
)

server <- function(input, output, session) {
  d <- reactive(iris[iris$Species == input$esp, ])
  output$n <- renderText(nrow(d()))
  output$m <- renderText(round(mean(d()$Petal.Length), 2))
}

shinyApp(ui, server)
