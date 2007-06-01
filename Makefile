all: thesis.pdf

thesis.dvi: thesis.tex  \
            thesis.bbl
	platex thesis
	platex thesis

thesis.bbl: references.bib
	platex thesis
	jbibtex thesis
	perl del_null_comments.pl thesis.bbl

thesis.pdf: thesis.dvi                \
            divide.eps                \
            execution-image.eps       \
            objects-relationship.eps  \
            screenshot_bbs.eps        \
            system-overview.eps       \
            UI-thread-image-a.eps     \
            UI-thread-image-b.eps     \
            UI-thread-image-c.eps     \
            UI-thread-image-d.eps
	dvipdfmx thesis
