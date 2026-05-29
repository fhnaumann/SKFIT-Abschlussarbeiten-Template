# SKFIT-Abschlussarbeiten-Template (Typst)

This is the Typst version of the SKFIT thesis template. For the LaTeX version, switch to the [`main` branch](../../tree/main).

## Font requirement: Myriad Pro

The template uses **Myriad Pro** for headings. This is a proprietary Adobe font — it is not freely downloadable. Obtain it from your university IT department or supervisor. Without it, Typst will fall back to a system sans-serif and warn you at compile time; the document will still compile.

## Installing Typst

### macOS
```sh
brew install typst
```

### Linux
```sh
# Snap (most distros)
snap install typst

# Arch Linux
pacman -S typst

# Or download the binary from https://github.com/typst/typst/releases
```

### Windows
```sh
winget install --id Typst.Typst
```

## Online alternative

If you do not want to install anything locally, you can use the [Typst web app](https://typst.app). Upload the template files and compile directly in the browser. Note that you will still need to upload Myriad Pro as a font asset.

## VS Code integration

Install the [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension. It provides:

- Live PDF preview (updates on save)
- Syntax highlighting and code completion
- One-click export to PDF

## Getting started

1. On GitHub, make sure you are on the `typst` branch, then download the ZIP (Code → Download ZIP)
2. Extract the archive and open the folder in VS Code (or upload it to the Typst web app)
3. Edit the title page, chapters, and `references.bib` as needed
4. Build: `typst compile main.typ` or use the Tinymist live preview

&copy; Felix Naumann, 2025
