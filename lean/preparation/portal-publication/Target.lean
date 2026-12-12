import Mathlib

open scoped BigOperators NNReal Topology ComplexOrder MatrixOrder Matrix.Norms.L2Operator

def wishpool_target_prop : Prop :=
  ∀ (d k : ℕ) (_ : 0 < d) (kraus : Fin k → Matrix (Fin d) (Fin d) ℂ),
    (∑ a : Fin k, Matrix.conjTranspose (kraus a) * kraus a) = 1 →
    let channel : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d) (Fin d) ℂ :=
      fun ρ => ∑ a : Fin k, kraus a * ρ * Matrix.conjTranspose (kraus a)
    let incoherent : Set (Matrix (Fin d) (Fin d) ℂ) :=
      {δ | δ.PosSemidef ∧ δ.trace = 1 ∧ ∀ i j, i ≠ j → δ i j = 0}
    let coherenceL1 : Matrix (Fin d) (Fin d) ℂ → ℝ :=
      fun ρ => ∑ i : Fin d, ∑ j : Fin d, if i = j then 0 else ‖ρ i j‖
    let entropy : Matrix (Fin d) (Fin d) ℂ → ℝ :=
      fun ρ => -(Matrix.trace (cfc (fun x : ℝ => x * Real.logb 2 x) ρ)).re
    let coherenceRel : Matrix (Fin d) (Fin d) ℂ → ℝ :=
      fun ρ => entropy (Matrix.diagonal (fun i => ρ i i)) - entropy ρ
    ∃ powerL1 powerRel : ℝ,
      IsGreatest (Set.image (fun δ => coherenceL1 (channel δ)) incoherent) powerL1 ∧
      IsGreatest (Set.image (fun δ => coherenceRel (channel δ)) incoherent) powerRel ∧
      max powerRel (2 * powerRel - 1) ≤ powerL1
