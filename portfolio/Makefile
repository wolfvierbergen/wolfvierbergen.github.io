# `make` builds main.pdf; `make clean` removes build files.
main.pdf: main.tex portfolio.cls build.py data/cv.yaml
	python3 build.py
	latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex

clean:
	latexmk -C main.tex
	rm -rf generated

.PHONY: clean
