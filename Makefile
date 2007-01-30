all: thesis.pdf

thesis.dvi: thesis.tex      \
            thesis.bbl      \
            divide.eps
	platex thesis
	platex thesis

thesis.bbl: references.bib
	platex thesis
	bibtex thesis

thesis.pdf: thesis.dvi
	dvipdfmx thesis
