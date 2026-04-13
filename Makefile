TYPST = typst

.PHONY: all clean watch

all: thesis.pdf

thesis.pdf: thesis.typ metadata.typ content/*.typ layout/*.typ thesis.bib
	$(TYPST) compile $<

watch:
	$(TYPST) watch thesis.typ

clean:
	rm -f thesis.pdf
