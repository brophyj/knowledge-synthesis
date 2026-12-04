# Pre-render step: write each chapter's R code to code/<chapter>.R, so readers
# can download and run a chapter's code as one script in RStudio.
#  - the shared setup in _common.R is pasted in, so each script stands alone;
#  - chunks marked eval: false (e.g. live database queries) appear commented out
#    with "## "; uncomment them to run;
#  - non-R chunks (Mermaid diagrams) are left out.
dir.create("code", showWarnings = FALSE)
common <- readLines("_common.R")
for (f in list.files(pattern = "^[0-9]{2}-.*\\.qmd$")) {
  out <- file.path("code", sub("\\.qmd$", ".R", f))
  suppressMessages(knitr::purl(f, output = out, documentation = 1, quiet = TRUE))
  x <- readLines(out)
  # drop commented-out Mermaid chunks (lines starting "## %%|" up to the next chunk separator)
  sep  <- grep("^## -{10,}", x)
  merm <- grep("^## %%\\|", x)
  drop <- unlist(lapply(merm[!duplicated(findInterval(merm, sep))], function(i) {
    nxt <- sep[sep > i]; i:(if (length(nxt)) nxt[1] - 1 else length(x))
  }))
  if (length(drop)) x <- x[-drop]
  # paste in the shared setup
  i <- grep('^source\\("_common.R"\\)', x)
  if (length(i)) x <- append(x[-i], common, after = i - 1)
  # keep the script only if the chapter has code beyond the shared setup
  code_lines <- setdiff(trimws(grep("^[^#]", x, value = TRUE)), trimws(common))
  code_lines <- code_lines[code_lines != "" & !grepl("^(suppressPackageStartupMessages|library|\\}\\))", code_lines)]
  if (length(code_lines) == 0) { unlink(out); next }
  header <- c(paste0("# R code for chapter: ", f),
              "# From 'Knowledge Synthesis in Health Research' (J.M. Brophy).",
              "# Run from the book's folder so that data/ is found.",
              "# Lines starting with '## ' are not run by default (e.g. live database queries).",
              "")
  writeLines(c(header, x), out)
}
