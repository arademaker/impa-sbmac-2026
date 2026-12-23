import Mathlib

/- Algoritmo de Euclides (Elementos, VII.2) e identidade de Bézout: o mdc de
a e b se escreve como a * x + b * y, com x e y inteiros. O mesmo algoritmo que
calcula o mdc calcula x e y.

https://pt.wikipedia.org/wiki/Algoritmo_de_Euclides
https://pt.wikipedia.org/wiki/Identidade_de_Bézout -/

/-- O algoritmo de Euclides: troque (a, b) por (b, resto de a por b), até o
resto ser 0. Termina porque o segundo argumento diminui. -/
def mdc : ℕ → ℕ → ℕ
  | a, 0     => a
  | a, b + 1 => mdc (b + 1) (a % (b + 1))
termination_by _ b => b
decreasing_by exact Nat.mod_lt a (Nat.succ_pos b)

#eval mdc 252 105     -- 21

/-- Os coeficientes de Bézout, pela mesma recursão. Se r = a - b * q e
b * x + r * y = d, então a * y + b * (x - q * y) = d. -/
def coef : ℕ → ℕ → ℤ × ℤ
  | _, 0     => (1, 0)
  | a, b + 1 =>
    let (x, y) := coef (b + 1) (a % (b + 1))
    (y, x - (a / (b + 1) : ℕ) * y)
termination_by _ b => b
decreasing_by exact Nat.mod_lt a (Nat.succ_pos b)

#eval coef 252 105                    -- (-2, 5)
#eval (252 : ℤ) * (-2) + 105 * 5      -- 21

/-- Identidade de Bézout: os coeficientes calculados estão certos. -/
theorem bezout (a b : ℕ) :
    (a : ℤ) * (coef a b).1 + b * (coef a b).2 = mdc a b := by
  induction a, b using mdc.induct with
  | case1 a => simp [mdc, coef]
  | case2 a b ih =>
    -- a divisão com resto: b * q + r = a
    have h : ((b + 1 : ℕ) : ℤ) * (a / (b + 1) : ℕ) + (a % (b + 1) : ℕ) = a := by
      exact_mod_cast Nat.div_add_mod a (b + 1)
    rw [mdc, coef, ← ih]
    linear_combination (-(coef (b + 1) (a % (b + 1))).2) * h

/-- O mdc divide os dois números. -/
theorem mdc_divide (a b : ℕ) : mdc a b ∣ a ∧ mdc a b ∣ b := by
  induction a, b using mdc.induct with
  | case1 a => simp [mdc]
  | case2 a b ih =>
    rw [mdc]
    exact ⟨(Nat.dvd_mod_iff ih.1).mp ih.2, ih.1⟩

/-- E é o maior: todo divisor comum divide o mdc. Sai de Bézout, pois d
divide a * x + b * y. -/
theorem divide_mdc (a b d : ℕ) (ha : d ∣ a) (hb : d ∣ b) : d ∣ mdc a b := by
  have ha' : (d : ℤ) ∣ a := by exact_mod_cast ha
  have hb' : (d : ℤ) ∣ b := by exact_mod_cast hb
  have h : (d : ℤ) ∣ mdc a b := by
    rw [← bezout a b]
    exact dvd_add (ha'.mul_right _) (hb'.mul_right _)
  exact_mod_cast h

