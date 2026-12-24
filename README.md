<div align="center">

# Research Report Template

**A clean, modular LaTeX template for bilingual Persian and English academic reports**

[![Build PDF](https://github.com/pouyatavakoli/research-report-template/actions/workflows/build.yml/badge.svg)](https://github.com/pouyatavakoli/research-report-template/actions/workflows/build.yml)
[![Licence: MIT](https://img.shields.io/badge/licence-MIT-1F4E79)](LICENSE)
![Engine: XeLaTeX](https://img.shields.io/badge/engine-XeLaTeX-C8741A)

[**Use this template**](https://github.com/pouyatavakoli/research-report-template/generate) · [Guide](docs/GUIDE.md) · [Cheat sheet](docs/CHEATSHEET.md) · [Working as a team](docs/COLLABORATION.md)

![Title page, Persian chapter, components and English chapter](docs/previews/hero.png)

</div>

Made for literature reviews, course projects and similar academic writing. You write the content; direction, fonts, numbering, captions, contents lists and references take care of themselves.

## Features

- **Truly bilingual.** Write each chapter in Persian or English. Headings, tables, captions and cross references follow the language.
- **Modular.** Content, settings and design live in separate folders, so you never touch design code to write.
- **Themed from one file.** Change the accent colour, fonts and chapter wording in `config/theme.tex`.
- **Any team size.** Add as many authors and roles as you need. Draft notes disappear in the final version.
- **Ready-made components.** Figures, figure groups, tables, equations, appendices and an IEEE bibliography.
- **Free font included.** Vazirmatn comes with the template, so Persian text looks the same on every computer. Switch to B Nazanin or any other font in one line.
- **Checked automatically.** GitHub Actions builds the PDF on every push.

## Gallery

| Contents | Persian chapter | Components |
|:---:|:---:|:---:|
| ![Contents page](docs/previews/contents.png) | ![Persian chapter](docs/previews/persian.png) | ![Equation, table and figures](docs/previews/components.png) |
| **English chapter** | **References** | **Title page** |
| ![English chapter](docs/previews/english.png) | ![Reference list](docs/previews/references.png) | ![Title page](docs/previews/title.png) |

## Quick start

1. Click [**Use this template**](https://github.com/pouyatavakoli/research-report-template/generate), create your own repository (public or private) and clone it.
2. Install a TeX distribution: [TeX Live](https://tug.org/texlive/) (Linux, Windows) or [MacTeX](https://tug.org/mactex/) (macOS). Details and fonts are in the [guide](docs/GUIDE.md#1-install).
3. Build:

   ```bash
   latexmk main.tex
   ```

   Your report is `build/main.pdf`.
4. Edit `config/metadata.tex`, then replace the sample chapters with your own.

## Structure

```text
main.tex               chapter list and options
config/
  metadata.tex         title, authors, roles, date, logo
  theme.tex            colour, fonts, chapter wording
  custom.tex           your own packages and macros
frontmatter/           abstracts
chapters/              one file per chapter
appendices/            one file per appendix
figures/               images, with editable sources in figures/src/
references.bib         bibliography
docs/                  guide, cheat sheet, team workflow
researchreport.cls     loads the modules below
template/              design modules: layout, floats, references,
                       language, title page, notes
```

You normally edit everything above `docs/` and nothing below it.

## Write like this

```latex
\begin{persian}
\chapter{روش پژوهش}\label{chap:method}
معماری \en{Transformer} \cite{vaswani2017attention} در \figref{fig:model} آمده است.

\insertfigure[width=0.8\linewidth]{model}{معماری مدل}{fig:model}
\end{persian}
```

## Make it yours

```latex
% config/theme.tex
\reportaccent{7A1F3D}                      % any HTML colour, 000000 for black
\reportfonts{B Nazanin}{Times New Roman}  % {Persian}{English}
\reportchapterword{بخش}{Chapter}           % what a chapter is called
```

To bring later template improvements into an existing report, see [Updating the design](docs/GUIDE.md#11-updating-the-design).

## Contributing

Bug reports and improvements are welcome: see [CONTRIBUTING.md](CONTRIBUTING.md). Changes are recorded in [CHANGELOG.md](CHANGELOG.md).

## Licence

The template is under the [MIT Licence](LICENSE). What you write with it is yours. The bundled [Vazirmatn](https://github.com/rastikerdar/vazirmatn) font has its own free licence, the [SIL Open Font Licence](fonts/OFL.txt).
