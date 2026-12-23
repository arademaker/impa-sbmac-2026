import Mathlib

/- Todo elemento de uma lista divide o produto da lista, por indução na
lista. É o `List.dvd_prod` da Mathlib, usado em `Euclides.lean`. -/

theorem divide_prod (p : ℕ) (L : List ℕ) (h : p ∈ L) : p ∣ L.prod := by
  induction L with
  | nil => cases h
  | cons a L ih =>
    rw [List.prod_cons]
    cases h with
    | head => exact Nat.dvd_mul_right p L.prod
    | tail _ h' => exact Nat.dvd_mul_left_of_dvd (ih h') a
