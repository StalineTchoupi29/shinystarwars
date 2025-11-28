#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(dplyr)
library(ggplot2)

ui <- fluidPage(

    # Application title
    titlePanel("Star Wars"), 
    h2("Evil Romain"),

    sidebarLayout(
        sidebarPanel(
            sliderInput(inputId ="taille",
                        label = "Height of characters",
                        min = 0,
                        max = 250,
                        value = 30)
        ),


        mainPanel(
           plotOutput(outputId = "StarWarsPlot")
        )
    )
)

server <- function(input, output) {

    output$StarWarsPlot <- renderPlot({
        
        x    <- faithful[, 2]
        taille <- seq(min(x), max(x), length.out = input$taille + 1)

        starwars |> 
          filter(height > input$taille) |>
          ggplot(aes(x = height)) +
          geom_histogram(
            binwidth = 10, 
            fill = "darkgray", 
            color = "white"
          )
    })
}

shinyApp(ui = ui, server = server)
