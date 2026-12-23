/- Aula 1, vibe coding: as três versões de uma mesma prova.

Teorema: a soma de dois números naturais pares é par.

No papel: sejam a e b pares. Existem k e l tais que a = 2k e b = 2l.
Então a + b = 2k + 2l = 2(k + l). Logo a + b é par. ∎
-/
import Mathlib

namespace Aula1

/- Antes de tudo: o enunciado. `Even` vem da Mathlib. Repare que a definição
formal de `Even n` é "existe r com n = r + r", não "n = 2 * r": os detalhes
da formalização podem diferir do papel, e conferir que o enunciado formal
diz o que queremos é trabalho humano (voltaremos a isso). -/
#check (Even : ℕ → Prop)
#print Even

/- Será que a biblioteca já tem esse teorema? `exact?` busca na Mathlib um
lema que feche a meta — aqui ele sugere `exact Even.add ha hb`.

NA AULA: depois de mostrar a versão 2, apagar as táticas de `even_sum` e
escrever só `exact?` no lugar delas, dentro do próprio teorema (enquanto a
prova é elaborada, `even_sum` ainda não existe, então só sobra a Mathlib).
Num `example` escrito ABAIXO de `even_sum`, o `exact?` acharia o próprio
`even_sum`. Este `example` só funciona aqui por vir antes das nossas provas. -/
example (a b : ℕ) (ha : Even a) (hb : Even b) : Even (a + b) := by
  exact?

/-- Versão 2 — a prova formalizada, passo a passo, com táticas.
Cada linha corresponde a um passo da prova no papel. -/
theorem even_sum (a b : ℕ) (ha : Even a) (hb : Even b) :
    Even (a + b) := by
  -- "existem k e l tais que a = k + k e b = l + l"
  have ⟨k, hk⟩ := ha
  have ⟨l, hl⟩ := hb
  -- "o testemunho da soma é k + l"
  use k + l
  -- "a + b = (k + k) + (l + l) = (k + l) + (k + l)"
  rw [hk, hl]
  ring

/- O enunciado do lema que o `exact?` achou. NA AULA: mostrar com `#check`
(ou hover), NÃO com "ir para a definição": `Even.add` é gerado por
`@[to_additive]` a partir de `IsSquare.mul` ("quadrado vezes quadrado é
quadrado", em qualquer semigrupo comutativo), e o clique cai nesse código.
Se quiser comentar, uma frase: a biblioteca prova uma vez, em geral, e gera
a versão com soma. O código fica para uma próxima aula. -/
#check Even.add

/-- Versão 3 — a mesma prova, usando o resultado que já está na biblioteca:
`Even.add : Even m → Even n → Even (m + n)`. -/
theorem even_sum' (a b : ℕ) (ha : Even a) (hb : Even b) :
    Even (a + b) :=
  ha.add hb

end Aula1
