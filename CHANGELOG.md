# Changelog

## 2.1.0 (24/12/2026)

- Vazirmatn, a free font, is included and is the new Persian default.
- `\reportfonts` takes an optional size: `\reportfonts[0.95]{Vazirmatn}{Times New Roman}`.
- Font files in `fonts/` can also be named `Name-Regular.ttf` and `Name-Bold.ttf`.
- To keep B Nazanin, set `\reportfonts{B Nazanin}{Times New Roman}` in `config/theme.tex`.

## 2.0.2 (24/12/2026)

- Tables work with TeX Live 2026.

## 2.0.1 (24/12/2026)

- Fewer overfull lines in long Persian paragraphs.

## 2.0 (24/12/2026)

First public release.

- `config/theme.tex` sets the accent colour, fonts and chapter wording.
- Any number of authors (`\reportauthor`) and roles (`\reportrole`).
- Chapter headings follow the theme.
- `\definenote` adds draft notes for more co-authors.
- The bibliography heading follows the surrounding language.
- Sample content, vector figures, previews and an automatic build.
