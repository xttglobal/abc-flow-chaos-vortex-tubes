/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularSelectedFamily
import ABCFlow.AnnularWideTwist

/-! Uniform small-scale positive planar area for the actual annular lift.
The same paired extension and physical map are retained. The planar union
here is in scaled coordinates, for scaledPhysicalMap K (t^2). -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory

namespace ABCFlow.Annular
open Moser NormalForm ComplexRealTaylor

theorem ExtensionData.uniform_wide_twist_gates {K : ℂ → ℂ} {α τ : ℝ}
    (D : ExtensionData K α τ) (s : ℝ) (hτ : τ ≠ 0) :
    ∃ t0 : ℝ, 0 < t0 ∧ ∀ t : ℝ, 0 < t → t ≤ t0 →
      t ≤ 1/2 ∧ t^2 * 3 * Real.exp s ≤ D.radius ∧
      (|τ| * 3^2 + factorErrorBudget D.error (1/4) 3 s) * t^4 ≤ 1/2 ∧
      4 * logErrorBudget τ D.error (1/4) 3 s * t^2 ≤ |τ| / 2 := by
  let H := |τ| * 3^2 + factorErrorBudget D.error (1/4) 3 s
  let L := logErrorBudget τ D.error (1/4) 3 s
  have hC := D.error_nonneg
  have hH : 0 ≤ H := by
    dsimp [H, factorErrorBudget]
    positivity
  have hL : 0 ≤ L := by
    dsimp [L, logErrorBudget, factorErrorBudget]
    positivity
  obtain ⟨u, hu, huall⟩ := exists_uniform_annular_cutoff
    (s := s) (H := H) (L := L) D.radius_pos (by norm_num : (0 : ℝ) ≤ 3) hH hL
  obtain ⟨v, hv, hvall⟩ := exists_wide_twist_cutoff hτ hL
  refine ⟨min u v, lt_min hu hv, ?_⟩
  intro t ht htt0
  have hu' := huall t ht (htt0.trans (min_le_left _ _))
  have hv' := hvall t ht (htt0.trans (min_le_right _ _))
  exact ⟨hu'.1, hu'.2.1, hu'.2.2.1, hv'.2⟩

theorem ExtensionData.uniform_positive_area_families {K : ℂ → ℂ} {α τ s : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0)
    (hK : SmallRadialIntersection K) :
    ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
      0 < t0 ∧ t0 ≤ 1/2 ∧ a + 16 * q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 →
        ∃ P : PerfectInvariantFamily D a q t A,
        ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
          S.lowerRadius = 1/2 ∧ S.upperRadius = 5/2 ∧ 0 < volume S.planarUnion := by
  obtain ⟨A, a, q, u, hA, ha, hq, hq1, hu, hu2, hwidth, hfamilies⟩ :=
    D.uniform_perfect_invariant_families hs hτ hK
  obtain ⟨v, hv, hwide⟩ := D.uniform_wide_twist_gates s hτ
  refine ⟨A, a, q, min u v, hA, ha, hq, hq1, lt_min hu hv,
    (min_le_left _ _).trans hu2, hwidth, ?_⟩
  intro t ht htt0
  obtain ⟨P⟩ := hfamilies t ht (htt0.trans (min_le_left _ _))
  have hw := hwide t ht (htt0.trans (min_le_right _ _))
  have ht1 : t ≤ 1 := by linarith [hw.1]
  have hcont := D.wide_continuousOn hs.le ht ht1 hw.2.1 hw.2.2.1
  have htwist := D.wide_twist hs.le ht ht1 hw.2.1 hw.2.2.1 hτ hw.2.2.2
  have hC := D.error_nonneg
  have hL : 0 ≤ logErrorBudget τ D.error (1/4) 3 s := by
    unfold logErrorBudget factorErrorBudget
    positivity
  have hB : 0 ≤ 5 * |τ| * t^4 + 4 * logErrorBudget τ D.error (1/4) 3 s * t^6 := by
    positivity
  refine ⟨P, ?_⟩
  exact P.selected_positive_area hw.1 hcont htwist hB
    (fun θ r u hr hu => D.wide_angular_lipschitz hs.le ht ht1 hw.2.1 hw.2.2.1 θ r u hr hu)

theorem actual_uniform_positive_area_families {K : ℂ → ℂ} {α τ s : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0 = 0)
    (h1 : ∀ w, fderiv ℝ K 0 w = polarPlus (α : ℂ) * w)
    (h2 : ∀ w, term K 0 2 w = 0)
    (h3 : ∀ w, term K 0 3 w = Complex.I * polarPlus (α : ℂ) * (τ : ℂ) * w^2 * star w)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) :
    ∃ D : ExtensionData K α τ, ∃ A a q t0 : ℝ,
      0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧ 0 < t0 ∧ t0 ≤ 1/2 ∧ a + 16 * q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 →
        ∃ P : PerfectInvariantFamily D a q t A,
        ∃ S : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
          S.lowerRadius = 1/2 ∧ S.upperRadius = 5/2 ∧ 0 < volume S.planarUnion := by
  obtain ⟨D⟩ := exists_extension_data ha h0 h1 h2 h3
  exact ⟨D, D.uniform_positive_area_families hs hτ hK⟩

end ABCFlow.Annular

