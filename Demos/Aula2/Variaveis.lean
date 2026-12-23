/- Aula 2, bloco 3: sejam `α` e `β` tipos quaisquer.
Sem dependências, só Lean puro. -/

namespace Aula2

/- ## Tipos como argumentos

A composição vale para quaisquer tipos: eles entram como argumentos. -/

def compoe (α β γ : Type) (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

#eval compoe Nat Nat Nat Nat.succ Nat.succ 1

/- ## `variable`: "sejam α, β, γ tipos"

Como no papel: declarar uma vez e usar nos enunciados seguintes. A `section`
delimita até onde a declaração vale. -/

section

variable (α β γ : Type)

def compoe' (g : β → γ) (f : α → β) (x : α) : γ :=
  g (f x)

/- `#print` mostra a definição: os tipos viraram argumentos, como em
`compoe`. -/

#print compoe'


/- ## Dado o tipo, construir o termo

`example` confere que um termo tem o tipo indicado, sem dar nome a ele nem
guardar nada.

Antes dos dois-pontos está o que TEMOS; depois, o que QUEREMOS. Um `_` no
lugar de um termo pede que o Lean o preencha. Quando ele não consegue, o
erro diz o tipo que falta e o que temos à mão: troque o lado direito por `_`
e leia a Infoview.

A receita tem dois passos:

1. o tipo pedido é `σ → τ`: escreva `fun x ↦ _`. Agora temos `x : σ` e
   falta um termo de tipo `τ`;
2. senão, procure entre o que temos algo cujo resultado é o tipo pedido e
   aplique: `f _ … _`, um `_` para cada argumento. -/

/-- A identidade. Em `Nat → Nat` há muitas funções; em `α → α`, sem saber
nada sobre `α`, só resta devolver o argumento. -/
example : α → α :=
  fun x ↦ x

/-- Usar uma função. -/
example (x : α) (f : α → β) : β :=
  f x

/-- A função constante. Um `_` no lugar de um NOME marca um argumento que
não é usado. -/
example (x : α) : β → α :=
  fun _ ↦ x

/-- Um par: uma componente de cada tipo. -/
example (x : α) (y : β) : α × β :=
  (x, y)

/-- Trocar as componentes de um par. -/
example : α × β → β × α :=
  fun p ↦ (p.2, p.1)

/-- De uma função de um par para uma função de dois argumentos. -/
example : (α × β → γ) → (α → β → γ) :=
  fun f x y ↦ f (x, y)

/- Essa conversão se chama *currying* (de Haskell Curry), e a sua inversa
também existe na biblioteca. -/

#eval Function.curry (fun p : Nat × Nat ↦ p.1 + p.2) 5 2
#eval Function.uncurry Nat.add (5, 2)

/-- A receita, passo a passo. O passo 1, três vezes: `fun f g a ↦ _`, e
falta um `γ`. Só `f` devolve `γ`: `f _ _`. O primeiro argumento é `a`. O
segundo é um `β`, e só `g` devolve `β`: `g _`. Falta um `β → α`: passo 1 de
novo, `fun _ ↦ a`. -/
example : (α → β → γ) → ((β → α) → β) → α → γ :=
  fun f g a ↦ f a (g (fun _ ↦ a))

/- Nem todo tipo tem um elemento: sem saber nada sobre `α` e `β`, não há
como construir uma função de `α` em `β`. `sorry` faz o Lean aceitar, com um
aviso: é uma promessa, não uma construção. -/

/-- warning: declaration uses `sorry` -/
#guard_msgs in
example : α → β := sorry

end

/- ## O tipo do resultado pode depender do argumento

Qual é o tipo de `compoe`? Os três primeiros argumentos são tipos, e os
tipos dos argumentos seguintes dependem deles: o de `g` depende de `β` e de
`γ`. -/

#check (compoe)

/- Um tipo também pode depender de um NÚMERO. `Vector α n` é o tipo das
listas de elementos de `α` com exatamente `n` entradas: no papel, αⁿ. Um
vetor se escreve `#v[…]`. -/

#check Vector Nat 3
#check (#v[1, 2, 3] : Vector Nat 3)

/- A família inteira é uma função: a cada número, um tipo. -/

#check fun (n : Nat) ↦ Vector Nat n      -- Nat → Type

/- O vetor nulo de ℕⁿ: o tipo do resultado depende do argumento `n`. -/

def zeros (n : Nat) : Vector Nat n := Vector.replicate n 0

#check zeros
#check zeros 3
#eval  zeros 3

/- Outro exemplo. `Fin n` é o tipo dos naturais menores que `n`: mais uma
família de tipos indexada por `n`. Esta função escolhe um elemento de cada
`Fin (n + 1)`; no papel, um elemento do produto ∏ₙ Fin (n + 1). -/

def ultimo (n : Nat) : Fin (n + 1) := Fin.last n

#check ultimo
#check ultimo 3
#eval  ultimo 3

/- `α → β` é o caso particular em que o tipo do resultado não depende do
argumento. -/

/- ## Argumentos implícitos

Escrever os tipos toda vez é redundante. É o mesmo `_` de antes, no lugar
de um termo; aqui o Lean consegue preencher sozinho, a partir dos outros
argumentos. -/

#check compoe _ _ _ Nat.succ Nat.succ 1
#eval compoe _ _ _ Nat.succ Nat.succ 1

/- Com chaves, o argumento fica implícito de vez. -/

def ident {α : Type} (x : α) : α := x

#check ident 1
#check ident "World"

/- `@` mostra (e permite dar) os argumentos implícitos. -/

#check @ident
#check @ident Nat 1

/- ## O que vimos: quatro formas de dependência

  * termo que depende de termo:  `fun x ↦ x + 5`
  * tipo que depende de tipo:    `List`, `F : Type → Type`
  * termo que depende de tipo:   `compoe`, `ident`
  * tipo que depende de termo:   `fun n ↦ Vector Nat n : Nat → Type`

O último caso é o que dá nome à teoria: tipos dependentes. -/

/- ## Para a próxima aula

A composição é associativa, e o Lean confere isso reduzindo os dois lados
ao mesmo termo. -/

example (α β γ δ : Type) (f : α → β) (g : β → γ) (h : γ → δ) :
    (h ∘ g) ∘ f = h ∘ (g ∘ f) :=
  rfl

/- Troque `Type` por `Prop`, o tipo das proposições, e `def` por `theorem`.
O termo é o mesmo. -/

def guarda (α β : Type) : α → β → α :=
  fun x _ ↦ x

theorem guardaProva (P Q : Prop) : P → Q → P :=
  fun p _ ↦ p

/- Por que o mesmo termo serve de função e de demonstração? -/

end Aula2
