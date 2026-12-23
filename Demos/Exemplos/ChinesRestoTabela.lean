import Mathlib.Tactic.Ring

/- A essência do teorema chinês do resto, com módulos 3 e 5: cada par de
restos (r₃, r₅) corresponde a exatamente um número entre 0 e 14. -/

-- x, resto por 3, resto por 5: os 15 pares são todos diferentes
#eval (List.range 15).map fun x => (x, x % 3, x % 5)

-- todo par de restos aparece
example : ∀ a < 3, ∀ b < 5, ∃ x < 15, x % 3 = a ∧ x % 5 = b := by decide

-- com 2 e 4, que não são coprimos, falha: nenhum x tem restos 0 e 1
example : ¬ ∀ a < 2, ∀ b < 4, ∃ x < 8, x % 2 = a ∧ x % 4 = b := by decide

/- A conta central da prova de `chines`, sem `linear_combination`: trocar
`a` por `a * (u * m + v * n)`, que é `a * 1`, e deixar a álgebra para o
`ring`. -/
example (m n a b u v : ℤ) (huv : u * m + v * n = 1) :
    a * (v * n) + b * (u * m) - a = m * ((b - a) * u) := by
  calc a * (v * n) + b * (u * m) - a
      = a * (v * n) + b * (u * m) - a * (u * m + v * n) := by rw [huv, mul_one]
    _ = m * ((b - a) * u) := by ring
