import Mathlib

open Matrix Set
open scoped BigOperators ComplexOrder MatrixOrder

/-- A density matrix is positive semidefinite and has trace one. -/
def YaoLiSun2019.IsDensity {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Kraus completeness and preservation of diagonality in every branch. -/
def YaoLiSun2019.IsIncoherentOperation {d m : ℕ}
    (k : Fin m → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∑ i, (k i)ᴴ * k i = 1) ∧
    ∀ i ρ, ρ.IsDiag → (k i * ρ * (k i)ᴴ).IsDiag

/-- Rescale every maximally coherent unit vector by √d to get unit-modulus coordinates. -/
noncomputable def YaoLiSun2019.coherenceFraction {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  sSup {r : ℝ | ∃ z : Fin d → ℂ, (∀ j, ‖z j‖ = 1) ∧
    r = (star z ⬝ᵥ (ρ *ᵥ z)).re / (d : ℝ)}

/-- Universal monotonicity from arXiv:1906.09789v1, § V.
The trace-one hypothesis excludes dimension zero. -/
def wishpool_target_prop : Prop :=
  ∀ (d m : ℕ) (ρ : Matrix (Fin d) (Fin d) ℂ)
    (k : Fin m → Matrix (Fin d) (Fin d) ℂ),
    YaoLiSun2019.IsDensity ρ →
    YaoLiSun2019.IsIncoherentOperation k →
    YaoLiSun2019.coherenceFraction (∑ i, k i * ρ * (k i)ᴴ) ≤
      YaoLiSun2019.coherenceFraction ρ
