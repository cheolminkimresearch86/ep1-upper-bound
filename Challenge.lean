module
public import Mathlib.Analysis.Fourier.FourierTransform
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Analysis.Distribution.SchwartzSpace.Basic

@[expose] public section
open MeasureTheory

namespace EP1Upper

/-- Real part of the Fourier transform with frequency measured in cycles. -/
noncomputable def transform (h : ℝ → ℝ) (u : ℝ) : ℝ :=
  (∫ x : ℝ, Complex.exp (((-2 * Real.pi * x * u : ℝ) : ℂ) * Complex.I) *
    (h x : ℂ)).re

/-- Lebesgue cost on the closed unit frequency band. -/
noncomputable def cost (h : ℝ → ℝ) : ℝ :=
  transform h 0 + ∫ u in Set.Icc (-1 : ℝ) 1, |u| * transform h u

/-- The original even, nonnegative, continuous L¹ test class. -/
def Admissible (h : ℝ → ℝ) : Prop :=
  Continuous h ∧ Integrable h ∧ (∀ x, h (-x) = h x) ∧
    (∀ x, 0 ≤ h x) ∧ ∀ u, 1 ≤ |u| → transform h u ≤ 0

/-- Attainable normalized costs. Positivity is required only for the divisor. -/
def ratios : Set ℝ := {z | ∃ h : ℝ → ℝ, Admissible h ∧ 0 < h 0 ∧ cost h / h 0 = z}

/-- Explicit meaning of each public helper, included as Comparator theorems. -/
theorem transform_spec (h : ℝ → ℝ) (u : ℝ) :
    transform h u = (∫ x : ℝ,
      Complex.exp (((-2 * Real.pi * x * u : ℝ) : ℂ) * Complex.I) * (h x : ℂ)).re := rfl

theorem cost_spec (h : ℝ → ℝ) :
    cost h = transform h 0 + ∫ u in Set.Icc (-1 : ℝ) 1, |u| * transform h u := rfl

theorem admissible_spec (h : ℝ → ℝ) :
    Admissible h ↔ Continuous h ∧ Integrable h ∧ (∀ x, h (-x) = h x) ∧
      (∀ x, 0 ≤ h x) ∧ ∀ u, 1 ≤ |u| → transform h u ≤ 0 := Iff.rfl

theorem ratios_spec (z : ℝ) :
    z ∈ ratios ↔ ∃ h : ℝ → ℝ, Admissible h ∧ 0 < h 0 ∧ cost h / h 0 = z := Iff.rfl

/-- A normalized Schwartz witness belongs to the full class and has strict cost. -/
theorem normalized_witness :
    ∃ h : SchwartzMap ℝ ℝ, Admissible h ∧ h 0 = 1 ∧ cost h < (6604 / 5000 : ℝ) := by
  sorry

theorem ratios_nonempty : ratios.Nonempty := by
  sorry

theorem ratios_bdd : BddBelow ratios := by
  sorry

/-- Strict upper bound for the infimum over every positive-denominator ratio. -/
theorem infimum_upper : sInf ratios < (6604 / 5000 : ℝ) := by
  sorry

end EP1Upper
