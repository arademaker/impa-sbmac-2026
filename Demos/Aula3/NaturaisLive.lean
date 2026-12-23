/- Aula 3: os números naturais como tipo indutivo.
ARQUIVO PARA ESCREVER AO VIVO. O gabarito está em `Naturais.lean`. -/

namespace Aula3

-- 1. Os naturais do zero: um tipo indutivo com `zero` e `succ`.
--    `#check @N.rec`: a indução veio de graça (só de passagem).

-- 2. A soma, por duas equações (recursão no primeiro argumento).

-- 3. `0 + n = n` sai por `rfl` (igualdade definicional). E `n + 0 = n`?

-- 4. Indução: `induction n with | zero => … | succ n ih => …`

end Aula3
