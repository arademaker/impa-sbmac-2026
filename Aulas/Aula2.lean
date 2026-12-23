/- Aula 2: Tipos e termos.
Deck Verso (verso-slides); renderizado por `Main.lean` em `_slides/aula2/`.
Estimativa: 67 minutos (ver `doc/aula-02.md`).

A aula acontece nos arquivos de `Demos/Aula2/` (`Tipos`, `Funcoes`,
`Variaveis`), percorridos e editados no VS Code. Cada arquivo tem um slide
de transição e, abaixo dele, sub-slides verticais que resumem o arquivo com
os exemplos principais, para quem não abrir o VS Code. Não é espelho das
demos: exemplos podem faltar aqui. Só Lean puro: nenhum bloco
depende da Mathlib. -/
module

public import VersoSlides

open VersoSlides

-- Sem o painel de info, uma caixa de código comporta ~85 colunas.
set_option verso.code.warnLineLength 80
set_option verso.slides.panel false
set_option linter.unusedVariables false

#doc (Slides) "Aula 2: Tipos e termos" =>

# Introdução ao Lean: programas, teoremas e provas com IA

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

Aula 2: Tipos e termos

Alexandre Rademaker — FGV/EMAp

[Comissão Especial para Matemática e IA](https://www.sbmac.org.br/comissao-especial-para-matematica-e-inteligencia-artificial/) | 2026-2027

:::notes
0:00. (Slide de título vem de `Main.lean`.)
:::

# Na aula passada — e hoje

Na aula passada: um enunciado, um código, e o Lean *aceitou*.

*O que o Lean estava verificando quando aceitou aquele código?*

Que um *termo* tem o *tipo* pedido. Hoje, antes de construir demonstrações,
vamos construir objetos:

1. *Termos e tipos*: o que quer dizer `t : A`.
2. *Funções* `α → β` e *pares* `α × β`: como se constrói um elemento? como
   se usa?
3. *Sejam `α` e `β` tipos quaisquer*: tipos como argumentos.

:::notes
1:00. Recap de uma frase. Os naturais "do zero" ficam para a próxima aula.
:::

# O ambiente

- Uma *pasta* com os arquivos do curso, aberta no *VS Code* com a extensão
  *Lean 4*.
- A *Infoview*, à direita: responde ao cursor, mostra tipos, valores e o que
  falta construir.
- Tudo o que eu fizer aqui funciona igual no navegador, em
  [live.lean-lang.org](https://live.lean-lang.org) — sem instalar nada.

:::notes
2:00. Mostrar, não explicar. Instalação: no repositório.
:::

# Termos e tipos

%%%
vertical := some true
%%%

Agora no *VS Code* — `Demos/Aula2/Tipos.lean`:

1. `def`, `#check`, `#eval`: todo termo tem um tipo, e o tipo é verificado.
2. O mesmo numeral em `Nat`, `Int`, `Rat`, `Float`.
3. Funções, o tipo `→`: aplicação, um argumento por vez.
4. Pares, o tipo `×`: construir e usar.
5. Tipos também são objetos; os universos.

:::notes
4:00. Abrir `Tipos.lean`. Os sub-slides abaixo (↓) resumem o arquivo, com
os exemplos principais, para quem não abrir o VS Code: o Lean confere cada
bloco e mostra a resposta sob cada comando. A seta → PULA os sub-slides.
:::

## Toda expressão tem um tipo

```lean -stretch
def m : Nat := 1          -- m é um número natural
def n : Nat := 0

#check m * (n + 0)
#eval m + 2
```

- `def` dá nome a um objeto: *nome*, *tipo*, *valor*.
- `#check` pergunta o tipo: `t : A` se lê "o termo `t` tem tipo `A`".
- `#eval` calcula. Um termo não é o seu valor: `m + 2` e `3` são dois
  termos com o mesmo valor.

:::notes
Texto entre `/-` e `-/`, ou depois de `--`, é comentário. Comandos com `#`
são perguntas. `Aula2.m`: uma frase sobre `namespace`.
:::

## O tipo é verificado

```lean +error -stretch
example : Nat := "Not a number"
```

O Lean recusa, com a mensagem *Type mismatch*: `"Not a number"` tem tipo
`String`, mas o tipo esperado é `Nat`.

`example` confere que um termo tem o tipo indicado, sem dar nome a ele nem
guardar nada.

:::notes
Erro proposital. Em `Tipos.lean` é `def x : Nat := "Not a number"`; no deck
é um `example`, porque um `def` com erro quebraria a geração dos slides.
:::

## O tipo muda a conta

```lean -stretch
#check 42
#check (42 : Int)
#eval (7 : Nat) / 2             -- divisão de naturais
#eval (2 : Nat) - 5             -- não existe natural negativo
#eval (2 : Int) - 5
```

Sem anotação, um numeral é um natural. O mesmo numeral também é um termo de
`Int`, `Rat` ou `Float`.

## Funções: o tipo `→`

```lean -stretch
#check Nat → Nat → Nat
#check (Nat.add)
#check Nat.add 3
#eval  Nat.add 5 2
```

- Tipos se constroem a partir de tipos: `α → β` é o tipo das funções de `α`
  em `β`.
- Aplicar é escrever o argumento ao lado, sem parênteses, um por vez:
  `Nat.add 3` é a função "somar 3".
- A seta associa à *direita*; a aplicação, à *esquerda*.

:::notes
Digitar `\to`, `\a`, `\b`, `\g`. `Nat` é o tipo e também o namespace.
`#check` de um nome repete a assinatura; entre parênteses, mostra o tipo
com setas.
:::

## Pares: o tipo `×`

```lean -stretch
#check Nat × Nat
#check Prod Nat Nat             -- o mesmo tipo, sem a notação
#check (5, 9)                   -- construir: `(a, b)`
#eval  (5, 9).2                 -- usar: as projeções `.1` e `.2`
```

Outro tipo construído a partir de tipos: `α × β` é o tipo dos pares.

:::notes
Digitar `\times`.
:::

## Tipos também são objetos

```lean -stretch
#check Nat
def F : Type → Type := List
#check F Nat
#check Type
#check Type → Type
```

- Tipos têm tipo. Quem constrói tipos também: `List` recebe um tipo e
  devolve um tipo; `Prod` recebe dois.
- Cada `Type n` é um *universo*. Não há um "tipo de todos os tipos", como
  não há um conjunto de todos os conjuntos.

:::notes
Sem polimorfismo de universos: não fazer `#check List`.
:::

# Funções

%%%
vertical := some true
%%%

Agora no *VS Code* — `Demos/Aula2/Funcoes.lean`:

1. Construir uma função: `fun x ↦ …`. Dar nome: `def`.
2. Uma sequência como uma função.
3. Funções são objetos; operadores são notação.
4. `if` e `let`: um passo da bisseção.
5. Executar não é reduzir.

:::notes
25:00. Abrir `Funcoes.lean`. Sub-slides abaixo (↓): resumo do arquivo.
:::

## Construir uma função: `fun x ↦ …`

No papel: x ↦ x + 5. A função existe sem nome.

```lean -stretch
#check fun (x : Nat) ↦ x + 5
#eval (fun x : Nat ↦ x + 5) 10
#check fun (x y : Nat) ↦ x + y
#check fun (p : Nat × Nat) ↦ p.1 + p.2
```

- `fun` e `λ`, `↦` e `=>`: sinônimos. O nome da variável não importa, como
  em ∫ f(x) dx.
- A função de dois argumentos é outra coisa que a função de *um* argumento
  que é um par.

## Dar nome a uma função

```lean -stretch
def quad : Nat → Nat := fun x ↦ x * x + 1
def quad' (x : Nat) : Nat := x * x + 1     -- a mesma função
def soma (x y : Nat) : Nat := x + y

#check soma 3                   -- como `Nat.add 3`
#eval  soma (quad 3) (7 + 9)
```

`def` com função: nome, tipo, valor, e o valor é um `fun`. A forma curta põe
o argumento à esquerda dos dois-pontos.

## Uma sequência como uma função

No papel: a sequência aₙ = 1/(n + 1), de racionais.

```lean -stretch
def a (n : Nat) : Rat := 1 / (n + 1)

#check a
#eval  List.map a (List.range 5)   -- os cinco primeiros termos
```

## Funções são objetos; operadores são notação

```lean -stretch
def duasVezes (f : Nat → Nat) (x : Nat) : Nat := f (f x)

#eval duasVezes quad 1          -- quad (quad 1) = quad 2
#eval (quad ∘ soma 1) 2         -- quad (soma 1 2) = quad 3

section
local infixl:65 " ⊞ " => soma
#eval 1 ⊞ 2 ⊞ 3
end
```

Funções entram em outras funções e saem delas. Um operador é notação para
uma função: `∘` abrevia `Function.comp`, e podemos criar a nossa.

:::notes
Digitar `\comp`. Não fazer `#check Function.comp`: mostra universos.
:::

## Bisseção: a ideia, passo a passo

Achar √2 é achar o x com x² − 2 = 0. Chame g(x) = x² − 2.

1. *A raiz está entre 1 e 2.* g(1) = −1 e g(2) = 2: a função passa de
   negativa a positiva, logo em algum ponto vale 0.
2. *O intervalo é um par.* `(1, 2)` guarda as duas pontas.
3. *Um passo: olhar o meio.* g(3/2) = 1/4 é positivo, então a raiz está em
   (1, 3/2). O intervalo ficou com metade do tamanho.
4. *Outro passo.* g(5/4) é negativo, então a raiz está em (5/4, 3/2).
5. *Dez passos.* O intervalo tem largura 1/1024:
   1,41406 < √2 < 1,41504.

:::notes
Nunca se obtém √2 exatamente: são dois racionais cada vez mais próximos,
com a raiz no meio.
:::

## `if` e `let`: um passo da bisseção

```lean -stretch
def passo (f : Rat → Rat) (p : Rat × Rat) : Rat × Rat :=
  let c := (p.1 + p.2) / 2
  if f c ≤ 0 then (c, p.2) else (p.1, c)

def g (x : Rat) : Rat := x * x - 2      -- g 1 < 0 < g 2: a raiz é √2

#eval passo g (1, 2)
#eval Nat.repeat (passo g) 10 (1, 2)
```

- Olhar o meio do intervalo e ficar com a metade em que está a raiz.
- `if … then … else` é um termo, não um comando; `let` dá nome a um valor
  intermediário.

:::notes
`Nat.repeat h n x` aplica `h` a `x`, `n` vezes. O intervalo é um par.
:::

## Executar não é reduzir

```lean -stretch
#eval   quad 3
#reduce fun (x : Nat) ↦ (fun y : Nat ↦ y) x
```

- `#eval` roda um programa e precisa imprimir o resultado.
- `#reduce` reescreve o termo pelas regras da teoria: trabalha *dentro* de
  uma função, com letras. É o cálculo do matemático.
- Dois termos que se reduzem ao mesmo termo são *iguais por definição*,
  como `m + 2` e `3`.

:::notes
46:00. Às 49:00, transição e pausa. Não fazer `#reduce quad`.
:::

# Sejam `α`, `β`, `γ` tipos

%%%
vertical := some true
%%%

Agora no *VS Code* — `Demos/Aula2/Variaveis.lean`:

1. Tipos como argumentos; `variable`.
2. Dado o tipo, construir o termo: a receita.
3. O tipo do resultado pode depender do argumento.
4. Argumentos implícitos.

:::notes
0:00 depois da pausa. Abrir `Variaveis.lean`. Sub-slides abaixo (↓): resumo do arquivo.
:::

## Tipos como argumentos

```lean -stretch
def compoe (α β γ : Type) (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

#eval compoe Nat Nat Nat Nat.succ Nat.succ 1
#check (compoe)
```

- A composição vale para quaisquer tipos: eles entram como argumentos.
- Os tipos dos argumentos seguintes *dependem* dos primeiros: o de `g`
  depende de `β` e de `γ`.

:::notes
`variable (α β γ : Type)` dentro de `section`: o "sejam" do papel.
:::

## Dado o tipo, construir o termo

Antes dos dois-pontos está o que *temos*; depois, o que *queremos*.

1. O tipo pedido é `σ → τ`: escreva `fun x ↦ _`. Agora temos `x : σ` e falta
   um termo de tipo `τ`.
2. Senão, procure entre o que temos algo cujo resultado é o tipo pedido e
   aplique: `f _ … _`, um `_` para cada argumento.

Um `_` no lugar de um termo pede que o Lean o preencha; quando ele não
consegue, o erro diz o tipo que falta e o que temos à mão.

:::notes
Trocar o lado direito por `_` e ler a Infoview. `example`: confere o tipo
de um termo, sem dar nome nem guardar.
:::

## Construir: três exemplos

```lean -show
section
variable (α β γ : Type)
```

```lean -stretch
example : α → α :=                           -- a identidade
  fun x ↦ x

example : α × β → β × α :=                   -- trocar as componentes
  fun p ↦ (p.2, p.1)

example : (α × β → γ) → (α → β → γ) :=       -- currying
  fun f x y ↦ f (x, y)
```

```lean -show
end
```

- Em `α → α`, sem saber nada sobre `α`, só resta devolver o argumento: *o
  tipo restringe o termo.*
- Nem todo tipo tem um elemento: não há como construir `α → β`.

:::notes
`sorry`: promessa, não construção. `Function.curry` e `Function.uncurry`
já existem.
:::

## Um tipo que depende de um número

```lean -stretch
#check fun (n : Nat) ↦ Vector Nat n

def zeros (n : Nat) : Vector Nat n := Vector.replicate n 0

#check zeros
#eval  zeros 3
```

`Vector α n` é o tipo das listas com exatamente `n` entradas: no papel, αⁿ.
O tipo do resultado de `zeros` depende do argumento; `α → β` é o caso em que
não depende.

:::notes
14:00. `Fin n` e `ultimo` ficam só no arquivo.
:::

## Argumentos implícitos

```lean -stretch
#eval compoe _ _ _ Nat.succ Nat.succ 1

def ident {α : Type} (x : α) : α := x

#check ident "World"
#check @ident
```

- `_`: o Lean preenche o que consegue deduzir dos outros argumentos.
- Com chaves, o argumento fica implícito de vez; `@` mostra (e permite dar)
  os argumentos implícitos.

# Construir e usar

:::table +colHeaders +rowSeps
*
  * Tipo
  * Construir
  * Usar
*
  * `α → β`
  * `fun x ↦ …`
  * `f a`
*
  * `α × β`
  * `(a, b)`
  * `p.1`, `p.2`
:::

Tipos também são *argumentos*: `(α : Type) → α → α`. E o tipo do resultado
pode *depender* do argumento: `(n : Nat) → Vector Nat n`.

:::notes
22:00. Síntese.
:::

# Quatro formas de dependência

:::table +colHeaders +rowSeps
*
  * O que depende de quê
  * Exemplo da aula
*
  * termo depende de termo
  * `fun x ↦ x + 5`
*
  * tipo depende de tipo
  * `List`, `F : Type → Type`
*
  * termo depende de tipo
  * `compoe`, `ident`
*
  * tipo depende de termo
  * `fun n ↦ Vector Nat n : Nat → Type`
:::

O último caso é o que dá nome à teoria: *tipos dependentes*.

:::notes
23:00.
:::

# O que levamos da aula

1. *Todo termo tem um tipo* — e o Lean verifica.
2. Cada modo de formar tipos traz um modo de *construir* e um modo de *usar*
   seus elementos.
3. *Executar* (`#eval`) não é *reduzir* (`#reduce`): o Lean calcula com
   termos, mesmo com variáveis.
4. *Tipos são objetos*: têm tipo, entram como argumentos, explícitos ou
   implícitos, e podem depender de termos.

:::notes
24:00.
:::

# Até a próxima aula

%%%
backgroundGradient := "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)"
%%%

```lean -stretch
def guarda (α β : Type) : α → β → α :=
  fun x _ ↦ x

theorem guardaProva (P Q : Prop) : P → Q → P :=
  fun p _ ↦ p
```

*Por que o mesmo termo serve de função e de demonstração?*

*Alexandre Rademaker* — FGV/EMAp

:::notes
25:00. Mostrar lado a lado, sem explicar. Lembrar o playground e o
repositório.
:::
