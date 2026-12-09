import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Order.ConditionallyCompleteLattice.Indexed

open scoped BigOperators ComplexOrder Matrix

abbrev DetectorSensorWord (n : ℕ) := Fin n → Bool

/-- A global POVM on the tensor-product eigenbasis, with one outcome per sensor. -/
def DetectorSensorPOVM (n : ℕ) :=
  { effects : Fin n → Matrix (DetectorSensorWord n) (DetectorSensorWord n) ℂ //
    (∀ i, (effects i).PosSemidef) ∧ ∑ i, effects i = 1 }

/-- The fired state when the common unitary acts at sensor i. -/
noncomputable def detectorSensorFire {n : ℕ} (θ : ℝ) (i : Fin n) (ψ : DetectorSensorWord n → ℂ) :
    DetectorSensorWord n → ℂ :=
  fun x => Complex.exp ((if x i then 1 else -1) * (θ : ℂ) * Complex.I) * ψ x

/-- Minimum error for the fired states under a uniform prior and a global POVM. -/
noncomputable def detectorSensorError {n : ℕ} (θ : ℝ) (ψ : DetectorSensorWord n → ℂ) : ℝ :=
  1 - ⨆ M : DetectorSensorPOVM n,
    (1 / (n : ℝ)) * ∑ i,
      (star (detectorSensorFire θ i ψ) ⬝ᵥ (M.val i *ᵥ detectorSensorFire θ i ψ)).re

/-- The average of the squared amplitudes in the fixed tensor-product eigenbasis. -/
noncomputable def detectorSensorAverage {n : ℕ} (ψ ψ' : DetectorSensorWord n → ℂ) :
    DetectorSensorWord n → ℂ :=
  fun x => (Real.sqrt ((Complex.normSq (ψ x) + Complex.normSq (ψ' x)) / 2) : ℂ)

/-- Zhan, Gupta and Hillery, arXiv:2306.17401v6, Conjecture 2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
  ∀ θ : ℝ, 0 < θ → θ < Real.pi →
  ∀ ψ ψ' : DetectorSensorWord n → ℂ,
    ∑ x, Complex.normSq (ψ x) = 1 →
    ∑ x, Complex.normSq (ψ' x) = 1 →
    (∃ x, Complex.normSq (ψ x) ≠ Complex.normSq (ψ' x)) →
    detectorSensorError θ ψ = detectorSensorError θ ψ' →
    detectorSensorError θ (detectorSensorAverage ψ ψ') < detectorSensorError θ ψ'
