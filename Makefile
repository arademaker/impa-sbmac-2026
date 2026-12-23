# O nome do exe vem do `[[lean_exe]]` do lakefile.toml.
EXE := impa-2026

.PHONY: all slides serve cache demos clean roteiro

all: slides

# Escreve _slides/aulaN/index.html e a página inicial _slides/index.html.
slides:
	lake exe $(EXE)
	python3 scripts/pages_index.py

# reveal.js precisa ser servido por HTTP; abrir o index.html do sistema de
# arquivos deixa os assets inacessíveis. `verso-serve` é o servidor de
# desenvolvimento do próprio Verso. Sirva um deck por vez:
#   make serve DECK=aula1
DECK := aula1
serve: slides
	lake exe verso-serve _slides/$(DECK)

# Binários da Mathlib (chega via cslib; a ordem dos require no lakefile
# garante que o download funcione em vez de compilar da fonte).
cache:
	lake exe cache get

# Os blocos de vibe coding devem compilar com este toolchain. Arquivos
# `*Live.lean` são para escrever ao vivo (incompletos de propósito) e ficam
# de fora.
DEMOS := $(filter-out %Live.lean,$(wildcard Demos/*/*.lean))

demos:
	@for f in $(DEMOS); do echo "lake env lean $$f"; lake env lean $$f || exit 1; done

# doc/aula-XX.pdf, para imprimir. Ex.: make roteiro N=01
CHROME := /Applications/Google Chrome.app/Contents/MacOS/Google Chrome
N := 01
roteiro:
	pandoc doc/aula-$(N).md --standalone --embed-resources \
	  --css scripts/roteiro-print.css \
	  --metadata pagetitle="Roteiro aula $(N)" -o _roteiro.html
	"$(CHROME)" --headless --disable-gpu --no-pdf-header-footer \
	  --print-to-pdf=doc/aula-$(N).pdf _roteiro.html
	rm -f _roteiro.html

clean:
	rm -rf _slides
