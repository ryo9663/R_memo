library(shiny)
library(bslib)
library(rmarkdown)

ui <- fluidPage(
  theme = bs_theme(bootswatch = "darkly"),
  titlePanel("R Memo"),
  sidebarLayout(
    sidebarPanel(
      textInput("filename", "保存ファイル名", "memo.pdf", placeholder = "ファイル名を入力"),
      downloadButton("saveBtn", "ダウンロード"),
      hr(),
      actionButton("clearBtn", "内容をクリア", class = "btn-danger"),
      hr(),
      h4("ステータス"),
      textOutput("char_count")
    ),
    mainPanel(
      textAreaInput("memo_text", "メモエリア:",
        value = "",
        placeholder = "ここに文字を入力",
        width = "100%", height = "600%"
      )
    )
  )
)

server <- function(input, output, session) {
  output$saveBtn <- downloadHandler(
    filename = function() {
      input$filename
    },
    content = function(file) {
      temp_md <- tempfile(fileext = ".md")
      writeLines(input$memo_text, temp_md)
      rmarkdown::render(
        input = temp_md,
        output_file = file,
        output_format = "pdf_document",
        quiet = TRUE
      )
    }
  )
}

shinyApp(ui = ui, server = server)
