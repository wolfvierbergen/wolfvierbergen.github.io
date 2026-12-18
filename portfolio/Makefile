# `make` builds main.pdf; `make clean` removes build files.
main.pdf: main.tex portfolio.cls build.py data/cv.yaml
	python3 build.py
	latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex

# `make pages` regenerates the website: ../README.md and the pages in
# ../Portfolio-for-Github-pages/ for entries with a `webpage:` field.
pages: data/cv.yaml make_pages.py
	python3 make_pages.py

clean:
	latexmk -C main.tex
	rm -rf generated

.PHONY: clean pages
