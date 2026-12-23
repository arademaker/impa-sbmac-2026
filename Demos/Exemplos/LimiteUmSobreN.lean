import Mathlib

/- lim 1/n = 0, direto da definição, em três passos: uma sequência
constante, a propriedade arquimediana e o limite.

A ordem segue o Real Analysis Game, de Alex Kontorovich (aulas 2 e 3):
https://github.com/AlexKontorovich/RealAnalysisGame

`⌈x⌉₊` é o menor natural maior ou igual a x. -/

/-- A sequência `a` tende a `L`. -/
def TendeA (a : ℕ → ℝ) (L : ℝ) : Prop :=
  ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, |a n - L| < ε

/-- Aquecimento: só a estrutura `∀ ε, ∃ N, ∀ n`, sem nenhuma conta. -/
theorem constante (c : ℝ) : TendeA (fun _ => c) c := by
  intro ε hε
  use 0
  intro n hn
  show |c - c| < ε
  rw [sub_self, abs_zero]
  exact hε

/-- Propriedade arquimediana: algum natural passa de 1/ε. -/
theorem arquimediana (ε : ℝ) : ∃ N : ℕ, 1 / ε < N := by
  use ⌈1 / ε⌉₊ + 1
  have h : 1 / ε ≤ ⌈1 / ε⌉₊ := Nat.le_ceil (1 / ε)
  push_cast
  linarith

theorem um_sobre_n : TendeA (fun n => 1 / n) 0 := by
  intro ε hε
  obtain ⟨N, hN⟩ := arquimediana ε
  use N
  intro n hn
  -- a mesma desigualdade, agora entre reais
  have hn' : (N : ℝ) ≤ n := by exact_mod_cast hn
  have h1 : 1 < n * ε := by
    calc 1 = 1 / ε * ε := by field_simp
      _ < N * ε := by gcongr
      _ ≤ n * ε := by gcongr
  -- n é positivo, logo |1/n - 0| = 1/n
  have hn0 : (0 : ℝ) < n := by
    have : 0 < 1 / ε := one_div_pos.mpr hε
    linarith
  show |1 / (n : ℝ) - 0| < ε
  rw [sub_zero, abs_of_pos (one_div_pos.mpr hn0)]
  exact (div_lt_iff₀' hn0).mpr h1

/-- O mesmo teorema sem o lema, seguindo a prova no papel do vídeo "WTF is
Lean? A Step-by-Step First Proof", de Mihai Nica:
https://www.youtube.com/watch?v=05H239jZD8E -/
theorem um_sobre_n_direto : TendeA (fun n => 1 / n) 0 := by
  intro ε hε
  use ⌈1 / ε⌉₊ + 1
  intro n hn
  -- a mesma desigualdade, agora entre reais
  have hn' : (⌈1 / ε⌉₊ : ℝ) + 1 ≤ n := by exact_mod_cast hn
  -- a conta do papel
  have h1 : 1 < n * ε := by
    calc 1 < 1 + ε := by linarith
      _ = (1 / ε + 1) * ε := by field_simp
      _ ≤ (⌈1 / ε⌉₊ + 1) * ε := by gcongr; exact Nat.le_ceil (1 / ε)
      _ ≤ n * ε := by gcongr
  -- n é positivo, logo |1/n - 0| = 1/n
  have hn0 : (0 : ℝ) < n := by
    have : (0 : ℝ) ≤ ⌈1 / ε⌉₊ := Nat.cast_nonneg _
    linarith
  show |1 / (n : ℝ) - 0| < ε
  rw [sub_zero, abs_of_pos (one_div_pos.mpr hn0)]
  exact (div_lt_iff₀' hn0).mpr h1

/- Na Mathlib, limites são definidos com filtros, mas a nossa definição diz a
mesma coisa. -/
open Filter Topology

example (a : ℕ → ℝ) (L : ℝ) : Tendsto a atTop (𝓝 L) ↔ TendeA a L := by
  simp [Metric.tendsto_atTop, TendeA, Real.dist_eq]

example : Tendsto (fun n : ℕ => (1 : ℝ) / n) atTop (𝓝 0) :=
  tendsto_one_div_atTop_nhds_zero_nat
