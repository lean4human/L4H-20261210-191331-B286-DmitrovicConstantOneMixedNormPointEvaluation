import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-! The source definitions of the mixed norm and point evaluation. -/

open MeasureTheory
open scoped ENNReal

/-- Integral mean of order p on the circle of radius r (p = ∞: angular supremum). -/
noncomputable def dmitrovicCircleMean (p : ℝ≥0∞) (f : ℂ → ℂ) (r : ℝ) : ℝ≥0∞ :=
  if p = ∞ then ⨆ θ : ℝ, (‖f (r * Complex.exp (θ * Complex.I))‖₊ : ℝ≥0∞)
  else ((∫⁻ θ in Set.Ioc (0 : ℝ) (2 * Real.pi),
          (‖f (r * Complex.exp (θ * Complex.I))‖₊ : ℝ≥0∞) ^ p.toReal) /
        ENNReal.ofReal (2 * Real.pi)) ^ (1 / p.toReal)

/-- The mixed norm ‖f‖_{p,q,α} of Dmitrović (and Flett). -/
noncomputable def dmitrovicMixedNorm (p q : ℝ≥0∞) (α : ℝ) (f : ℂ → ℂ) : ℝ≥0∞ :=
  if q = ∞ then ⨆ r ∈ Set.Ioo (0 : ℝ) 1,
    ENNReal.ofReal ((1 - r ^ 2) ^ α) * dmitrovicCircleMean p f r
  else (ENNReal.ofReal (2 * α * q.toReal) *
        ∫⁻ r in Set.Ioo (0 : ℝ) 1,
          ENNReal.ofReal (r * (1 - r ^ 2) ^ (α * q.toReal - 1)) *
            dmitrovicCircleMean p f r ^ q.toReal) ^ (1 / q.toReal)

/-- Dmitrović's conjecture (Oper. Matrices 18 (2024), p. 705), in multiplied-out form;
for p = ∞, `1 / p.toReal = 0`. -/
def wishpool_target_prop : Prop :=
  ∀ (p q : ℝ≥0∞) (α : ℝ), 0 < p → 0 < q → 0 < α →
    ∀ f : ℂ → ℂ, DifferentiableOn ℂ f (Metric.ball 0 1) → dmitrovicMixedNorm p q α f < ∞ →
    ∀ z : ℂ, ‖z‖ < 1 →
      ENNReal.ofReal ‖f z‖ * ENNReal.ofReal ((1 - ‖z‖ ^ 2) ^ (α + 1 / p.toReal)) ≤
        dmitrovicMixedNorm p q α f
