OUTDIR = output
LATEXMK = latexmk -synctex=1 -pdf -interaction=nonstopmode -halt-on-error -outdir=$(OUTDIR)

.PHONY: all main.pdf short.pdf open open-short minimal clean

all: main.pdf short.pdf

# Full version, with proofs.
main.pdf:
	$(LATEXMK) main.tex

# Short version, for the proceedings.
short.pdf:
	$(LATEXMK) short.tex

open: main.pdf
	open -a Skim $(OUTDIR)/main.pdf

open-short: short.pdf
	open -a Skim $(OUTDIR)/short.pdf

minimal:
	mkdir -p $(OUTDIR)
	pdflatex -synctex=1 -output-directory=$(OUTDIR) main.tex

clean:
	$(RM) -r $(OUTDIR)
