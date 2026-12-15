OUTDIR = output

.PHONY: main.pdf open minimal clean

main.pdf:
	latexmk -synctex=1 -pdf -interaction=nonstopmode -halt-on-error -outdir=$(OUTDIR) main.tex

open: main.pdf
	open -a Skim $(OUTDIR)/main.pdf

minimal:
	mkdir -p $(OUTDIR)
	pdflatex -synctex=1 -output-directory=$(OUTDIR) main.tex

clean:
	$(RM) -r $(OUTDIR)
