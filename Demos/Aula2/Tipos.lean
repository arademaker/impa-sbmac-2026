/- Aula 2, bloco 1: termos e tipos.
Sem dependências, só Lean puro. -/

namespace Aula2

/- ## Toda expressão tem um tipo

`def` dá nome a um objeto: nome, tipo, valor. Texto entre `/-` e `-/`, ou
depois de `--`, é comentário. -/

def m : Nat := 1          -- m é um número natural
def n : Nat := 0
def b1 : Bool := true     -- b1 é um booleano
def b2 : Bool := false

/- `#check` pergunta o tipo. `t : A` se lê "o termo `t` tem tipo `A`".
Comandos que começam com `#` são perguntas ao Lean. -/

#check m
#check n + 0
#check m * (n + 0)
#check b1 && b2
#check "World"

/- O nome completo de `m` é `Aula2.m`: o arquivo está dentro de
`namespace Aula2`, que evita choque de nomes entre arquivos. -/

/- `#eval` calcula. -/

#eval 5 * 4
#eval m + 2

/-- info: false -/
#guard_msgs in
#eval b1 && b2

/- Um termo não é o seu valor. `m + 2` e `3` são dois termos, escritos de
formas diferentes, com o mesmo valor: `#eval` calcula o valor, e o termo
continua sendo `m + 2`. -/

/- ## O tipo é verificado

O guard_msgs pode ser gerado como `⌘ + .`
-/

/--
error: Type mismatch
  "Not a number"
has type
  String
but is expected to have type
  Nat
-/
#guard_msgs in
def x : Nat := "Not a number"


/- ## O mesmo numeral, quatro termos

Sem anotação, um numeral é um natural. -/

#check 42
#check (42 : Nat)
#check (42 : Int)
#check (42 : Rat)
#check (42 : Float)

/- O tipo muda a conta. -/

#eval (7 : Nat) / 2             -- 3: divisão de naturais
#eval (2 : Nat) - 5             -- 0: não existe natural negativo
#eval (2 : Int) - 5             -- -3
#eval 1 / 3 + 1 / 6             -- 0 em Nat

/-- info: 0.500000 -/
#guard_msgs in
#eval (1 : Float) / 3 + 1 / 6

/- ## Funções: o tipo `→`

Tipos se constroem a partir de tipos. Dados tipos `α` e `β`, `α → β` é o
tipo das funções de `α` em `β`. Letras gregas: `\a`, `\b`, `\g`. Digite
`\to` para `→`. -/

#check Nat → Nat
#check Nat → Nat → Nat
#check Nat → (Nat → Nat)        -- o mesmo tipo da linha anterior
#check (Nat → Nat) → Nat        -- recebe uma função

/- Funções que já existem: o sucessor e a soma. Aplicar é escrever o
argumento ao lado, sem parênteses.

`Nat` é o tipo; `Nat.succ` é um nome dentro do namespace `Nat`. Por
convenção, o que diz respeito a um tipo mora no namespace de mesmo nome.

`#check` de um nome repete a assinatura, como foi declarada. Com o nome
entre parênteses, mostra o tipo escrito com setas.
-/

#check Nat.succ
#check (Nat.succ)
#check Nat.succ 2
#eval Nat.succ 2

/- A soma recebe um argumento por vez. Dar só o primeiro também é um termo:
a função "somar 3". -/

#check Nat.add
#check Nat.add 5 2
#check Nat.add 3
#eval  Nat.add 5 2

/- A aplicação associa à esquerda: `Nat.add 5 2` é `(Nat.add 5) 2`. A seta
associa à direita: `Nat → Nat → Nat` é `Nat → (Nat → Nat)`.  -/

#check (Nat.add 5) 2
#eval  Nat.add 5 2

/- ## Pares: o tipo `×`

Outro tipo construído a partir de tipos: `α × β` é o tipo dos pares.
Digite `\times` para `×`. A notação abrevia `Prod α β`. -/

#check Nat × Nat
#check Prod Nat Nat             -- o mesmo tipo, sem a notação

/- Construir: `(a, b)`. Usar: as projeções `.1` e `.2`. -/

#check (5, 9)
#check (5, 9).1
#eval  (5, 9).2

#check Nat × Nat → Nat          -- uma função que recebe um par

/- ## Tipos também são objetos

Têm tipo, e podem receber nome. -/

#check Nat
#check Nat → Bool
#check Nat × Bool

def Par : Type := Nat × Nat

/- Quem constrói tipos também tem tipo. `Prod` sozinho não é um tipo: é uma
função que recebe dois tipos e devolve um tipo. `List` recebe um: `List α`
é o tipo das listas de elementos de `α`. -/

def F : Type → Type := List
def G : Type → Type → Type := Prod

#check F Nat           -- Type
#check G Nat Bool      -- Type

#check List Nat        -- listas de naturais
#check List Par        -- listas de pares de naturais
#check [(1, 2), (3, 4)]

/- E `Type`, que tipo tem? -/

#check Type            -- Type 1
#check Type 0          -- `Type` abrevia `Type 0`
#check Type 1          -- Type 2

/- Cada `Type n` é um universo: um tipo cujos elementos são tipos. Não há
um "tipo de todos os tipos", pela mesma razão por que não há um conjunto
de todos os conjuntos. -/

#check Type → Type     -- Type 1: o tipo de `F` já não mora em `Type`

/- Uma amostra do que vem nas próximas aulas: uma proposição também é um
termo. -/

#check Prop
#check 1 > 2

end Aula2
