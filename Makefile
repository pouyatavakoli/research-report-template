.PHONY: all watch figures previews clean help

FIG_SRC := $(filter-out figures/src/palette.tex,$(wildcard figures/src/*.tex))
FIG_PDF := $(patsubst figures/src/%.tex,figures/%.pdf,$(FIG_SRC))

all:       ## Build build/main.pdf
	latexmk main.tex

watch:     ## Rebuild on every save
	latexmk -pvc main.tex

figures: $(FIG_PDF)  ## Rebuild figures from figures/src

figures/%.pdf: figures/src/%.tex figures/src/palette.tex
	@mkdir -p build/figures
	cd figures/src && pdflatex -interaction=nonstopmode -halt-on-error -output-directory=../../build/figures $*.tex >/dev/null
	cp build/figures/$*.pdf $@

previews: all  ## Refresh the README images (needs pdftoppm and Pillow)
	python3 docs/make-previews.py

clean:     ## Remove everything that was built
	rm -rf build

help:      ## Show this list
	@grep -E '^[a-z]+:.*##' $(MAKEFILE_LIST) | sed -E 's/:.*## */\t/' | expand -t 12
