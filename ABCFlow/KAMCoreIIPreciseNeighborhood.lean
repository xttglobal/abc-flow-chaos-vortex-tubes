/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIPrecise.Trace
import ABCFlow.KAMReturnNeighborhoodOfGerm
import ABCFlow.EllipticNonresonanceSix

/-! The precise second-core trace and finite nonresonance belong to the
return map of the same analytic area-return neighborhood.

The supplied-germ constructor preserves time and returnMap as exact functions.
No uniqueness on the original producer rectangle, rotation interval, twist,
invariant annulus, or KAM conclusion is asserted.
-/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIPrecise
open Set KAM

theorem core_ii_precise_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AnalyticAt ℝ N.time m ∧ AnalyticAt ℝ N.returnMap m ∧
        (fderiv ℝ N.returnMap m).toLinearMap.det=1 ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap) ∈ traceBox ∧
        ∀ z : ℂ, Module.End.HasEigenvalue
          (((LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap).map Complex.ofReal).toLin') z →
          ∀ n : ℕ, 1≤n → n≤6 → z^n ≠ 1 := by
  obtain ⟨m,hm,T,hT,hp,hclose,τ,P,hτ,hP,haτ,haP,he,hd,htrace⟩ :=
    core_ii_precise_return_exists
  obtain ⟨N,hNt,hNP⟩ := exists_analytic_area_return_neighborhood_of_germ
    .ii m T τ P (recordedFixedBox_subset_fluxBox .ii hm) hp hτ hP haτ haP he
  have hdet : (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap).det=1 := by
    rwa [LinearMap.det_toMatrix']
  have hlo : 1<Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) :=
    (show (1 : ℝ)<(traceBox.lo : ℝ) by norm_num [traceBox]).trans_le htrace.1
  have hhi : Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap)<2 :=
    htrace.2.trans_lt (show (traceBox.hi : ℝ)<(2 : ℝ) by norm_num [traceBox])
  refine ⟨m,hm,T,hT,hp,hclose,N,?_,?_,?_,?_,?_⟩
  · simpa only [hNt] using haτ
  · simpa only [hNP] using haP
  · simpa only [hNP] using hd
  · simpa only [hNP] using htrace
  · intro z hz n hn hn'
    rw [hNP] at hz
    exact matrix_nonresonance_six
      (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) hdet hlo hhi z hz n hn hn'

end ABCFlow.KAMCoreIIPrecise
