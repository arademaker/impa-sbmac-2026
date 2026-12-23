import Mathlib

/- Teorema do valor intermediário, nos reais: dois usos do teorema da Mathlib
e, no fim, uma prova direta com supremo.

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

/-- Prova direta: c é o supremo dos x em [a, b] com f x ≤ 0. Como f é
contínua, f c ≤ 0; se fosse f c < 0, haveria pontos à direita de c com f < 0. -/
theorem tvi (f : ℝ → ℝ) (hf : Continuous f) (a b : ℝ) (hab : a ≤ b)
    (ha : f a ≤ 0) (hb : 0 ≤ f b) : ∃ c ∈ Icc a b, f c = 0 := by
  let S := {x | x ∈ Icc a b ∧ f x ≤ 0}
  have hne : S.Nonempty := ⟨a, ⟨le_refl a, hab⟩, ha⟩
  have hbdd : BddAbove S := ⟨b, fun x hx => hx.1.2⟩
  have hcl : IsClosed S := isClosed_Icc.inter (isClosed_le hf continuous_const)
  have hc : sSup S ∈ S := hcl.csSup_mem hne hbdd
  refine ⟨sSup S, hc.1, le_antisymm hc.2 ?_⟩
  by_contra hneg
  have hneg : f (sSup S) < 0 := not_le.mp hneg
  obtain ⟨δ, hδ, hball⟩ := Metric.continuous_iff.mp hf (sSup S) (-f (sSup S)) (by linarith)
  have hcb : sSup S < b := lt_of_le_of_ne hc.1.2 (fun h => by rw [h] at hneg; linarith)
  let x := min b (sSup S + δ / 2)
  have hx1 : sSup S < x := lt_min hcb (by linarith)
  have hx2 : x ≤ sSup S + δ / 2 := min_le_right _ _
  have hd : dist (f x) (f (sSup S)) < -f (sSup S) := by
    apply hball
    rw [Real.dist_eq, abs_of_pos (by linarith)]
    linarith
  have hfx : f x < 0 := by
    rw [Real.dist_eq] at hd
    linarith [(abs_lt.mp hd).2]
  have : x ≤ sSup S := le_csSup hbdd ⟨⟨by linarith [hc.1.1], min_le_left _ _⟩, hfx.le⟩
  linarith
