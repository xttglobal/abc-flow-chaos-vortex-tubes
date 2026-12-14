/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSelectedLinearCore

/-! Bind the retained projected C1 enclosures to both raw return columns of
the same actual neighborhood. No higher derivatives are supplied. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.SelectedLinear
open KAMCoreIIFrameTrace

theorem dotA_formula (f U : Space) :
    dot (coefficientA f) U = -U 1 + f 1 * coreIIEvent U / coreIIEvent f := by
  simp only [dot, coefficientA, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, coreIIEvent, normal,
    ContinuousLinearMap.neg_apply, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply, ContinuousLinearMap.proj_apply]
  simp only [div_eq_mul_inv, Matrix.vecHead, Matrix.vecTail, Function.comp_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Fin.succ_zero_eq_one]
  ring

theorem dotB_formula (f U : Space) :
    dot (coefficientB f) U = U 2 - f 2 * coreIIEvent U / coreIIEvent f := by
  simp only [dot, coefficientB, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, coreIIEvent, normal,
    ContinuousLinearMap.neg_apply, ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply, ContinuousLinearMap.proj_apply]
  simp only [div_eq_mul_inv, Matrix.vecHead, Matrix.vecTail, Function.comp_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Fin.succ_zero_eq_one]
  ring

theorem rows_of_chart (v : Plane) (dt : ℝ) (f U : Space)
    (h : coreIIChartLinear v = dt • f + U) (hs : coreIIEvent f ≠ 0) :
    v = ![dot (coefficientA f) U,dot (coefficientB f) U] := by
  have hY := congrFun h 1
  have hZ := congrFun h 2
  have hN := congrArg coreIIEvent h
  simp only [coreIIEvent_chartLinear,map_add,map_smul,smul_eq_mul] at hN
  simp only [coreIIChartLinear_apply,Matrix.cons_val_one,Matrix.cons_val_two,
    Pi.add_apply,Pi.smul_apply,smul_eq_mul] at hY hZ
  change -(v 0) = dt * f 1 + U 1 at hY
  change v 1 = dt * f 2 + U 2 at hZ
  ext i
  fin_cases i
  · change v 0 = dot (coefficientA f) U
    rw [dotA_formula]
    apply mul_right_cancel₀ hs
    rw [add_mul,div_mul_cancel₀ _ hs]
    linear_combination (norm := ring_nf!) -(coreIIEvent f)*hY + (f 1)*hN
  · change v 1 = dot (coefficientB f) U
    rw [dotB_formula]
    apply mul_right_cancel₀ hs
    rw [sub_mul,div_mul_cancel₀ _ hs]
    linear_combination (norm := ring_nf!) (coreIIEvent f)*hZ - (f 2)*hN

theorem chart_axis (j : Fin 2) : coreIIChartLinear (fluxAxis j) = ![e₁ .ii,e₂ .ii] j := by
  fin_cases j <;> ext i <;> fin_cases i <;>
    norm_num [fluxAxis,Pi.single_apply,Fin.ext_iff,e₁,e₂,Matrix.cons_val_two]

theorem raw_column_eq {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hm : m ∈ recordedFixedBox .ii)
    (hτ : DifferentiableAt ℝ N.time m) (hP : DifferentiableAt ℝ N.returnMap m)
    (j : Fin 2) :
    N.rawColumn j = ![
      dot (coefficientA (field (Real.pi • chart .ii m)))
        (flowDerivative T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] j)),
      dot (coefficientB (field (Real.pi • chart .ii m)))
        (flowDerivative T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] j))] := by
  have h := core_ii_return_derivative m T N.time N.returnMap hτ hP
    N.time_at_core N.return_at_core N.event_at_core (fluxAxis j)
  rw [chart_axis] at h
  have h' : coreIIChartLinear (N.rawColumn j) =
      (fderiv ℝ N.time m (fluxAxis j) / Real.pi) • field (Real.pi • chart .ii m) +
        flowDerivative T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] j) := by
    simpa only [AnalyticAreaReturnNeighborhood.rawColumn, scaledField,
      scaledSpatialDerivative, smul_smul, div_eq_mul_inv, one_mul, mul_one] using h
  apply rows_of_chart _ _ _ _ h'
  have hp : (0 : ℝ) < (KAMCoreIIPrecise.speedBox.lo : ℝ) := by
    exact_mod_cast (show 0 < KAMCoreIIPrecise.speedBox.lo by decide +kernel)
  exact (hp.trans_le (KAMCoreIIPrecise.speed_mem m hm).1).ne'

theorem selected_A_mem {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T) (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000))
    (hτ : DifferentiableAt ℝ N.time m) (hP : DifferentiableAt ℝ N.returnMap m) :
    ∀ j, FluxJetBounds.Mem (N.rawColumn j) (SelectedNumerator.P.A j) := by
  intro j i
  rw [raw_column_eq N hm hτ hP]
  fin_cases i
  · exact RationalInterval.mem_of_included (included j 0) (projected_mem m hm T hT j 0)
  · exact RationalInterval.mem_of_included (included j 1) (projected_mem m hm T hT j 1)

end ABCFlow.KAM.SelectedLinear
