/- Aula 1, material extra: verificação de software em poucas linhas.
Acompanha o slide "Um teorema que dá liberdade" (lean-zip); mesmo padrão,
em miniatura: especificação simples × implementação rápida.

Exemplo do deck de Leo de Moura (VeriCodeGen, NeurIPS 2026, slide 3).
`popcount` conta os bits 1 de uma palavra de 32 bits.
-/
import Mathlib

namespace Aula1

/-- A ESPECIFICAÇÃO: óbvia e lenta. `popcountSpec n x` conta quantos dos
`n` últimos bits de `x` são 1, um bit por vez: soma o último bit
(`x &&& 1` é 1 ou 0) e segue para o resto (`x >>> 1` descarta o último).
Com `n = 32`, conta todos os bits 1 da palavra. É uma definição por
recursão, como a soma dos naturais, numa próxima aula. -/
def popcountSpec : Nat → BitVec 32 → BitVec 32
  | 0, _ => 0
  | n + 1, x => (x &&& 1) + popcountSpec n (x >>> 1)


/- # Exemplos

`#eval` calcula; `#guard` é um teste: se a igualdade não valer, o arquivo
nem compila.

Notação: `0b…` escreve o número em binário, `0x…` em hexadecimal — muda só
a escrita, não o valor (`0b1101 = 13 = 0xd`). Cuidado: cada dígito hex vale
QUATRO bits (`f = 1111₂`, `1 = 0001₂`); por isso `0xffffffff` tem os 32
bits ligados, e `0x11111111` tem um bit ligado a cada quatro — 8 no total.
-/

-- `0b1101` tem três bits 1. `#guard_msgs` confere até a RESPOSTA do
-- `#eval` (apague o `info` e veja a reclamação):

/-- info: 3#32 -/
#guard_msgs in
#eval popcountSpec 32 0b1101

#guard popcountSpec 32 0b11111111 = 8   -- = 255 = 0xff
#guard popcountSpec 32 0 = 0
#guard popcountSpec 32 0xffffffff = 32  -- todos os 32 bits
#guard popcountSpec 32 0x11111111 = 8   -- um bit a cada quatro
#guard popcountSpec 2 0b1101 = 1        -- só os 2 últimos bits

/-- A IMPLEMENTAÇÃO: rápida e obscura (truques de bits clássicos,
do livro Hacker's Delight). Ninguém precisa entendê-la. -/
def popcount (x : BitVec 32) : BitVec 32 :=
  let x := x - ((x >>> 1) &&& 0x55555555)
  let x := (x &&& 0x33333333) + ((x >>> 2) &&& 0x33333333)
  let x := (x + (x >>> 4)) &&& 0x0f0f0f0f
  (x * 0x01010101) >>> 24

-- Nos exemplos, as duas concordam…
#guard popcount 0b1101 = popcountSpec 32 0b1101
#guard popcount 0x11111111 = popcountSpec 32 0x11111111
#guard popcount 0xffffffff = popcountSpec 32 0xffffffff

-- …mas exemplos não bastam: queremos TODAS as entradas.

/- O TEOREMA: as duas concordam em TODAS as 2³² entradas.
`bv_decide` traduz a meta para SAT, chama um resolvedor e CONFERE o
certificado que ele devolve. Nenhum teste cobriria 4 bilhões de casos. -/
theorem popcount_correct (x : BitVec 32) :
    popcount x = popcountSpec 32 x := by
  simp only [popcount, popcountSpec]
  bv_decide

end Aula1
