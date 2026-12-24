% researchreport.cls : bilingual (Persian/English) research report class.
% Writers never need to edit this file. Settings live in config/.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{researchreport}[2026/12/24 v2.1.0 Bilingual research report]

\newif\ifrr@final
\newif\ifrr@strictfonts
\newif\ifrr@persianmath
\DeclareOption{final}{\rr@finaltrue}             % hide draft notes
\DeclareOption{strictfonts}{\rr@strictfontstrue} % fail if a chosen font is missing
\DeclareOption{persianmathdigits}{\rr@persianmathtrue}
\ProcessOptions\relax
\LoadClass[12pt,a4paper,oneside]{report}

% ---------- Theme: defaults, overridden by config/theme.tex ----------
\newcommand{\reportaccent}[1]{\def\rr@accent{#1}}
% \reportfonts[Persian size relative to English]{Persian}{English}
\newcommand{\reportfonts}[3][1.1667]{%
  \def\rr@fascale{#1}\def\rr@fafontname{#2}\def\rr@enfontname{#3}}
\newcommand{\reportchapterword}[2]{\def\rr@chapfa{#1}\def\rr@chapen{#2}}
\reportaccent{1F4E79}
\reportfonts[0.95]{Vazirmatn}{Times New Roman}
\reportchapterword{فصل}{Chapter}
\InputIfFileExists{config/theme.tex}{}{}

% ---------- Modules ----------
% ORDER MATTERS. xepersian (in rr-language) must be the last package loaded.
\RequirePackage{template/rr-layout}
\RequirePackage{template/rr-floats}
\RequirePackage{template/rr-references}
\InputIfFileExists{config/custom.tex}{}{}
\RequirePackage{template/rr-language}
\RequirePackage{template/rr-titlepage}
\RequirePackage{template/rr-collab}
\input{config/metadata.tex}
\hypersetup{pdftitle={\rr@title@en},pdfauthor={\rr@pdfauthors}}
\endinput
