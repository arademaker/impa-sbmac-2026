/- Aula 1: Por que o Lean está nas notícias?
Deck Verso (verso-slides); renderizado por `Main.lean` em `_slides/aula1/`.
Roteiro com relógio: `ROTEIRO-aula1.md`. Alvo: 50 minutos.

O slide de notícias, a linha do tempo do Lean e o slide "Em quem confiar"
são adaptados do deck arademaker/dama-2026 (V SEEMAp, out 2026). -/
module

public import VersoSlides
-- `public`: os blocos ```lean elaborados não enxergam imports privados.
public import Mathlib.Algebra.Group.Even
public import Mathlib.Data.Nat.Notation
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Use
public import Mathlib.NumberTheory.LSeries.RiemannZeta

open VersoSlides

-- Sem o painel de info, uma caixa de código comporta ~85 colunas.
set_option verso.code.warnLineLength 80
set_option verso.slides.panel false
set_option linter.unusedVariables false

#doc (Slides) "Aula 1: Por que o Lean está nas notícias?" =>

# Introdução ao Lean: programas, teoremas e provas com IA

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

Aula 1: Por que o Lean está nas notícias?

Alexandre Rademaker — FGV/EMAp

[Comissão Especial para Matemática e IA](https://www.sbmac.org.br/comissao-especial-para-matematica-e-inteligencia-artificial/) | 2026-2027

:::notes
0:00. O curso em uma frase. (Slide de título vem de `Main.lean`.)
:::

# Sobre mim

- *Lógico e cientista da computação*: este curso é a visão de um lógico. Os exemplos de matemática serão *simples de propósito* — o assunto é o caminho (enunciar, provar, conferir), e o conteúdo fica acessível em qualquer nível.
- *Professor da EMAp/FGV* desde 2010: introdução a programação, lógica, matemática discreta, algoritmos e estruturas de dados, teoria dos tipos, etc.
- *Doutorado* em teoria da prova ([PUC-Rio](https://www.inf.puc-rio.br)); passagens pelo [SRI](https://www.csl.sri.com) ([PVS](https://sri-fm.github.io/pvs/)) e pela
  [Microsoft Research](https://www.microsoft.com/en-us/research/) (equipe do [Z3](https://github.com/Z3Prover/z3/wiki)).
- Na comunidade *Lean* desde 2015; diretor da [CSLib Initiative](https://www.cslib.io/initiative/).

:::notes
1:00. Uma frase por item. Exemplos simples de propósito: escolha de
acessibilidade.
:::

# Durante séculos…

…matemáticos escreveram demonstrações *para convencer outros matemáticos*.

Desde o fim dos anos 1960, também escrevemos demonstrações que um
*computador pode verificar*: Automath, LCF, Mizar, HOL, Isabelle, Coq (hoje
Rocq), Lean…

Há décadas, *provadores automáticos* (Vampire, E, Z3, cvc5…) também
*produzem* demonstrações — em geral, quase ilegíveis.

O novo: a IA escrevendo demonstrações *estruturadas*, num assistente de
prova, *em colaboração com humanos*.

*O que tornou isso possível?*

:::notes
3:00. Ler com calma. Verificar e produzir provas por computador NÃO é novo.
O novo: prova estruturada, legível, escrita com humanos.
:::

# Lean nas notícias

:::table +colHeaders +rowSeps
*
  * Quando
  * Resultado
  * Quem
  * Linhas de Lean
*
  * 2024–25
  * Medalhas na IMO e no Putnam — o [desafio de 2019](https://imo-grand-challenge.github.io) parecia ficção científica
  * AlphaProof, Aristotle, Seed Prover, AxiomProver
  * —
*
  * ago 2026
  * [Dez problemas em aberto](https://openai.com/index/ten-advances-in-mathematics/)
  * OpenAI
  * 550 mil
*
  * set 2026
  * [Último Teorema de Fermat](https://www.anthropic.com/research/formalizing-fermats-last-theorem)
  * Anthropic
  * 13 milhões
*
  * set 2026
  * [Explosão em tempo finito para três equações de fluidos](https://mastodon.social/@tristanbuckmaster/117233413705701198)
  * Buckmaster e Alpöge
  * 1,81 milhão
*
  * set 2026
  * [Equações de Navier–Stokes forçadas](https://openai.com/index/navier-stokes-solution)
  * OpenAI
  * 641 mil
*
  * out 2026
  * [Classificação dos grupos simples finitos](https://axiommath.ai/research/the-enormous-theorem-formalized/)
  * Axiom
  * 43,1 milhões
*
  * nov 2026
  * *Hipótese de Riemann*
  * Alpöge, com o Claude
  * 17,4 milhões
:::

:::attr («class» := "credits")
Toda semana há mais: [leanweekly.news](https://leanweekly.news) · [@leanprover](https://x.com/leanprover) — Fontes: resultados de 2026 e linhas de Lean, [Leo de Moura](https://leodemoura.github.io/static/vericodegen-2026/), NeurIPS 2026 · Riemann: [declaração conjunta](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) da [Lean FRO](https://lean-lang.org/fro/) e da [Mathlib Initiative](https://mathlib-initiative.org) · OpenAI de agosto: contagem no [repo](https://github.com/openai/ten-proofs)
:::

:::notes
5:00. De cima para baixo: competições (2024–25), pesquisa (2026).
Recado: quem quer que acreditem publica a prova em Lean.
:::

# A Hipótese de Riemann em Lean

Levent Alpöge, 20 nov 2026, [trabalhando com o Claude](https://alpo.ge/remark.pdf).
O enunciado já estava na *Mathlib*, a biblioteca de matemática da comunidade:

```lean -stretch
/- !hide -/
namespace Mostra
/- !end hide -/
def RiemannHypothesis : Prop :=
  ∀ (s : ℂ) (_ : riemannZeta s = 0)
    (_ : ¬∃ n : ℕ, s = -2 * (n + 1)) (_ : s ≠ 1),
    s.re = 1 / 2
