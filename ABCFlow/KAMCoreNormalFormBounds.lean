/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreSpectralGaps
import ABCFlow.NormalFormCoefficientBounds

/-!
The finite normal-form expression enclosure applies to either multiplier of
each actual stored area-return map, using its certified trace. Coefficient
and eigenvalue box membership remain explicit input obligations. No numerical
higher-jet witness, oriented basis or nonzero twist is asserted.
-/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.AreaSpectralData
open NormalForm

theorem core_i_expression_mem {m : Plane} {T : ℝ}
    {N : AnalyticAreaReturnNeighborhood .i m T}
    (hS : AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox)
    (z : ℂ) (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    {Z : RationalComplexBox} (hz : z ∈ Z)
    {C : Fin 4 → ℂ} {B : Fin 4 → RationalComplexBox} (hC : ∀ j, C j ∈ B j) :
    twistExpression z C ∈ twistExpressionBox Z B (squaredGapBudget .i) :=
  twistExpressionBox_mem core_i_gap_gate N.areaDerivativeMatrix hS.area_det hS.trace_mem z he hz hC

theorem core_ii_expression_mem {m : Plane} {T : ℝ}
    {N : AnalyticAreaReturnNeighborhood .ii m T}
    (hS : AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox)
    (z : ℂ) (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    {Z : RationalComplexBox} (hz : z ∈ Z)
    {C : Fin 4 → ℂ} {B : Fin 4 → RationalComplexBox} (hC : ∀ j, C j ∈ B j) :
    twistExpression z C ∈ twistExpressionBox Z B (squaredGapBudget .ii) :=
  twistExpressionBox_mem core_ii_gap_gate N.areaDerivativeMatrix hS.area_det hS.trace_mem z he hz hC

end ABCFlow.KAM.AreaSpectralData

