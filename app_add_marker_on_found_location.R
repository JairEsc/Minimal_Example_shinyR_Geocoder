library(leaflet.extras)
library(shiny)

greenLeafIcon <- makeIcon(
  iconUrl = "https://leafletjs.com/examples/custom-icons/leaf-green.png",
  iconWidth = 38, iconHeight = 95,
  iconAnchorX = 22, iconAnchorY = 94,
  shadowUrl = "https://leafletjs.com/examples/custom-icons/leaf-shadow.png",
  shadowWidth = 50, shadowHeight = 64,
  shadowAnchorX = 4, shadowAnchorY = 62
)

ui <- fluidPage(
   leafletOutput("map"),
   verbatimTextOutput("search_found")
  
)

server <- function(input, output, session) {
  output$map <- renderLeaflet({
    leaflet() %>%
      addProviderTiles(providers$CartoDB.Positron,
                       options = tileOptions(noWrap = FALSE)) %>%
      addSearchOSM(options = searchOptions(##Por default lo agrega así.
        position = "topleft",
        hideMarkerOnCollapse = F,
        marker = list(
          # icon = greenLeafIcon,
          icon = greenLeafIcon,
          circle = list(
            radius = 50,
            weight = 3,
            color = 'yellow',
            stroke = TRUE,
            fill = TRUE
          )
        )))
  })
  
  output$search_found <- renderPrint({
    print("Location Found")
    print(input$map_search_location_found)##Si quieres construirlo con lat/long hazlo acá
  })
  
}

shinyApp(ui, server)