/- !hide -/
end Mostra
/- !end hide -/
```

- A prova é um termo desse tipo: *17,4 milhões de linhas* em 175 mil arquivos.
- Em *um dia*, a [Lean FRO](https://lean-lang.org/fro/) e a
  [Mathlib Initiative](https://mathlib-initiative.org)
  [certificaram](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/)
  o enunciado e a prova.
- Cinco dias depois, uma equipe da Anthropic publicou uma versão de *113 mil linhas*.
- [E agora?](https://kim-em.github.io/blog/2026-11-21-the-riemann-hypothesis-what-next-for-lean/)
  Entender a prova, e levar sua matemática para as *bibliotecas* (adiante).

:::notes
7:00. Ler o enunciado. A prova é um termo desse tipo.
Uma frase: Mathlib = biblioteca de matemática; Tau Ceti = escrita por
agentes. A máquina garante a prova; entender continua trabalho humano.
:::

# Artigos com Lean no arXiv

{image "../static/images/chart-papers-with-lean.svg" (width := "92%")}[Artigos com Lean no arXiv por mês, 2025 e 2026]

De janeiro a novembro: *214* artigos em 2025, *2.099* em 2026.

:::attr («class» := "credits")
Fonte: [Papers with Lean](https://paperswithlean.com/stat/), de Soonho Kong ·
por mês de submissão ao arXiv · consultado em 16/12/2026
:::

:::notes
9:00. Não é só manchete: é volume. Dez vezes mais artigos em um ano.
:::

# Lean no GitHub

{image "../static/images/chart-github-lean.svg" (width := "92%")}[Desenvolvedores em repositórios públicos de Lean por trimestre]

Em novembro de 2026, Lean foi a *6ª linguagem* em pull requests no GitHub
(era a 28ª em outubro).

:::attr («class» := "credits")
Fontes: [GitHub Innovation Graph](https://github.com/github/innovationgraph)
(desenvolvedores por trimestre, sem o agregado da UE) ·
[GitHub Language Trends](https://guenhter.github.io/githubstats/) (ranking de
pull requests) · via [Leo de Moura](https://leodemoura.github.io/static/vericodegen-2026/), NeurIPS 2026
:::

:::notes
10:00. 6.637 pessoas no 2º trimestre de 2026; 967 um ano antes.
:::

# O que é o Lean?

{image "../static/images/lean-logo.png" (width := "16%")}[Logo do Lean]

[lean-lang.org](https://lean-lang.org): _a proof assistant and programming
language that is transforming how we approach mathematics, software
verification, and AI._

- Uma *linguagem de programação funcional* e um *assistente de provas*, no
  mesmo sistema.
- Provas *conferidas pela máquina*, por um *kernel* pequeno e confiável.
- Criado por [*Leonardo de Moura*](https://leodemoura.github.io) em 2013; hoje mantido pela [*Lean FRO*](https://lean-lang.org/fro/).
- Gratuito e de código aberto; *325.000+* instalações da extensão de VS Code.

:::notes
11:00. Definição mínima. O "como" vem com o exemplo.
:::

# Uma prova, três vezes

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

Teorema. *A soma de dois números naturais pares é par.*

:::notes
12:00. Teorema trivial de propósito: o caminho importa.
:::

# Versão 1: no papel

Teorema. A soma de dois números naturais pares é par.

Demonstração. Sejam `a` e `b` pares. Existem naturais `k` e `l` tais que
`a = 2k` e `b = 2l`. Portanto,

`a + b = 2k + 2l = 2(k + l)`.

Logo, `a + b` é par. ∎

:::notes
12:30. Pode ir ao quadro. Daqui, VS Code: `Demos/Aula1/ParPar.lean`.
:::

# Versões 2 e 3: ao vivo

%%%
vertical := some true
%%%

Agora no *VS Code* — `Demos/Aula1/ParPar.lean`:

1. O *enunciado* em Lean, lido em voz alta.
2. O que é `Even` por dentro (`#print Even`).
3. A prova *passo a passo*, com táticas, vendo o estado mudar.
4. A prova em *uma linha*, usando a biblioteca.

