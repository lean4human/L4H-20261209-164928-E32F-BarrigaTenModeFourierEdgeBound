import Mathlib

open scoped Matrix.Norms.L2Operator

/-- The normalized discrete Fourier matrix with negative exponent. -/
noncomputable def BarrigaTenModeEdgeBound.F10 : Matrix (Fin 10) (Fin 10) ℂ :=
  fun x y => Complex.exp (-(2 * Real.pi * Complex.I * (x : ℕ) * (y : ℕ)) / 10) / Real.sqrt 10

/-- Each nonzero off-diagonal coupling gives one undirected edge. -/
noncomputable def BarrigaTenModeEdgeBound.edgeCount (H : Matrix (Fin 10) (Fin 10) ℝ) : ℕ :=
  ((Finset.univ : Finset (Fin 10 × Fin 10)).filter
    (fun p => p.1 < p.2 ∧ H p.1 p.2 ≠ 0)).card

/-- The simple graph supported by the off-diagonal couplings. -/
def BarrigaTenModeEdgeBound.supportGraph (H : Matrix (Fin 10) (Fin 10) ℝ) :
    SimpleGraph (Fin 10) :=
  SimpleGraph.fromRel (fun x y => H x y ≠ 0)

/-- Input and output phase shifts are diagonal with entries of modulus one. -/
def BarrigaTenModeEdgeBound.IsUnimodularDiagonal
    (Φ : Matrix (Fin 10) (Fin 10) ℂ) : Prop :=
  ∃ z : Fin 10 → ℂ, (∀ x, ‖z x‖ = 1) ∧ Φ = Matrix.diagonal z

/-- The matrix exponential of the generator at unit evolution time. -/
noncomputable def BarrigaTenModeEdgeBound.propagator (H : Matrix (Fin 10) (Fin 10) ℝ) :
    Matrix (Fin 10) (Fin 10) ℂ :=
  letI : NormedAddCommGroup (Matrix (Fin 10) (Fin 10) ℂ) :=
    Matrix.instL2OpNormedAddCommGroup
  letI : NormedSpace ℂ (Matrix (Fin 10) (Fin 10) ℂ) :=
    Matrix.instL2OpNormedSpace
  letI : NormedRing (Matrix (Fin 10) (Fin 10) ℂ) :=
    Matrix.instL2OpNormedRing
  letI : NormedAlgebra ℂ (Matrix (Fin 10) (Fin 10) ℂ) :=
    Matrix.instL2OpNormedAlgebra
  NormedSpace.exp ((1 : ℝ) • ((-Complex.I) • H.map (↑)))

/-- The lower inequality of Barriga et al., Eq. (42), specialized to ten modes. -/
def wishpool_target_prop : Prop :=
  ∀ H : Matrix (Fin 10) (Fin 10) ℝ, H.IsSymm →
    (∀ x y, x ≠ y → 0 ≤ H x y) → (BarrigaTenModeEdgeBound.supportGraph H).Connected →
    (∃ Φout Φin, BarrigaTenModeEdgeBound.IsUnimodularDiagonal Φout ∧
      BarrigaTenModeEdgeBound.IsUnimodularDiagonal Φin ∧
      Φout * BarrigaTenModeEdgeBound.propagator H * Φin = BarrigaTenModeEdgeBound.F10) →
    25 ≤ BarrigaTenModeEdgeBound.edgeCount H
