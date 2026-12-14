# pdf2md

Converts documents to Markdown (or plain text for PDFs) with one command. It is a
`uv run --script` wrapper around `convert.py`; uv installs the pinned dependencies
declared in the script header (PyMuPDF 1.28.2, markitdown 0.1.7).

- PDF: PyMuPDF text in page order, NFKC-normalized (ligatures become plain letters,
  accents kept). No OCR: a scanned PDF gives empty output and a warning.
- docx, pptx, xlsx, html, htm, epub, csv: markitdown. A file of another type named
  explicitly (for example `.xml`) is tried with markitdown, with a warning.

The output goes next to each input, with the extension changed to `.md` (an existing
`.md` is overwritten).

## Install

    ln -s "$PWD/pdf2md.sh" ~/bin/pdf2md        # Linux/macOS, from the repo folder

On Windows see the comment in `pdf2md.ps1`.

## Use

    pdf2md paper.pdf                  # paper.md
    pdf2md --no-images slides.pptx    # images removed (non-PDF only)
    pdf2md --page-breaks book.pdf     # pages separated by \f instead of \n
    pdf2md docs/                      # recurse a folder (supported extensions only)
    pdf2md --help

By default PDF pages are joined with a newline, so page boundaries are lost. Use
`--page-breaks` when you need them (for example, to remove running heads or count pages).