:::notes
13:00. Vocabulário, uma frase cada. Infoview a cada tática.
Depois: apagar as táticas, `exact?` DENTRO de `even_sum`.
Plano B: sub-slides abaixo (↓). A seta → PULA os sub-slides.
:::

## Versão 2: passo a passo

```lean +panel -stretch
theorem even_sum (a b : ℕ) (ha : Even a) (hb : Even b) :
    Even (a + b) := by
  have ⟨k, hk⟩ := ha     -- a = k + k
  have ⟨l, hl⟩ := hb     -- b = l + l
  use k + l              -- o testemunho
  rw [hk, hl]            -- reescrever
  ring                   -- as contas
```

Cada linha é um passo da prova do papel. *Clique numa tática*: o painel
mostra o estado da prova (o que falta provar), como a Infoview.

:::notes
22:00. Registro do que foi escrito ao vivo. `Even n` é `r + r`, não `2r`:
conferir o enunciado é trabalho humano.
:::

## Versão 3: com a biblioteca

```lean -stretch
theorem even_sum' (a b : ℕ) (ha : Even a) (hb : Even b) :
    Even (a + b) :=
  ha.add hb
```

- `Even.add` já está na *Mathlib*, a biblioteca de matemática do Lean.
- A tática `exact?` *procura* o lema pela gente.

O enunciado é o que importa: quem lê a linha do `theorem` sabe exatamente o
que foi provado, sem precisar ler a prova.

:::notes
24:00. De onde veio `ha.add`? Da Mathlib.
:::

## Perguntas que esta prova deixa

