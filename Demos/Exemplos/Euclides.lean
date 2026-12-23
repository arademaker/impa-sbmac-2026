import Mathlib

/- Teorema de Euclides (Elementos, IX.20): nenhuma lista finita contém todos
os primos. Seja P o produto da lista e p um primo que divide P + 1. Se p
estivesse na lista, dividiria P, logo dividiria 1.

https://pt.wikipedia.org/wiki/Teorema_de_Euclides

O lema `List.dvd_prod` está provado à mão em `DivideProd.lean`. -/

theorem euclides (L : List ℕ) (hL : ∀ q ∈ L, q.Prime) :
    ∃ p, p.Prime ∧ p ∉ L := by
  -- o produto P não é zero, logo P + 1 ≠ 1
  have h0 : L.prod ≠ 0 := by
    intro h
    exact Nat.not_prime_zero (hL 0 (List.prod_eq_zero_iff.mp h))
  have h : L.prod + 1 ≠ 1 := by omega
  -- algum primo p divide P + 1
  obtain ⟨p, hp, hdvd⟩ := Nat.exists_prime_and_dvd h
  refine ⟨p, hp, ?_⟩
  -- se p estivesse em L, dividiria P, logo dividiria 1
  intro hmem
  have h1 : p ∣ L.prod := List.dvd_prod hmem
  have h2 : p ∣ 1 := (Nat.dvd_add_right h1).mp hdvd
  exact hp.not_dvd_one h2
