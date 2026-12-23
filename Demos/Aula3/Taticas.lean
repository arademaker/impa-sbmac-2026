/- Os mesmos termos da aula 2, por táticas. (Saiu da aula 2; a encaixar.)
Sem dependências, só Lean puro.

Até aqui escrevemos o termo inteiro. `by` abre outro modo: damos instruções
e o Lean monta o termo. A Infoview mostra o contexto em cima e o objetivo
embaixo. -/

namespace Aula3

-- Nos exemplos abaixo há hipóteses não usadas, de propósito.
set_option linter.unusedVariables false

/- ## `exact`

`exact t` fecha o objetivo com o termo `t`, que precisa ter o tipo pedido. -/

example (A B : Type) (a : A) (b : B) : B := by
  exact b

/- ## Um par, por táticas

A versão em modo termo, da aula 2. -/

def troca (A B : Type) : A × B → B × A :=
  fun p ↦ (p.2, p.1)

/- A mesma função, por táticas. Pare o cursor depois de cada linha. -/

def trocaT (A B : Type) : A × B → B × A := by
  intro p          -- faz o `fun p ↦ …`; agora p : A × B ⊢ B × A
  constructor      -- faz o par; dois objetivos: ⊢ B e ⊢ A
  · exact p.2
  · exact p.1

/- O resultado é um termo, o mesmo que escrevemos à mão. -/

#print trocaT

/- O Lean confirma que são o mesmo objeto. O que `rfl` verifica é assunto
da próxima aula. -/

example : troca = trocaT := rfl

/- ## Usar uma função: `apply`

De trás para a frente: quero `C`; `g` leva de `B` a `C`; então basta um
`B`. -/

example (A B C : Type) (g : B → C) (f : A → B) : A → C := by
  intro x
  apply g
  apply f
  exact x

/- Táticas não são exclusivas de demonstrações: são um modo de construir
termos.

| Tipo    | Construir (termo) | (tática)      | Usar (termo) | (tática)  |
|---------|-------------------|---------------|--------------|-----------|
| `A → B` | `fun x ↦ …`       | `intro x`     | `f a`        | `apply f` |
| `A × B` | `(a, b)`          | `constructor` | `p.1`, `p.2` | idem      |
-/

/- ## Para a próxima aula

Troque `Type` por `Prop`, o tipo das proposições, e `def` por `theorem`.
O termo é o mesmo. -/

def guarda (A B : Type) : A → B → A :=
  fun a _ ↦ a

theorem guardaProva (P Q : Prop) : P → Q → P :=
  fun p _ ↦ p

/- Por que o mesmo termo serve de função e de demonstração? -/

end Aula3
