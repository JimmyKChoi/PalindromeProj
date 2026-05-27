fasta.interp <- function(x) {
  lines <- readLines(x)
  header_text <- sub(">", "", lines[header_index])
  sequence_index <- grep(">", lines, invert = TRUE)
  sequence_text <- lines[sequence_index]
  df <- data.frame(header_text,sequence_text)
  names(df) <- c("header","sequence")
  odd_rows  <- seq(1, nrow(df), by = 2)
  even_rows <- seq(2, nrow(df), by = 2)
  even_strings <- paste0(df$header[even_rows], df$sequence[even_rows])
  df$sequence[odd_rows] <- paste0(df$sequence[odd_rows], even_strings)
  df <- df[odd_rows,]
  write.csv(df, file = "header_and_sequence.csv", row.names = FALSE, col.names = TRUE)
}

fasta.interp("tid_1002364_Hafnia_alvei.fna")
