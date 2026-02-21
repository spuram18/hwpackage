#server.R
library(shiny)

server <- function(input, output, session) {

  selectedData <- reactive({
    iris[, c(input$xcol, input$ycol)]
  })

  clusters <- reactive({
    runkmeans(selectedData(), input$clusters)
  })

  output$plot1 <- renderPlot({
    plotkmeans(selectedData(), clusters())
    })
}
