import Mathlib

/- Teorema chinês do resto, para dois módulos coprimos.

https://pt.wikipedia.org/wiki/Teorema_chinês_do_resto

`m ∣ x - a` diz que x ≡ a (mod m). `IsCoprime m n` diz que existem u e v
com u * m + v * n = 1 (Bézout). -/

/-- Existência: a solução é dada por uma fórmula. -/
theorem chines (m n a b : ℤ) (h : IsCoprime m n) :
    ∃ x, m ∣ x - a ∧ n ∣ x - b := by
  obtain ⟨u, v, huv⟩ := h
  -- v * n ≡ 1 (mod m) e u * m ≡ 1 (mod n)
  use a * (v * n) + b * (u * m)
  constructor
  · use (b - a) * u
    linear_combination a * huv
  · use (a - b) * v
    linear_combination b * huv

/-- Unicidade: duas soluções são congruentes módulo m * n. -/
theorem chines_unico (m n a b x y : ℤ) (h : IsCoprime m n)
    (hx : m ∣ x - a ∧ n ∣ x - b) (hy : m ∣ y - a ∧ n ∣ y - b) :
    m * n ∣ x - y := by
  have hm : m ∣ x - y := by
    have := dvd_sub hx.1 hy.1
    rwa [sub_sub_sub_cancel_right] at this
  have hn : n ∣ x - y := by
    have := dvd_sub hx.2 hy.2
    rwa [sub_sub_sub_cancel_right] at this
  exact h.mul_dvd hm hn

/- Na Mathlib, o teorema é um programa: devolve o número junto com a prova
de que ele satisfaz as congruências. -/
#check @Nat.chineseRemainder

-- x ≡ 2 (mod 3) e x ≡ 3 (mod 5)
#eval (Nat.chineseRemainder (n := 3) (m := 5) (by decide) 2 3 : ℕ)

/- O exemplo da Wikipédia: restos 3, 5, 7, 1 módulo 5, 13, 29, 41.
Os índices 0, 1, 2, 3 percorrem as duas listas. -/
def restos : List ℕ := [3, 5, 7, 1]
def modulos : List ℕ := [5, 13, 29, 41]

#eval (Nat.chineseRemainderOfList (restos.getD · 0) (modulos.getD · 1)
  [0, 1, 2, 3] (by decide) : ℕ)   -- 16073
