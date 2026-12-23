/- Aula 3: os números naturais como tipo indutivo.
Gabarito; a versão para escrever ao vivo é `NaturaisLive.lean`.

O roteiro: definir os naturais do zero, definir a soma por duas equações,
ver o que a igualdade definicional dá de graça (`0 + n = n`) e o que ela
não dá (`n + 0 = n`), e provar este último por indução. -/

namespace Aula3

/-- Os axiomas de Peano viram uma definição: um natural é `zero` ou o
sucessor de um natural. Nada mais. -/
inductive N where
  | zero : N
  | succ : N → N

open N

/- Os termos deste tipo: zero, succ zero, succ (succ zero), … -/
#check succ (succ zero)

/- O princípio de indução, gerado pelo próprio tipo: para provar `motive t`
para todo `t`, basta o caso `zero` e o passo de `n` para `succ n`. Mostrar
só de passagem, sem ler o tipo inteiro. -/
#check @N.rec

/-- A soma, por recursão no PRIMEIRO argumento. Duas equações:
`add zero m = m` e `add (succ n) m = succ (add n m)`. -/
def add : N → N → N
  | zero,   m => m
  | succ n, m => succ (add n m)

#eval add (succ zero) (succ (succ zero))  -- succ (succ (succ zero))

/- `0 + n = n` é a PRIMEIRA equação da definição: vale "por computação",
a chamada igualdade definicional. `rfl` confere. -/
theorem zero_add (n : N) : add zero n = n := rfl

/- Mas `n + 0 = n` NÃO é nenhuma das equações: a definição recursa no
primeiro argumento, e aqui ele é um `n` arbitrário. `rfl` falha: -/
-- theorem add_zero (n : N) : add n zero = n := rfl  -- erro!

/- Por casos também não basta: no caso `succ n`, caímos em `add n zero`,
o mesmo problema. Precisamos de INDUÇÃO: a hipótese de indução é
exatamente o que falta. -/
theorem add_zero (n : N) : add n zero = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    -- meta: add (succ n) zero = succ n
    -- pela 2ª equação, o lado esquerdo é succ (add n zero)
    rw [add, ih]

/- O mesmo, como termo: a prova é um programa recursivo. (Gancho para a
aula 3: provas são objetos, como funções.) -/
theorem add_zero' (n : N) : add n zero = n :=
  match n with
  | zero   => rfl
  | succ n => congrArg succ (add_zero' n)

end Aula3
