# Contributing

Thank you for helping. Small, focused changes are easiest to review.

1. Open an issue first for anything larger than a fix.
2. Create a branch and make one logical change.
3. Run `latexmk main.tex` and check the PDF in both a Persian and an English chapter.
4. If the look changed, run `make previews` and commit the new images.
5. Add a line to `CHANGELOG.md` and open a pull request.

## Where things belong

| Change | File |
|---|---|
| Margins, spacing, headers, section headings | `template/rr-layout.sty` |
| Figures and tables | `template/rr-floats.sty` |
| Bibliography and cross references | `template/rr-references.sty` |
| Fonts, direction, chapter headings, appendices | `template/rr-language.sty` |
| Title page and abstract | `template/rr-titlepage.sty` |
| Draft notes | `template/rr-collab.sty` |

- Internal commands start with `\rr@`. Commands for writers have plain names and are documented in `docs/GUIDE.md`.
- `xepersian` must stay the last package loaded.
- Do not commit licensed fonts, or images you do not have the right to share.
