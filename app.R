library(shiny)
library(bslib)

ui <- fluidPage(
  theme = bs_theme(bootswatch = "darkly"),
  titlePanel("R Memo"),
  sidebarLayout(
    sidebarPanel(
      textInput("filename", "保存ファイル名", "memo.txt", placeholder = "ファイル名を入力"),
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
  # 文字数カウント
  output$char_count <- renderText({
    text_length <- nchar(input$memo_text)
    paste0("現在の文字数: ", text_length, " 文字")
  })

  # クリア
  observeEvent(input$clearBtn, {
    updateTextAreaInput(session, "memo_text", value = "")
  })

  # 保存
  output$saveBtn <- downloadHandler(
    filename = function() {
      input$filename
    },
    content = function(file) {
      writeLines(input$memo_text, file)
    }
  )
}

shinyApp(ui = ui, server = server)
