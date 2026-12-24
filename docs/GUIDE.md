# Guide

Short on time? Use the [cheat sheet](CHEATSHEET.md).

## 1. Install

| System | Install |
|---|---|
| Windows | [TeX Live](https://tug.org/texlive/) (full) |
| macOS | [MacTeX](https://tug.org/mactex/) |
| Ubuntu, Debian | `sudo apt install texlive-full` |

A smaller set for Ubuntu and Debian:

```bash
sudo apt install texlive-xetex texlive-lang-arabic texlive-science texlive-bibtex-extra texlive-latex-extra texlive-fonts-recommended fonts-texgyre fonts-hosny-amiri biber latexmk
```

### Fonts

The defaults are **Vazirmatn** (Persian) and **Times New Roman** (English).

- **Vazirmatn** is free and included in `fonts/`. There is nothing to install.
- **Times New Roman** is already present on Windows and macOS. On Ubuntu and Debian: `sudo apt install ttf-mscorefonts-installer`. Without it, the free TeX Gyre Termes is used, which looks very similar.

**To use another Persian font,** such as B Nazanin, change one line in `config/theme.tex`:

```latex
\reportfonts{B Nazanin}{Times New Roman}
```

Then install the font on your system (on Linux, copy it to `~/.local/share/fonts` and run `fc-cache -f`) or put its files in [`fonts/`](../fonts/README.md). B Nazanin is not included, because it has its own licence.

If a font is missing, the build uses a free substitute and prints a warning. **Line and page breaks will differ.** For a final version, add `strictfonts` so that the build stops instead:

```latex
\documentclass[final,strictfonts]{researchreport}
```

## 2. Build

```bash
latexmk main.tex        # or: make
latexmk -pvc main.tex   # or: make watch
latexmk -C main.tex     # clean
```

The PDF is `build/main.pdf`. In any other editor, choose **XeLaTeX** as the compiler and **Biber** for the bibliography.

**VS Code:** install the LaTeX Workshop extension and open the project folder. The settings are included, so saving a file builds the report.

## 3. Settings

### Title page: `config/metadata.tex`

| Command | Use |
|---|---|
| `\reportfield{name}{Persian}{English}` | `title`, `subtitle`, `university`, `faculty`, `department`, `course`, `date`. Empty fields are hidden. |
| `\reportauthor[id]{Persian}{English}` | One line per author. The student id is optional. |
| `\reportrole{Persian role}{English role}{Persian name}{English name}` | Supervisor, adviser, group lead and so on. |
| `\universitylogo{file}` | Image in `figures/`, without its extension. |

`\makereporttitle` prints the Persian title page and `\makeenglishtitle` the English one. Use either or both in `main.tex`.

### Look: `config/theme.tex`

| Command | Use |
|---|---|
| `\reportaccent{1F4E79}` | Colour of headings, rules and caption labels |
| `\reportfonts[size]{Persian}{English}` | Font names as your system lists them. The optional size scales Persian against English: 0.95 suits Vazirmatn, and the default 1.1667 suits B Nazanin. |
| `\reportchapterword{فصل}{Chapter}` | What a chapter is called |

### Class options: `main.tex`

| Option | Effect |
|---|---|
| `final` | Hides draft notes |
| `strictfonts` | Stops the build if a chosen font is missing |
| `persianmathdigits` | Persian digits in mathematics |

## 4. Languages

Persian is the default. Put a whole chapter, including its `\chapter` line, inside one environment:

```latex
\begin{english}
\chapter{Results}\label{chap:results}
English text with \fa{فارسی} inside.
\end{english}
```

Type the half space (ZWNJ) with your keyboard's Persian layout, often Shift+Space. Save files as UTF-8.

## 5. Chapters and appendices

1. Create `chapters/04-discussion.tex`.
2. Add `\include{chapters/04-discussion}` to `main.tex`.

Appendices work the same way, after `\appendix`. All numbering updates itself.

## 6. Figures

Put images (`.pdf`, `.png`, `.jpg`) in `figures/`. Leave out the folder and extension.

```latex
\insertfigure[width=0.8\linewidth]{sample-workflow}{Caption}{fig:workflow}
```

The optional argument accepts any `\includegraphics` option. For several images:

```latex
\begin{figuregroup}{Overall caption}{fig:charts}
  \subimage{sample-curve}{First}{fig:curve}
  \subimage{sample-bars}{Second}{fig:bars}
\end{figuregroup}
```

Each takes 0.48 of the line. For three across, use `\subimage[0.31]{...}`. In Persian, the first image is on the right.

The sample figures are drawn in LaTeX. Edit their sources in `figures/src/` and run `make figures`.

## 7. Tables

```latex
\begin{datatable}{SCC}{Caption}{tab:results}
  \tablehead{Method & Accuracy & Time}
  Baseline & 0.71 & 1.2 \\
\end{datatable}
```

`S` is a start-aligned column and `C` a centred one; both stretch to fill the line. `l`, `c` and `r` also work. In Persian, columns run right to left. For Persian digits use `\fanum{0.71}`.

A table longer than a page needs `longtable`: add it in `config/custom.tex`.

## 8. Cross references

| Command | In English | In Persian |
|---|---|---|
| `\figref{fig:x}` | Figure 2.1 | شکل … |
| `\tabref{tab:x}` | Table 2.1 | جدول … |
| `\eqnref{eq:x}` | Equation (2.1) | رابطه (…) |
| `\eqref{eq:x}` | (2.1) | (…) |
| `\secref{sec:x}` | Section 2.1 | بخش … |
| `\chapref{chap:x}` | Chapter 2 | فصل … |

Label prefixes: `chap:`, `sec:`, `fig:`, `tab:`, `eq:`, `app:`.

## 9. Bibliography

Add BibTeX entries to `references.bib` and cite them with `\cite{key}`. Only cited works are listed.

- For a Persian source, add `langid = {persian}` to the entry.
- To change the style, edit `style=ieee` in `template/rr-references.sty`.
- `\printreferences` prints a Persian heading, or an English one inside the `english` environment.

## 10. Before you submit

1. Replace every placeholder in `config/metadata.tex`, the abstracts and the sample chapters, and delete the `sample-*` figures.
2. Set `[final,strictfonts]`.
3. Run a clean build and search the log for "undefined" and "Overfull".
4. Check your university's rules on margins and spacing. Both are in `template/rr-layout.sty`.

## 11. Updating the design

Your report is separate from the template, so updates arrive only when you ask. Commit your work first, then run:

```bash
git remote add template https://github.com/pouyatavakoli/research-report-template.git   # once
git fetch template
git checkout template/main -- researchreport.cls template/
```

Build, check the result and commit. This replaces only the design files, never your content or `config/`.

The template's MIT licence covers these design files. If your report has a different licence, or none, move `LICENSE` to `template/LICENSE` to make that clear.

## 12. Troubleshooting

| Symptom | Fix |
|---|---|
| "requires XeTeX" | Build with XeLaTeX, not pdfLaTeX |
| `??` or `[key]` in the PDF | Run `latexmk`, not a single `xelatex` pass, and check the label or key |
| Package order error from `bidi` | Add packages only in `config/custom.tex` |
| "Required font not found" | Install the font, or remove `strictfonts` |
| Odd errors after an interrupted build | `latexmk -C main.tex`, then rebuild |
