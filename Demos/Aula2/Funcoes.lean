/- Aula 2, bloco 2: funções.
Sem dependências, só Lean puro. -/

namespace Aula2

/- ## Construir uma função: `fun x ↦ …`

No papel: x ↦ x + 5. A função existe sem nome. -/

#check fun (x : Nat) ↦ x + 5

/- `fun` tem o unicode correspondente `λ`; `↦` para `=>`. O Lean responde
com `=>`. O tipo de `x` pode ser deduzido. -/

#check λ (x : Nat) => x + 5
#check fun x ↦ x + 5

/- Usar: aplicar a um argumento. -/

#eval (fun x : Nat ↦ x + 5) 10

/- O nome da variável não importa: como em ∫ f(x) dx, `x` só existe dentro
da expressão. -/

#check fun (y : Nat) ↦ y + 5    -- a mesma função

/- Dois argumentos: três formas da mesma função. -/

#check fun x : Nat ↦ fun y : Nat ↦ x + y
#check fun (x : Nat) (y : Nat) ↦ x + y
#check fun (x y : Nat) ↦ x + y

/- Outra coisa é a função de UM argumento, que é um par. As duas formas se
convertem uma na outra, como veremos. -/

#check fun (p : Nat × Nat) ↦ p.1 + p.2

/- ## Dar nome a uma função

Já usamos `def` para dar nome a números e a um tipo. Com uma função é igual:
nome, tipo, valor, e o valor é um `fun`. -/

def quad : Nat → Nat := fun x ↦ x * x + 1

/- A forma curta, com o argumento à esquerda dos dois-pontos. É a mesma
função. -/

def quad' (x : Nat) : Nat := x * x + 1

#check quad
#check (quad)
#eval quad 3

/- O tipo pode ser omitido quando o Lean consegue deduzi-lo. Escrever o tipo
continua sendo boa prática: declara a intenção, e o Lean confere. -/

def quad'' := fun (x : Nat) ↦ x * x + 1

#check (quad'')

def soma (x y : Nat) : Nat := x + y

#check soma
#check soma 3                   -- como `Nat.add 3`: um argumento por vez
#eval  soma 3 4
#eval  soma (quad 3) (7 + 9)

/- ## Uma sequência como uma função

No papel: a sequência aₙ = 1/(n + 1), de racionais. -/

def a (n : Nat) : Rat := 1 / (n + 1)

#check a
#eval  a 9

/- O Lean escreve `(1 : Rat)/10` porque `1/10`, sem o tipo, seria a divisão
de naturais, que dá `0`. -/

#eval  List.range 5             -- [0, 1, 2, 3, 4]
#eval  List.map a (List.range 5)   -- os cinco primeiros termos

/- ## Funções são objetos

Entram em outras funções e saem delas. -/

def duasVezes (f : Nat → Nat) (x : Nat) : Nat := f (f x)

#eval duasVezes quad 1          -- quad (quad 1) = quad 2 = 5

/- A composição, com a notação do papel (digite `\comp`): primeiro
`soma 1`, depois `quad`. -/

#eval (quad ∘ soma 1) 2         -- quad (soma 1 2) = quad 3 = 10

/- ## Operadores são notação

Um operador é notação para uma função. `∘` abrevia `Function.comp`. -/

#eval Function.comp quad (soma 1) 2     -- 10, como `(quad ∘ soma 1) 2`

/- E podemos criar a nossa. `infixl`: entre os argumentos, associando à
esquerda; 65 é a precedência, a mesma de `+`. O `+` também é notação; como
ele serve a vários tipos, a história é um pouco mais longa. -/

section
local infixl:65 " ⊞ " => soma

#eval 3 ⊞ 4          -- 7
#eval 1 ⊞ 2 ⊞ 3      -- 6
end

/- ## `if` e `let`: um passo da bisseção

`if … then … else` não é um comando: é um termo, com tipo e valor, e cabe
dentro de outro termo. -/

#check if 3 > 2 then 10 else 20
#eval  1 + (if 3 > 2 then 10 else 20)

/- `let` dá nome a um valor intermediário, só dentro da expressão. -/

#eval let y := 2 + 2; y * y

/- Os dois juntos, num exemplo: achar √2, isto é, o x com x² − 2 = 0.

Chame g(x) = x² − 2. Em 1 ela vale −1; em 2 ela vale 2. Entre 1 e 2 ela
passa de negativa a positiva, logo em algum ponto vale 0: esse ponto é √2. -/

def g (x : Rat) : Rat := x * x - 2

#eval (g 1, g 2)

/- Onde está a raiz? Olhe o meio do intervalo. Se `g` ali é ≤ 0, a raiz está
na metade da direita; senão, na da esquerda. É o método da bisseção: cortar
em dois. O intervalo é um par, e `p.1` e `p.2` são as suas pontas. -/

def passo (f : Rat → Rat) (p : Rat × Rat) : Rat × Rat :=
  let c := (p.1 + p.2) / 2
  if f c ≤ 0 then (c, p.2) else (p.1, c)   -- a indentação importa

#eval passo g (1, 2)              -- o meio é 3/2, e g (3/2) > 0
#eval passo g (passo g (1, 2))    -- o meio é 5/4, e g (5/4) < 0

/- `Nat.repeat h n x` aplica `h` a `x`, `n` vezes. Depois de dez passos o
intervalo tem largura 1/1024, e √2 está dentro dele. -/

#eval Nat.repeat (passo g) 10 (1, 2)

/- Em decimais: as duas pontas, e a raiz quadrada calculada em `Float`. -/

#eval (181 : Float) / 128       -- a ponta esquerda
#eval (1449 : Float) / 1024     -- a ponta direita
#eval Float.sqrt 2              -- está entre as duas

/- ## Executar não é reduzir: `#eval` × `#reduce`

Num termo sem variáveis, os dois dão o mesmo resultado. -/

#eval   quad 3
#reduce quad 3

/- `#eval` roda um programa e precisa imprimir o resultado. Uma função não é
imprimível. Descomente para ver o erro: -/

-- #eval fun (x : Nat) ↦ (fun y : Nat ↦ y) x

/- `#reduce` não roda nada: reescreve o termo pelas regras da teoria. Por
isso trabalha DENTRO de uma função, com letras. -/

#reduce fun (x : Nat) ↦ (fun y : Nat ↦ y) x

/- É o cálculo do matemático: simplificar uma expressão com letras, sem
atribuir valores. Dois termos que se reduzem ao mesmo termo são "iguais por
definição": é o caso de `m + 2` e `3`, do primeiro arquivo. -/

end Aula2
