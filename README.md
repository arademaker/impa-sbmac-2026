# Introdução ao Lean: programas, teoremas e provas com IA

Minicurso gravado para o 
[canal do IMPA no YouTube](https://www.youtube.com/@impabr), em parceria com a 
[Comissão Especial para Matemática e Inteligência Artificial da SBMAC](https://www.sbmac.org.br/comissao-especial-para-matematica-e-inteligencia-artificial/).

Neste minicurso voltado à comunidade matemática, exploramos como usar o
[Lean 4](https://lean-lang.org) para escrever programas, enunciar
propriedades e construir demonstrações que o computador verifica.
Conheceremos a [Mathlib](https://leanprover-community.github.io) e a
[CSLib](https://www.cslib.io), bibliotecas que reúnem definições e
resultados de matemática e de ciência da computação, e veremos como
ferramentas de inteligência artificial podem sugerir definições e passos de
uma demonstração — e como o Lean verifica a prova resultante.

Este repositório contém os slides e os arquivos de demonstração usados nas
aulas. Os slides compilados estão publicados em
**[arademaker.github.io/impa-sbmac-2026](https://arademaker.github.io/impa-sbmac-2026/)**
(atualizados pelo CI a cada push).

## Experimente sem instalar nada

- No navegador: [live.lean-lang.org](https://live.lean-lang.org) — o Lean
  completo, com a Mathlib e a CSLib, numa aba.
- Jogando: o [Natural Number Game](https://adam.math.hhu.de/#/g/leanprover-community/nng4).

## Instalação

Siga a orientação oficial em [lean-lang.org/install](https://lean-lang.org/install/):
instale o VS Code com a extensão **Lean 4** e a instalação guiada cuida do
resto (o gerenciador `elan` baixa o toolchain correto). Este repositório fixa
o toolchain no arquivo `lean-toolchain`; ao abrir a pasta no VS Code, a
versão certa do Lean é usada automaticamente.

## Compilar os slides

Os slides são escritos em Lean, com [Verso](https://github.com/leanprover/verso)
(todo código mostrado neles compila de verdade). Para gerá-los:

```bash
lake exe cache get     # binários pré-compilados da Mathlib (ou: make cache)
make slides            # escreve _slides/aula1/index.html, _slides/aula2/...
make serve DECK=aula1  # serve o deck em http://localhost:8000
```

(reveal.js precisa ser servido por HTTP; abrir o `index.html` direto do sistema de arquivos não funciona.)

Todo bloco de código dos slides é elaborado pelo Lean na geração: se o deck
compila, os exemplos conferem. As versões do Lean, da Mathlib, da CSLib e do
Verso estão fixadas em `lean-toolchain`, `lakefile.toml` e
`lake-manifest.json`; não rode `lake update`.

## Usar os demos

Os arquivos das demonstrações ao vivo estão em `Demos/AulaN/`. Abra a pasta
do repositório no VS Code (com a extensão Lean 4) e abra um arquivo:

- `Demos/Aula1/ParPar.lean` — a prova de que a soma de pares é par, três
  vezes, comentada.
- `Demos/Aula1/PopCount.lean` — especificação × implementação de
  *popcount*, com `bv_decide` conferindo todas as 2³² entradas.
- `Demos/Aula2/Tipos.lean`, `Funcoes.lean`, `Variaveis.lean` — a aula 2, na
  ordem: termos e tipos; funções; tipos como argumentos. Só Lean puro,
  carregam na hora.
- `Demos/Exemplos/` — exemplos em preparação para as próximas aulas.

Cada arquivo traz as soluções, compilando. Para acompanhar a aula, troque o
lado direito de uma definição por `_` (ou a prova por `sorry`), leia a
Infoview e reescreva.

Na primeira abertura o Lean carrega a Mathlib, o que demora alguns minutos;
rode `lake exe cache get` antes. Para conferir que todos os demos compilam:

```bash
make demos
```

## Estrutura do repositório

| Caminho | O quê |
| ------- | ----- |
| `Aulas/` | A fonte dos slides (Verso), um arquivo por aula |
| `Demos/` | Os arquivos Lean das demonstrações ao vivo |
| `Main.lean` | O gerador dos decks (`lake exe impa-2026`) |
| `static/` | CSS e imagens dos slides |
| `scripts/` | `charts.py` gera os gráficos SVG (fontes dos dados no topo do arquivo) |
