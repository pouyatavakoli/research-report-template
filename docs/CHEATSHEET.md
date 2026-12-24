# Cheat sheet

The full reference is in the [guide](GUIDE.md).

## Build

```bash
latexmk main.tex        # build once, gives build/main.pdf
latexmk -pvc main.tex   # rebuild on every save (Ctrl+C stops)
latexmk -C main.tex     # clean, if a build gets stuck
```

## LaTeX in one minute

| To get | Type |
|---|---|
| New paragraph | a blank line |
| Bold / italic | `\textbf{...}` / `\textit{...}` |
| Bullet list | `\begin{itemize} \item one \end{itemize}` |
| Comment (not printed) | `% note to self` |
| Literal `% & _ # $` | `\% \& \_ \# \$` |

## Languages

| To get | Type |
|---|---|
| Persian or English block | `\begin{persian} ... \end{persian}`, `\begin{english} ... \end{english}` |
| English inside Persian | `\en{Transformer}` |
| Persian inside English | `\fa{یادگیری}` |
| Number with Persian digits | `\fanum{90.67}` |

## Components

```latex
\insertfigure[width=0.8\linewidth]{file}{Caption}{fig:name}

\begin{figuregroup}{Overall caption}{fig:pair}
  \subimage{first}{Left}{fig:left}
  \subimage{second}{Right}{fig:right}
\end{figuregroup}

\begin{datatable}{SCC}{Caption}{tab:name}
  \tablehead{Method & Accuracy & Time}
  Baseline & 0.71 & 1.2 \\
\end{datatable}

\begin{equation}
  y = wx + b \label{eq:line}
\end{equation}
```

## Refer to things

`\figref{fig:x}`, `\tabref{tab:x}`, `\eqnref{eq:x}`, `\secref{sec:x}`, `\chapref{chap:x}` and `\cite{key}`.

The words "Figure" or "شکل" are added for you.

## Maths

| To get | Type |
|---|---|
| In a line / on its own line | `$x^2$` / `\[ x^2 \]` |
| Power / subscript | `x^{10}` / `x_i` |
| Fraction / square root | `\frac{a}{b}` / `\sqrt{x}` |
| Sum | `\sum_{i=1}^{n} x_i` |
| Greek letters | `\alpha`, `\beta`, `\theta` |
| Comparison | `\le`, `\ge`, `\neq`, `\approx` |
| Words inside maths | `\text{if } x > 0` |

## When it breaks

Read the **first** error: it gives the file and line. The usual cause is a missing `}`, a missing `\end{...}`, or an unescaped `%`, `&` or `_`.
