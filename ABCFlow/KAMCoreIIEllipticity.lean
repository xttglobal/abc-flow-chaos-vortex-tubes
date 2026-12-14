/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIITraceScalar
import ABCFlow.KAMCoreIISourceCoverage
import ABCFlow.KAMCoreIIPhysicalOrbit
import ABCFlow.EllipticMatrix
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIC1
open Set Filter KAM KAMCoreIIC0
open scoped Topology

theorem core_ii_elliptic_return_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ (τ : Plane → ℝ) (P : Plane → Plane),
        τ m=T ∧ P m=m ∧ AnalyticAt ℝ τ m ∧ AnalyticAt ℝ P m ∧
        ReturnEquation .ii τ P m ∧ (fderiv ℝ P m).toLinearMap.det=1 ∧
        -2<Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap)<2 := by
  obtain ⟨m,hm,T,hT,hp,hc⟩ := core_ii_exists
  obtain ⟨v,hv,hvm⟩ := coreIIParam_preimage m hm
  have hstart : coreIIStart v = Real.pi • chart .ii m := by
    rw [coreIIStart,hvm]
  have hwindow : T ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta) := by
    have hl : (Family.centerTime : ℝ)-Family.delta ≤ (1238586462630/100000000000 : ℝ) := by
      norm_num [Family.centerTime,Family.delta]
    have hu : (1238586462637/100000000000 : ℝ) ≤ (Family.centerTime : ℝ)+Family.delta := by
      norm_num [Family.centerTime,Family.delta]
    exact ⟨hl.trans hT.1,hT.2.trans hu⟩
  have hphysical : coverFlow T (Real.pi • chart .ii m) =
      Real.pi • chart .ii m + deck (winding .ii) := by
    rw [← pi_smul_scaledFlow,hc,smul_add,pi_smul_scaledDeck]
  have hb := trace_expression_mem v hv T hwindow
  rw [hstart,hphysical,field_deck] at hb
  have hf := recordedFixedBox_subset_fluxBox .ii hm
  obtain ⟨τ,P,hτ,hP,haτ,haP,he,hd⟩ := exists_analytic_return_germ .ii m T hf hc
  have hn : coreIIEvent (scaledField (chart .ii m)) ≠ 0 := by
    exact neg_ne_zero.mpr (normal_field_ne_zero_on_fluxBox .ii hf)
  have htrace := core_ii_return_trace_physical m T τ P
    haτ.differentiableAt haP.differentiableAt hτ hP he hn
  rw [← htrace] at hb
  have hl : (-2 : ℝ) < (traceBox.lo : ℝ) := by norm_num [traceBox]
  have hu : (traceBox.hi : ℝ) < (2 : ℝ) := by norm_num [traceBox]
  exact ⟨m,hm,T,hT,hp,hc,τ,P,hτ,hP,haτ,haP,he,hd,hl.trans_le hb.1,hb.2.trans_lt hu⟩

theorem core_ii_elliptic_physical_orbit_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      IsLeast {t : ℝ | 0<t ∧ torusFlow t (project (Real.pi • chart .ii m)) =
        project (Real.pi • chart .ii m)} T ∧
      coverFlow T (Real.pi • chart .ii m) = Real.pi • chart .ii m + deck (winding .ii) ∧
      (∀ U : ℝ, U ≠ 0 → coverFlow U (Real.pi • chart .ii m) ≠ Real.pi • chart .ii m) ∧
      (∀ j : Fin 3, Tendsto
        (fun t : ℝ => (coverFlow t (Real.pi • chart .ii m) j - (Real.pi • chart .ii m) j)/t)
        atTop (𝓝 (deck (winding .ii) j/T))) ∧
      Nonempty (AnalyticAreaReturnNeighborhood .ii m T) ∧
      ∃ (τ : Plane → ℝ) (P : Plane → Plane),
        τ m=T ∧ P m=m ∧ AnalyticAt ℝ τ m ∧ AnalyticAt ℝ P m ∧
        ReturnEquation .ii τ P m ∧ (fderiv ℝ P m).toLinearMap.det=1 ∧
        ∃ z : ℂ, 0<z.im ∧ ‖z‖=1 ∧ z ≠ star z ∧
          ∀ w : ℂ, Module.End.HasEigenvalue
            (((LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap).map Complex.ofReal).toLin') w ↔ w=z ∨ w=star z := by
  obtain ⟨m,hm,T,hT,hp,hc,τ,P,hτ,hP,haτ,haP,he,hd,hl,hu⟩ := core_ii_elliptic_return_exists
  have hphysical : coverFlow T (Real.pi • chart .ii m) =
      Real.pi • chart .ii m + deck (winding .ii) := by
    rw [← pi_smul_scaledFlow,hc,smul_add,pi_smul_scaledDeck]
  have hn := torus_nonstationary_of_unit_deck hp hphysical 2 (by simp [winding])
  have hk : winding .ii ≠ 0 := by
    intro h
    have h2 := congrFun h 2
    norm_num [winding,Matrix.cons_val_two] at h2
  have hdet : (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap).det=1 := by
    rwa [LinearMap.det_toMatrix']
  exact ⟨m,hm,T,hT,
    CoverDrift.least_period_of_unit_deck_coordinate hp hphysical hn 2 (by simp [winding]),
    hphysical,fun U hU => CoverDrift.no_cover_period hp.ne' hphysical hk hU,
    fun j => CoverDrift.average_velocity hp.ne' hphysical j,
    exists_analytic_area_return_neighborhood .ii m T (recordedFixedBox_subset_fluxBox .ii hm) hp hc,
    τ,P,hτ,hP,haτ,haP,he,hd,elliptic_matrix_multipliers _ hdet hl hu⟩

end ABCFlow.KAMCoreIIC1
