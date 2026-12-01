module

public import EP1UpperPublic
import W10CGLUpper

public section

open MeasureTheory

namespace EP1Upper

private theorem transform_eq (h : ℝ → ℝ) (u : ℝ) :
    transform h u = W10EPFirstStage.hat h u := by
  symm
  change (FourierTransform.fourier (fun x : ℝ => (h x : ℂ)) u).re = _
  rw [Real.fourier_real_eq_integral_exp_smul]
  rfl

private theorem cost_eq (h : ℝ → ℝ) :
    cost h = W10EPDensity.cost h := by
  unfold cost W10EPDensity.cost W10EPBandCost.objective
  simp only [transform_eq, intervalIntegral.integral_of_le (by norm_num : (-1 : ℝ) ≤ 1),
    integral_Icc_eq_integral_Ioc]

private theorem admissible_pos_iff (h : ℝ → ℝ) :
    Admissible h ∧ 0 < h 0 ↔ W10EPDensity.Admissible h := by
  constructor
  · rintro ⟨⟨hc, hi, he, hn, hs⟩, h0⟩
    exact ⟨hc, he, hn, hi, h0, fun u hu => by simpa only [← transform_eq] using hs u hu⟩
  · rintro ⟨hc, he, hn, hi, h0, hs⟩
    exact ⟨⟨hc, hi, he, hn, fun u hu => by simpa only [transform_eq] using hs u hu⟩, h0⟩

private theorem ratios_eq : ratios = W10EPInfimum.ratios := by
  ext z
  constructor
  · rintro ⟨h, ha, h0, hz⟩
    exact ⟨h, (admissible_pos_iff h).1 ⟨ha, h0⟩, by simpa only [cost_eq] using hz⟩
  · rintro ⟨h, ha, hz⟩
    obtain ⟨hfull, h0⟩ := (admissible_pos_iff h).2 ha
    exact ⟨h, hfull, h0, by simpa only [cost_eq] using hz⟩

private theorem infimum_eq : sInf ratios = W10EPInfimum.C₁ := by
  change sInf ratios = sInf W10EPInfimum.ratios
  exact congrArg (fun S : Set ℝ => sInf S) ratios_eq

/-- Retain the identity of the actual CGL witness in the proof supplier.
    The independent specification uses no CGL constants or precomputed data. -/
private theorem concrete_witness :
    ∃ h : SchwartzMap ℝ ℝ, (h : ℝ → ℝ) = W10CGLWitness.test ∧
      Admissible h ∧ h 0 = 1 ∧ cost h < (6604 / 5000 : ℝ) := by
  obtain ⟨h, ha, h0, hphysical, hc⟩ := W10CGLWitness.normalized_witness
  have htest : (h : ℝ → ℝ) = W10CGLWitness.test := by
    funext x
    exact (hphysical x).trans (W10CGLWitness.physical_test x).symm
  exact ⟨h, htest, ((admissible_pos_iff h).2 ha).1, h0, by simpa only [cost_eq] using hc⟩

/-- A normalized Schwartz witness belongs to the full class and has strict cost. -/
theorem normalized_witness :
    ∃ h : SchwartzMap ℝ ℝ, Admissible h ∧ h 0 = 1 ∧ cost h < (6604 / 5000 : ℝ) := by
  obtain ⟨h, _, ha, h0, hc⟩ := concrete_witness
  exact ⟨h, ha, h0, hc⟩

theorem ratios_nonempty : ratios.Nonempty := by
  rw [ratios_eq]
  exact W10EPInfimum.ratios_nonempty

theorem ratios_bdd : BddBelow ratios := by
  rw [ratios_eq]
  exact W10EPInfimum.ratios_bdd

/-- Strict upper bound for the infimum over every positive-denominator ratio. -/
theorem infimum_upper : sInf ratios < (6604 / 5000 : ℝ) := by
  rw [infimum_eq]
  exact W10CGLWitness.infimum_upper

end EP1Upper
