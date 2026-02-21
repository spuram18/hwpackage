#app.R
library(shiny)

source("ui.R")
source("sourche.R")

shinyApp(server = server, ui = ui)
