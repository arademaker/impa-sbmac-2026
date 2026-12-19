/- Aula 1, vibe coding: as três versões de uma mesma prova.
ARQUIVO PARA ESCREVER AO VIVO. O gabarito está em `ParPar.lean`.

Teorema: a soma de dois números naturais pares é par.
-/
import Mathlib

namespace Aula1

-- 1. O enunciado (já escrito abaixo), lido em voz alta.
--    O que é `Even`? Escrever aqui: `#print Even`.

-- 2. Trocar o `sorry` pela prova passo a passo:
--    obtain / obtain / use / rw / ring, olhando a Infoview a cada linha.
-- 3. Apagar as táticas e escrever só `exact?` NO LUGAR delas, dentro deste
--    mesmo teorema: ele sugere `exact Even.add ha hb` (a Mathlib).
--    NÃO usar `exact?` num `example` abaixo deste teorema: ali ele acharia
--    o próprio `even_sum`.

theorem even_sum (a b : ℕ) (ha : Even a) (hb : Even b) :
    Even (a + b) := sorry

-- 4. O enunciado do lema achado: `#check Even.add` (ou hover).
--    NÃO clicar em "ir para a definição": cai em `IsSquare.mul` (versão
--    multiplicativa; a aditiva é gerada por `@[to_additive]`). Fica para a aula 4.

end Aula1
