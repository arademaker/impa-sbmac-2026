import Mathlib

/- A composta de funções contínuas é contínua, só com ε e δ.

Dada a tolerância ε na saída de f, a continuidade de f diz qual tolerância η
ela precisa na entrada, que é g x. A continuidade de g diz qual δ garante
esse η. -/

/-- f é contínua em a: a definição de Cálculo. -/
def ContinuaEm (f : ℝ → ℝ) (a : ℝ) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ x, |x - a| < δ → |f x - f a| < ε

theorem composta_continua (f g : ℝ → ℝ) (a : ℝ)
    (hg : ContinuaEm g a) (hf : ContinuaEm f (g a)) :
    ContinuaEm (f ∘ g) a := by
  intro ε hε
  obtain ⟨η, hη, hf'⟩ := hf ε hε     -- f pede η
  obtain ⟨δ, hδ, hg'⟩ := hg η hη     -- g garante η com δ
  use δ, hδ
  intro x hx
  exact hf' (g x) (hg' x hx)         -- uma composição, como `compoe` na aula 2

/-- A nossa definição equivale à da Mathlib. -/
theorem continuaEm_iff (f : ℝ → ℝ) (a : ℝ) :
    ContinuaEm f a ↔ ContinuousAt f a := by
  rw [Metric.continuousAt_iff]
  simp [ContinuaEm, Real.dist_eq]

/- Na Mathlib, o teorema já existe, para espaços topológicos quaisquer. -/
#check @Continuous.comp
