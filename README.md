# Knowledge Synthesis in Health Research (ebook)

[![DOI](https://zenodo.org/badge/github/1484035309.svg)](https://doi.org/10.5281/zenodo.24847996)

A Quarto book built from the EPIB 629 lectures, one chapter per lecture.


**Read online:** <https://brophyj.com/knowledge-synthesis/>

**Cite:** see [`CITATION.cff`](CITATION.cff), or the "How to cite this book" section of the preface.

**Licence:** text CC BY-NC-ND 4.0; code MIT (see [`LICENSE.md`](LICENSE.md)).

## Building the book

Open `ebook/` in RStudio (or a terminal) and run:

    quarto render            # whole book -> _book/index.html
    quarto preview           # live preview while writing

Before each render, `purl_chapters.R` writes every chapter's R code to `code/<chapter>.R`.
`freeze: auto` means chunks are re-run only when their chapter changes.

## Layout

| Path | Contents |
|---|---|
| `_quarto.yml` | Book configuration and chapter list |
| `index.qmd` | Preface |
| `NN-*.qmd` | Chapters |
| `_common.R` | Shared setup sourced by every chapter |
| `references.bib`, `vancouver.csl` | Bibliography for the book |
| `images/chNN/` | Figures, one folder per chapter |
| `data/` | Saved copies of results from online databases |
| `code/` | Generated R scripts (do not edit) |

## Adding a chapter

1. Create `NN-short-name.qmd`, starting with `# Title {#sec-label}` and the setup chunk that sources `_common.R`.
2. Copy its figures into `images/chNN/` and any saved data into `data/`.
3. Add the file to `book: chapters:` in `_quarto.yml`.
4. Add its references to `references.bib`.
