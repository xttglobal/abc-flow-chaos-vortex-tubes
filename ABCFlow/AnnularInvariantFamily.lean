/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularGeometricContext
import ABCFlow.AnnularFrequencyCenters

/-! The actual annular map has invariant lifts on a positive-measure perfect
frequency set. The original analytic germ, nonzero twist and intersection
property remain explicit. No continuity of a selected family is asserted. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace ABCFlow.Annular
open Moser Moser.Geometric Cohomological NormalForm ComplexRealTaylor

structure PerfectInvariantFamily {K : ℂ → ℂ} {α τ : ℝ}
    (D : ExtensionData K α τ) (a q t A : ℝ) where
  frequencies : Set ℝ
  compact : IsCompact frequencies
  perfect : Perfect frequencies
  disconnected : IsTotallyDisconnected frequencies
  window : frequencies ⊆ Icc (frequencyLower α τ t) (frequencyUpper α τ t)
  positive : 0 < volume frequencies
  measure_lower : ENNReal.ofReal ((3 * |τ| * t^4)/2) ≤ volume frequencies
  rotation : ∀ ω ∈ frequencies, RotationEstimate ω (A/t^4)
  curves : ∀ ω ∈ frequencies, ∃ c : ℝ, 1 ≤ c ∧ c ≤ 2 ∧ centerFrequency α τ t c=ω ∧
    ∃ L : AnalyticInvariantLift (scaledPhysicalMap K (t^2)) ω (D.lift (t^2))
      (domainSequence (analyticWidth a q) (radiusSeq t) c 0),
        L.width=a ∧ L.center=c ∧ L.displacement ≤ t/8

theorem ExtensionData.uniform_perfect_invariant_families {K : ℂ → ℂ} {α τ s : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0)
    (hK : SmallRadialIntersection K) :
    ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
      0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 → Nonempty (PerfectInvariantFamily D a q t A) := by
  obtain ⟨A,hA,hfrequencies⟩ := exists_uniform_annular_frequency_budget α hτ
  obtain ⟨a,q,t0,ha,hq,hq1,ht0,ht02,hwidth,hlifts⟩ :=
    D.uniform_invariant_lifts hs hτ hA.le hK
  refine ⟨A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  have ht1 : t ≤ 1 := by linarith [htt0.trans ht02]
  obtain ⟨Ω,hc,hp,hd,hw,hv,hm,hr⟩ := hfrequencies t ht ht1
  refine ⟨⟨Ω,hc,hp,hd,hw,hv,hm,hr,?_⟩⟩
  intro ω hω
  obtain ⟨c,hc1,hc2,hcω⟩ := exists_frequency_center (hw hω)
  have hrot : RotationEstimate (centerFrequency α τ t c) (A/t^4) := by
    rw [hcω]
    exact hr ω hω
  have hL := hlifts t ht htt0 c hc1 hc2 (A/t^4)
    (div_nonneg hA.le (pow_nonneg ht.le 4)) le_rfl hrot
  rw [hcω] at hL
  exact ⟨c,hc1,hc2,hcω,hL⟩

theorem actual_uniform_perfect_invariant_families {K : ℂ → ℂ} {α τ s : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0)
    (h1 : ∀ w, fderiv ℝ K 0 w=polarPlus (α : ℂ)*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*polarPlus (α : ℂ)*(τ : ℂ)*w^2*star w)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) :
    ∃ D : ExtensionData K α τ, ∃ A a q t0 : ℝ,
      0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧ 0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 → Nonempty (PerfectInvariantFamily D a q t A) := by
  obtain ⟨D⟩ := exists_extension_data ha h0 h1 h2 h3
  exact ⟨D,D.uniform_perfect_invariant_families hs hτ hK⟩

end ABCFlow.Annular

