/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIRotation
import ABCFlow.KAMCoreIIRotation
import ABCFlow.KAMReturnDerivativeConjugacy
import ABCFlow.EllipticNonresonanceSix
import ABCFlow.EllipticNonresonanceSixNegative

/-! Literal trace and unoriented rotation, exact elliptic spectrum and finite
nonresonance for the area-return map of the same actual neighborhood.

This consumer creates no new core or return germ. Producer-box uniqueness,
infinite-order nonresonance, twist, invariant curves and KAM are not asserted.
-/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set

/-- All properties refer to the same neighborhood and its stored raw/area maps.
The two interval parameters are literal manuscript bounds in the consumers. -/
structure AreaSpectralData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T)
    (traceBox rotationBox : RationalInterval) : Prop where
  time_analytic : AnalyticAt ℝ N.time m
  return_analytic : AnalyticAt ℝ N.returnMap m
  raw_det : (fderiv ℝ N.returnMap m).toLinearMap.det=1
  trace_eq : N.areaDerivativeMatrix.trace=N.rawDerivativeMatrix.trace
  area_det : N.areaDerivativeMatrix.det=1
  trace_mem : N.areaDerivativeMatrix.trace ∈ traceBox
  rotation_mem : unorientedRotation N.areaDerivativeMatrix.trace ∈ rotationBox
  multipliers : ∃ z : ℂ, 0<z.im ∧ ‖z‖=1 ∧ z ≠ star z ∧
    ∀ w : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') w ↔
      w=z ∨ w=star z
  nonresonance : ∀ z : ℂ,
    Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z →
    ∀ n : ℕ, 1≤n → n≤6 → z^n ≠ 1

theorem areaSpectralData_of_raw {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c)
    (traceBox rotationBox : RationalInterval)
    (haτ : AnalyticAt ℝ N.time m) (haP : AnalyticAt ℝ N.returnMap m)
    (hd : (fderiv ℝ N.returnMap m).toLinearMap.det=1)
    (htrace : N.rawDerivativeMatrix.trace ∈ traceBox)
    (hrotation : unorientedRotation N.rawDerivativeMatrix.trace ∈ rotationBox)
    (hl : -2<N.rawDerivativeMatrix.trace) (hu : N.rawDerivativeMatrix.trace<2)
    (hnr : ∀ z : ℂ, Module.End.HasEigenvalue ((N.rawDerivativeMatrix.map Complex.ofReal).toLin') z →
      ∀ n : ℕ, 1≤n → n≤6 → z^n ≠ 1) :
    AreaSpectralData N traceBox rotationBox := by
  have hdet : N.rawDerivativeMatrix.det=1 := by
    change (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap).det=1
    rwa [LinearMap.det_toMatrix']
  have he := N.area_trace_eq_raw hm haP.differentiableAt
  have hAdet : N.areaDerivativeMatrix.det=1 :=
    (N.area_det_eq_raw hm haP.differentiableAt).trans hdet
  refine ⟨haτ,haP,hd,he,hAdet,?_,?_,?_,?_⟩
  · rw [he]
    exact htrace
  · rw [he]
    exact hrotation
  · apply elliptic_matrix_multipliers N.areaDerivativeMatrix hAdet
    · rw [he]
      exact hl
    · rw [he]
      exact hu
  · intro z hz n hn hn'
    exact hnr z ((N.area_hasEigenvalue_iff_raw hm haP.differentiableAt z).mp hz) n hn hn'

end ABCFlow.KAM

namespace ABCFlow.KAMCoreIRotation
open Set KAM

theorem core_i_area_spectral_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox rotationBox := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,haτ,haP,hd,htrace,hrotation⟩ :=
    core_i_rotation_neighborhood_exists
  have hlo : -2<N.rawDerivativeMatrix.trace :=
    (show (-2 : ℝ)<(KAMCoreIPrecise.traceBox.lo : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox]).trans_le htrace.1
  have hhi : N.rawDerivativeMatrix.trace< -19/10 :=
    htrace.2.trans_lt (show (KAMCoreIPrecise.traceBox.hi : ℝ)<(-19/10 : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox])
  have hdet : N.rawDerivativeMatrix.det=1 := by
    change (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap).det=1
    rwa [LinearMap.det_toMatrix']
  refine ⟨m,hm,T,hT,hp,hclose,N,?_⟩
  apply areaSpectralData_of_raw N (recordedFixedBox_subset_fluxBox .i hm)
    KAMCoreIPrecise.traceBox rotationBox haτ haP hd htrace hrotation hlo (by linarith)
  intro z hz n hn hn'
  exact matrix_nonresonance_six_negative N.rawDerivativeMatrix hdet hlo hhi z hz n hn hn'

end ABCFlow.KAMCoreIRotation

namespace ABCFlow.KAMCoreIIRotation
open Set KAM

theorem core_ii_area_spectral_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox rotationBox := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,haτ,haP,hd,htrace,hrotation⟩ :=
    core_ii_rotation_neighborhood_exists
  have hlo : 1<N.rawDerivativeMatrix.trace :=
    (show (1 : ℝ)<(KAMCoreIIPrecise.traceBox.lo : ℝ) by
      norm_num [KAMCoreIIPrecise.traceBox]).trans_le htrace.1
  have hhi : N.rawDerivativeMatrix.trace<2 :=
    htrace.2.trans_lt (show (KAMCoreIIPrecise.traceBox.hi : ℝ)<(2 : ℝ) by
      norm_num [KAMCoreIIPrecise.traceBox])
  have hdet : N.rawDerivativeMatrix.det=1 := by
    change (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap).det=1
    rwa [LinearMap.det_toMatrix']
  refine ⟨m,hm,T,hT,hp,hclose,N,?_⟩
  apply areaSpectralData_of_raw N (recordedFixedBox_subset_fluxBox .ii hm)
    KAMCoreIIPrecise.traceBox rotationBox haτ haP hd htrace hrotation (by linarith) hhi
  intro z hz n hn hn'
  exact matrix_nonresonance_six N.rawDerivativeMatrix hdet hlo hhi z hz n hn hn'

end ABCFlow.KAMCoreIIRotation