1. Como o computador *representa* os números naturais?
2. O que é `Even` *por dentro* — e quem garante que diz "par"?
3. Como o Lean *sabe* que a prova está correta?
4. O que faz uma tática como `ring`?
5. De onde vem `ha.add`? O que tem na *biblioteca*?
6. Uma *IA* escreveria essas provas?
7. Qual a diferença entre uma prova *correta* e uma prova *convincente*?

*Essas perguntas são o programa do curso.*

:::notes
25:00. Sub-slide: descer com ↓. Estas perguntas são o programa do curso.
Não ler item a item.
:::

# As bibliotecas

O `ha.add` veio da *Mathlib*. Hoje, as grandes bibliotecas são quatro:

:::table +colHeaders +rowSeps
*
  * Quem escreve
  * Matemática
  * Ciência da computação
*
  * *Pessoas*
  * [Mathlib](https://leanprover-community.github.io): 2,55 milhões de linhas; +20% em 2026
  * [CSLib](https://www.cslib.io): 63 mil linhas; mais que quadruplicou em 2026
*
  * *Agentes de IA*
  * [Tau Ceti](https://taucetiproject.org): 17,2 milhões de linhas desde jun/2026
  * [CSLib Frontier](https://www.cslib.io/cslib-frontier/): 7,7 milhões de linhas [desde out/2026](https://www.renaissancephilanthropy.org/insights/701v1h9w2r9f2vbknulhhcsbjfwugh)
:::

Nas duas de baixo, *humanos* definem o escopo e os critérios; *agentes*
escrevem e revisam; o *kernel* confere cada prova.

Como usá-las é assunto das próximas aulas.

:::attr («class» := "credits")
Fontes: Mathlib, [estatísticas oficiais](https://mathlib.org/mathlib_stats.html), em 16/12 ·
Tau Ceti, [taucetiproject.org](https://taucetiproject.org), em 15/12 ·
CSLib e CSLib Frontier: contagem nossa nos repositórios ([cslib](https://github.com/leanprover/cslib), [cslib-frontier](https://github.com/cslib-community/cslib-frontier)) em 16/12/2026 · [anúncio do Frontier](https://www.renaissancephilanthropy.org/insights/701v1h9w2r9f2vbknulhhcsbjfwugh) (21/11)
:::

:::notes
26:00. Uma frase por célula. Nas de IA: humanos definem escopo e critérios;
o kernel confere cada prova.
:::

# De onde veio o Lean?

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

:::notes
27:00. Narrativa, não lista. Pode ser no quadro.
:::

# Quase 150 anos de fundamentos

:::table +colHeaders +rowSeps
*
  * Quando
  * Quem
  * O quê
*
  * 1879
  * {image "../static/images/people/person-frege.jpg"}[Frege] Gottlob Frege
  * O raciocínio matemático numa linguagem formal, com regras explícitas
*
  * 1900–1920
  * {image "../static/images/people/person-hilbert.jpg"}[Hilbert] David Hilbert
  * O programa de formalizar a matemática e estudar os sistemas formais
*
  * 1931
  * {image "../static/images/people/person-godel.jpg"}[Gödel] Kurt Gödel
  * Os limites dos sistemas formais
*
  * anos 1930
  * Alonzo Church
  * O cálculo lambda: funções, computação e lógica se encontram
*
  * 1967–1973
  * {image "../static/images/people/person-debruijn.jpg"}[de Bruijn] {image "../static/images/people/person-trybulec.jpg"}[Trybulec] de Bruijn, Milner, Trybulec
  * Os primeiros assistentes de prova: Automath, LCF, Mizar
*
  * anos 1970
  * {image "../static/images/people/person-martinlof.jpg"}[Martin-Löf] Per Martin-Löf
  * Teoria de tipos: demonstrações são objetos matemáticos
*
  * 1988
  * {image "../static/images/people/person-coquand.jpg"}[Coquand] {image "../static/images/people/person-huet.jpg"}[Huet] Coquand e Huet
  * O Calculus of Constructions, base do Coq (hoje Rocq) e, depois, do Lean
*
  * 2005–2014
  * {image "../static/images/people/person-hales.jpg"}[Hales] Gonthier, Hales e outros
  * Grandes provas verificadas: Quatro Cores, Feit–Thompson, Kepler
*
  * 2013
  * {image "../static/images/people/person-demoura.jpg"}[de Moura] [Leonardo de Moura](https://leodemoura.github.io)
  * O Lean
:::

:::attr («class» := "credits")
Fotos: Wikimedia Commons. Domínio público, exceto Trybulec (K. Kuperberg, GFDL),
Coquand (A. Bauer, CC BY-SA 2.5), Huet (D. MacQueen, CC0), Hales (Slawekb,
CC BY-SA 3.0) e de Moura (D. Monniaux, CC BY-SA 4.0).
:::

:::notes
28:00. Seleção pedagógica: ficam de fora ACL2, HOL, Isabelle, PVS. Dizer.
O Lean é herdeiro, não o início.
:::

# A IA não inventou nada disso

Quando os modelos de linguagem chegaram, o Lean *já estava pronto*:

- uma linguagem formal para *enunciar* matemática,
- um *kernel* que confere demonstrações,
- e uma *biblioteca* com o conhecimento acumulado.

*A IA encontrou no Lean uma infraestrutura que é resultado de quase 150
anos de investigação sobre os fundamentos da matemática.*

:::notes
33:00. A mensagem do bloco. Dizer com pausa.
:::

# O Lean em datas

::::hstack
{image "../static/images/chart-lean-timeline.svg" (width := "100%")}[Linha do tempo do Lean, de 2013 a 2026, com a curva de crescimento da Mathlib]

[{image "../static/images/book-proof-in-the-code.png" (width := "100%")}[Capa de The Proof in the Code]](https://www.quantabooks.org/books/the-proof-in-the-code/)
::::

:::attr («class» := "credits")
Links: [Liquid Tensor Experiment](https://www.quantamagazine.org/lean-computer-program-confirms-peter-scholze-proof-20210728/) · [Lean FRO](https://lean-lang.org/fro/) · [50+ cursos](https://leanprover-community.github.io/teaching/courses.html) · [_The Proof in the Code_](https://www.quantabooks.org/books/the-proof-in-the-code/), de Kevin Hartnett · curvas: [Mathlib](https://mathlib.org/mathlib_stats.html) e [CSLib](https://github.com/leanprover/cslib) · [formato](https://leodemoura.github.io/static/floc26/)
:::

:::notes
34:00. Ler os marcos. Curva azul: Mathlib, 2,55 milhões de linhas.
Curva âmbar: CSLib, AMPLIADA 10×. Dizer.
:::

# Em quem confiar?

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

:::notes
36:00.
:::

# Produzir não é verificar

O caminho de uma prova dentro do Lean:

1. *O que você escreve*: definições, enunciados, táticas — ou o que uma
   *IA* escreve.
2. *Elaboração*: inferência de tipos, resolução de implícitos, execução
   de táticas.
3. O resultado é um *termo de prova*: um objeto na teoria de tipos.
4. O *kernel* confere o termo. *Aceito* ou *rejeitado*.

Quem *procura* a prova pode ser uma pessoa, uma tática, um provador
automático, um modelo de linguagem — grande, complicado, cheio de bugs.

Quem *confere* é o kernel: pequeno, estável, reimplementado de forma
independente. *Ele não confia no processo; confere o objeto.*

:::notes
37:00. Slide-chave. Tática com bug não produz prova errada: o kernel
rejeita o termo.
:::

# E quem confere o verificador?

No slide "O que é o Lean?", dissemos: um kernel *pequeno e confiável*.
Dá para ir além da confiança:

- As provas são *exportáveis*: qualquer um pode escrever um verificador
  *independente* e conferi-las de novo.
- Em 2026 chegaram verificadores *provados corretos*:
  [con-leche](https://github.com/leanprover/con-leche), escrito em Lean, com
  o teorema de que tudo o que ele aceita *tem um modelo em teoria de
  conjuntos*; [con-ron](https://github.com/leanprover/con-ron), em Rust,
  ligado a ele por uma prova de simulação.
- A prova da *Hipótese de Riemann* passou pelo kernel oficial *e* por
  verificadores com prova formal de que *não aceitam prova falsa*.

:::notes
39:00. "E se o bug estiver no kernel?" Kernel pequeno; verificadores
independentes; verificadores verificados.
:::

# Um teorema que dá liberdade

Também vale para *software*. [lean-zip](https://github.com/kim-em/lean-zip)
(Kim Morrison, Lean FRO): o Claude e o Codex reimplementaram a biblioteca de
compressão *zlib* em Lean, com um teorema de ida e volta —
"descomprimir o comprimido devolve os dados":

```lean -stretch
/- !hide -/
namespace Zip
axiom ZlibEncode.compress : ByteArray → UInt8 → ByteArray
axiom ZlibDecode.decompressSingle : ByteArray → Nat → Except String ByteArray
axiom LeanZip.zlib_decompressSingle_compress :
    ∀ (data : ByteArray) (level : UInt8) (maxOutputSize : Nat),
      data.size ≤ maxOutputSize →
      ZlibDecode.decompressSingle (ZlibEncode.compress data level)
        maxOutputSize = .ok data
/- !end hide -/
theorem roundTrip (data : ByteArray) (level : UInt8)
    (maxOutputSize : Nat) (hsize : data.size ≤ maxOutputSize) :
    ZlibDecode.decompressSingle
      (ZlibEncode.compress data level) maxOutputSize = .ok data :=
  LeanZip.zlib_decompressSingle_compress data level maxOutputSize hsize
/- !hide -/
end Zip
/- !end hide -/
```

- *1.100+ teoremas*, 32 mil linhas de prova; o CI confere tudo a cada mudança.
- Com o teorema de pé, a IA pôde *otimizar à vontade* — e, em semanas,
  [alcançou](https://kim-em.github.io/blog/2026-7-24-why-lean-is-faster-than-rust/)
  bibliotecas maduras em velocidade.

*A verificação não limita a otimização; ela dá liberdade.*

:::notes
40:30. Ler só a conclusão: descomprimir o comprimido devolve os dados.
Extra: `Demos/Aula1/PopCount.lean`. Se atrasar: pular.
:::

# Por que isso importa agora

> If your proof type-checks, it's correct.

  — [Leonardo de Moura](https://leodemoura.github.io), [_Why Lean?_](https://leodemoura.github.io/blog/2026-4-2-why-lean/) (2026)

Uma prova gerada por IA pode ter *milhões de linhas*. Quem confere?

- Revisão humana *não escala*.
- Teste *não serve*: um teorema fala de todos os casos.
- O kernel confere, e *não se cansa*.

:::notes
42:00. O gargalo passa a ser enunciar o problema certo.
:::

# O curso

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

:::notes
44:00. As perguntas do sub-slide são o programa. Não dizer quantas aulas
são. Detalhes no repositório.
:::

# Experimente hoje, sem instalar nada

- *No navegador*: [live.lean-lang.org](https://live.lean-lang.org) — o Lean
  completo, com a Mathlib e a CSLib, numa aba.
- *Jogando*: o [Natural Number Game](https://adam.math.hhu.de/#/g/leanprover-community/nng4) —
  os naturais e a indução, como um jogo.
- *O ambiente destas aulas*: VS Code + a extensão *Lean 4* (a instalação
  guiada cuida do resto). Passo a passo: [lean-lang.org/install](https://lean-lang.org/install/).
- *Documentação*: [lean-lang.org/learn](https://lean-lang.org/learn/).

:::notes
47:00. Dá para experimentar hoje, sem instalar nada.
:::

# Até a próxima aula

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

Na próxima aula, abrimos o capô: *tipos, termos e funções*.

*Alexandre Rademaker* — FGV/EMAp

:::notes
49:00. Despedida curta.
:::
