"""Gera _slides/index.html: a página inicial do site, com um link por deck.

Varre _slides/aula*/index.html, lê o <title> de cada deck e monta a lista em
ordem. Rode depois de `lake exe impa-2026` (o alvo `make slides` faz os dois).
"""
import html
import re
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "_slides"

PAGE = """<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Introdução ao Lean: programas, teoremas e provas com IA</title>
<style>
  body {{ font-family: "Helvetica Neue", Helvetica, Arial, sans-serif;
         color: #334155; max-width: 42rem; margin: 0 auto; padding: 2rem 1.5rem; }}
  h1 {{ color: #0073A3; font-size: 1.7rem; line-height: 1.3; }}
  a {{ color: #0073A3; }}
  ol.aulas {{ padding-left: 1.2rem; }}
  ol.aulas li {{ margin: 0.7rem 0; font-size: 1.1rem; }}
  footer {{ margin-top: 3rem; font-size: 0.85rem; color: #64748b;
            border-top: 1px solid #e2e8f0; padding-top: 1rem; }}
</style>
</head>
<body>
<h1>Introdução ao Lean:<br>programas, teoremas e provas com IA</h1>
<p>Minicurso gravado para o <a href="https://www.youtube.com/@impabr">canal do
IMPA no YouTube</a>, em parceria com a
<a href="https://www.sbmac.org.br/comissao-especial-para-matematica-e-inteligencia-artificial/">Comissão
Especial para Matemática e Inteligência Artificial da SBMAC</a>. Os slides
abaixo são publicados à medida que as aulas ficam prontas.</p>
<ol class="aulas">
{items}
</ol>
<p>Para experimentar o Lean sem instalar nada:
<a href="https://live.lean-lang.org">live.lean-lang.org</a>. Para instalar:
<a href="https://lean-lang.org/install/">lean-lang.org/install</a>.</p>
<footer>
Fontes dos slides, demos e instruções no repositório
<a href="https://github.com/arademaker/impa-sbmac-2026">arademaker/impa-sbmac-2026</a>.
Nos decks, use as setas para navegar (↓ desce aos sub-slides) e
<kbd>F</kbd> para tela cheia.
</footer>
</body>
</html>
"""


def deck_title(index: Path) -> str:
    m = re.search(r"<title>(.*?)</title>", index.read_text(encoding="utf-8"), re.S)
    return html.unescape(m.group(1)).strip() if m else index.parent.name


def main() -> None:
    decks = sorted(d for d in OUT.glob("aula*/index.html"))
    items = "\n".join(
        f'  <li><a href="{d.parent.name}/">{html.escape(deck_title(d))}</a></li>'
        for d in decks
    )
    (OUT / "index.html").write_text(PAGE.format(items=items), encoding="utf-8")
    print(f"ok: {OUT / 'index.html'} ({len(decks)} decks)")


if __name__ == "__main__":
    main()
