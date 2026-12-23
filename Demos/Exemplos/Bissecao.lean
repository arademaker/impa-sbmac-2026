import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/- Bisseção: a ideia da primeira demonstração do teorema do valor
intermediário na Wikipédia, como programa sobre os racionais.

https://pt.wikipedia.org/wiki/Teorema_do_valor_intermediário

A cada passo, corta o intervalo [a, b] ao meio e fica com a metade em que o
sinal de f muda. -/
def bissecao (f : ℚ → ℚ) : ℕ → ℚ → ℚ → ℚ × ℚ
  | 0, a, b => (a, b)
  | n + 1, a, b =>
    let m := (a + b) / 2
    if f m ≤ 0 then bissecao f n m b else bissecao f n a m

-- √2 está entre estes dois racionais
#eval bissecao (fun x => x ^ 2 - 2) 10 0 2

/-- O invariante: f continua ≤ 0 na ponta esquerda e ≥ 0 na direita. Vale
para qualquer f, contínua ou não. -/
theorem bissecao_sinal (f : ℚ → ℚ) (n : ℕ) (a b : ℚ)
    (ha : f a ≤ 0) (hb : 0 ≤ f b) :
    f (bissecao f n a b).1 ≤ 0 ∧ 0 ≤ f (bissecao f n a b).2 := by
  induction n generalizing a b with
  | zero => exact ⟨ha, hb⟩
  | succ n ih =>
    simp only [bissecao]
    split
    case isTrue h => exact ih _ _ h hb
    case isFalse h => exact ih _ _ ha (le_of_lt (not_le.mp h))

/-- Cada passo divide a largura do intervalo por 2. -/
theorem bissecao_largura (f : ℚ → ℚ) (n : ℕ) (a b : ℚ) :
    (bissecao f n a b).2 - (bissecao f n a b).1 = (b - a) / 2 ^ n := by
  induction n generalizing a b with
  | zero => simp [bissecao]
  | succ n ih =>
    simp only [bissecao]
    split <;> rw [ih, pow_succ] <;> field_simp <;> ring
