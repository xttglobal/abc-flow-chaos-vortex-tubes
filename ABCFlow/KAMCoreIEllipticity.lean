/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterScalar
import ABCFlow.QuarterMatrixTrace
import ABCFlow.KAMReturnTrace

/-! Actual core-i analytic return with determinant one and trace strictly
between -2 and 2. Higher return jets and twist are separate obligations. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIC1
open Set KAM KAMCoreIC0

theorem quarterCubic_eq_scalar (b t : ℝ) :
    quarterCubic (scaledSpatialMatrix t (chart .i ![0,b])) = quarterScalar b t := by
  rfl

theorem scalar_trace_bounds (q : ℝ) (hq : q ∈ scalarBox) :
    -2 < (4*q-2)^2-2 ∧ (4*q-2)^2-2 < 2 := by
  have hl : (0 : ℝ) < scalarBox.lo := by exact_mod_cast scalar_gate.1
  have hu : (scalarBox.hi : ℝ) < 1/2 := by norm_num [scalarBox]
  have hq0 := hl.trans_le hq.1
  have hq1 := hq.2.trans_lt hu
  constructor
  · nlinarith [sq_pos_of_ne_zero (show 4*q-2 ≠ 0 by linarith)]
  · nlinarith [mul_pos hq0 (show 0 < 1/2-q by linarith)]

/-- A genuine actual-flow core and analytic fixed-point return germ with
strict elliptic trace criterion, in the recorded section and physical period box. -/
theorem core_i_elliptic_return_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox, 0 < T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ (τ : Plane → ℝ) (P : Plane → Plane),
        τ m = T ∧ P m = m ∧ AnalyticAt ℝ τ m ∧ AnalyticAt ℝ P m ∧
        ReturnEquation .i τ P m ∧ (fderiv ℝ P m).toLinearMap.det = 1 ∧
        -2 < Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) < 2 := by
  obtain ⟨b, hb, t, ht, hx, hz, hp, hT, hc, hs⟩ := exists_quarter_hit_with_scalar_bound
  have hm : ![0,b] ∈ recordedFixedBox .i := by
    constructor
    · change ((recordedFixedA .i).lo : ℝ) ≤ 0 ∧ 0 ≤ ((recordedFixedA .i).hi : ℝ)
      norm_num [recordedFixedA]
    · exact hb
  have hf := recordedFixedBox_subset_fluxBox .i hm
  obtain ⟨τ, P, hτ, hP, haτ, haP, he, hd⟩ := exists_analytic_return_germ .i ![0,b] (4*t) hf hc
  have hn : scaledField (chart .i ![0,b]) 0 ≠ 0 := normal_field_ne_zero_on_fluxBox .i hf
  have htrace := core_i_return_trace ![0,b] (4*t) τ P haτ.differentiableAt haP.differentiableAt hτ hP he hn
  rw [core_i_spatial_trace b t hx hz, quarterCubic_eq_scalar] at htrace
  have hbds := scalar_trace_bounds (quarterScalar b t) hs
  exact ⟨![0,b], hm, 4*t, hT, hp, hc, τ, P, hτ, hP, haτ, haP, he, hd,
    htrace.symm ▸ hbds.1, htrace.symm ▸ hbds.2⟩

end ABCFlow.KAMCoreIC1
