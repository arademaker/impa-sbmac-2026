import Mathlib

/- Teorema do valor intermediário, nos reais: dois usos do teorema da Mathlib
e, no fim, a prova do curso de análise, com supremo, ε e δ.

https://pt.wikipedia.org/wiki/Teorema_do_valor_intermediário

`Icc a b` é o intervalo fechado [a, b]. -/

open Set

#check @intermediate_value_Icc

/-- Existe raiz quadrada de 2 entre 0 e 2. -/
example : ∃ x : ℝ, 0 ≤ x ∧ x ≤ 2 ∧ x ^ 2 = 2 := by
  have hf : ContinuousOn (fun x : ℝ => x ^ 2) (Icc 0 2) := by fun_prop
  have h2 : (2 : ℝ) ∈ Icc ((0 : ℝ) ^ 2) (2 ^ 2) := by constructor <;> norm_num
  obtain ⟨x, hx, hfx⟩ := intermediate_value_Icc (by norm_num) hf h2
  exact ⟨x, hx.1, hx.2, hfx⟩

/-- Ponto fixo: f contínua de [0, 1] em [0, 1] cruza a diagonal. -/
theorem ponto_fixo (f : ℝ → ℝ) (hf : Continuous f)
    (h : ∀ x ∈ Icc (0 : ℝ) 1, f x ∈ Icc (0 : ℝ) 1) :
    ∃ x ∈ Icc (0 : ℝ) 1, f x = x := by
  have hg : ContinuousOn (fun x => x - f x) (Icc 0 1) := by fun_prop
  have h0 := h 0 (by simp)
  have h1 := h 1 (by simp)
  have hz : (0 : ℝ) ∈ Icc (0 - f 0) (1 - f 1) := by
    constructor
    · linarith [h0.1]
    · linarith [h1.2]
  obtain ⟨x, hx, hfx⟩ := intermediate_value_Icc (by norm_num) hg hz
  exact ⟨x, hx, by linarith⟩

/- ## A prova do curso de análise, só com ε e δ -/

/-- f é contínua em a: a definição de Cálculo (a mesma de `Composta.lean`,
onde se prova que equivale à da Mathlib). -/
def ContinuaEm (f : ℝ → ℝ) (a : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, |x - a| < δ → |f x - f a| < ε

/-- Seja c o supremo dos x em [a, b] com f x ≤ 0. Se f c < 0, f ainda é
negativa um pouco à direita de c, e c não é cota superior. Se f c > 0, f já é
positiva um pouco à esquerda de c, e há uma cota superior menor. -/
theorem tvi (f : ℝ → ℝ) (hf : ∀ x, ContinuaEm f x) (a b : ℝ) (hab : a ≤ b)
    (ha : f a ≤ 0) (hb : 0 ≤ f b) : ∃ c, a ≤ c ∧ c ≤ b ∧ f c = 0 := by
  let S := {x | a ≤ x ∧ x ≤ b ∧ f x ≤ 0}
  have haS : a ∈ S := ⟨le_refl a, hab, ha⟩
  have hbS : b ∈ upperBounds S := fun x hx => hx.2.1
  -- o axioma do supremo: S não é vazio e é limitado
  obtain ⟨c, hcota, hmenor⟩ := Real.exists_isLUB ⟨a, haS⟩ ⟨b, hbS⟩
  have hac : a ≤ c := hcota haS
  have hcb : c ≤ b := hmenor hbS
  refine ⟨c, hac, hcb, ?_⟩
  rcases lt_trichotomy (f c) 0 with hneg | hzero | hpos
  · -- f c < 0: há um x em S à direita de c
    exfalso
    obtain ⟨δ, hδ, h⟩ := hf c (-f c) (by linarith)
    have hne : c ≠ b := by
      intro e
      rw [e] at hneg
      linarith
    have hlt : c < b := lt_of_le_of_ne hcb hne
    obtain ⟨x, hcx, hx⟩ := exists_between (lt_min hlt (by linarith : c < c + δ))
    have hxb : x < b := lt_of_lt_of_le hx (min_le_left _ _)
    have hxδ : x < c + δ := lt_of_lt_of_le hx (min_le_right _ _)
    have hfx := h x (by rw [abs_lt]; constructor <;> linarith)
    rw [abs_lt] at hfx
    have hxS : x ∈ S := ⟨by linarith, by linarith, by linarith [hfx.2]⟩
    linarith [hcota hxS]
  · exact hzero
  · -- f c > 0: c - δ também é cota superior de S
    exfalso
    obtain ⟨δ, hδ, h⟩ := hf c (f c) hpos
    have hcota' : c - δ ∈ upperBounds S := by
      intro x hxS
      by_contra hx
      have hxc : x ≤ c := hcota hxS
      have hfx := h x (by rw [abs_lt]; constructor <;> linarith)
      rw [abs_lt] at hfx
      linarith [hfx.1, hxS.2.2]
    linarith [hmenor hcota']
