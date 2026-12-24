# Working as a team

## Daily routine

```bash
git pull                               # 1. always start here
# 2. write, then build and check the PDF
git status                             # 3. see what changed
git add chapters/02-method.tex
git commit -m "Explain the loss function"
git pull --rebase                      # 4. pick up anything new
git push
```

- Commit small, finished pieces, with a message that says what changed.
- Add files by name rather than using `git add .`, so nothing slips in by accident.
- Only push a version that builds.

GitHub Desktop does the same with **Pull**, **Commit** and **Push** buttons.

## Avoiding conflicts

- **One owner per chapter.** Leave a note rather than editing someone else's chapter.
- **Say so before editing shared files:** `main.tex`, `references.bib`, `config/` and `template/`.
- **One sentence per line** in `.tex` files keeps changes readable and conflicts small.
- **Build only your chapter** with `\includeonly{...}` in `main.tex`. Do not commit that line.
- **Try large changes on a branch,** then open a pull request.

## Draft notes

`\noteA{...}` and `\noteB{...}` print coloured notes. The `final` option in `main.tex` hides them, so remove it on your machine to see them. For a third person, add this to `config/metadata.tex`:

```latex
\definenote{C}{green!50!black}   % gives \noteC{...}
```

## If a conflict happens

1. Git names the files. Open each one and find the `<<<<<<<`, `=======` and `>>>>>>>` markers.
2. Keep the right text and delete the markers. Ask the other person if it is their text.
3. Run `git add` on the file, then `git rebase --continue`.
4. Build again, then push.

To back out: `git rebase --abort`.

## What stays out of Git

| Not uploaded | Why |
|---|---|
| `build/` | Recreated on every build |
| Font files, except Vazirmatn | Many are licensed |
| `papers/` | Source PDFs are usually under copyright |
| `private/` | Your own notes |

`git check-ignore -v <file>` shows which rule is skipping a file.
