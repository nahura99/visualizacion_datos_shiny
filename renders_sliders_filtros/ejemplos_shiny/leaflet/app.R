library(shiny)
library(leaflet)
library(maps)

ui <- fluidPage(leafletOutput("mapa", height = 400))

server <- function(input, output, session) {
  output$mapa <- renderLeaflet({
    uy <- map("world", "Uruguay", fill = TRUE, plot = FALSE)
    leaflet() |>
      addPolygons(data = uy, weight = 1, color = "#555",
                  fillColor = "#f2efe9", fillOpacity = 1) |>
      setView(lng = -56.19, lat = -34.90, zoom = 6) |>
      addCircleMarkers(lng = -56.19, lat = -34.90,
                       radius = 9, fillOpacity = 0.9,
                       popup = "Montevideo")
  })
}

shinyApp(ui, server)
