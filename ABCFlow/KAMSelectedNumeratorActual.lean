/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSelectedNumeratorSign

/-! Concrete selected positive target, conditional on the actual full return
packet and multiplier memberships. No actual core twist is asserted. -/
set_option autoImplicit false
namespace ABCFlow.KAM.SelectedNumerator
open NormalForm OrientedEllipticBasis
variable {m : Plane} {T : ℝ}

theorem actual_numerator_mem (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii) (ha : AnalyticAt ℝ N.returnMap m)
    (hP : P.Mem N) {z : ℂ} (hzBox : z ∈ Z) :
    N.actualTwistNumerator z ∈ positiveTarget :=
  SharedNumeratorCore.actualTwistNumerator_mem_of_included N hm ha
    (CompactFlux.values_mem hm) hP hzBox numerator_included

theorem actual_numerator_positive (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii) (ha : AnalyticAt ℝ N.returnMap m)
    (hP : P.Mem N) {z : ℂ} (hzBox : z ∈ Z) :
    0 < N.actualTwistNumerator z :=
  lt_of_lt_of_le (Rat.cast_pos.mpr target_positive)
    (actual_numerator_mem N hm ha hP hzBox).1

theorem actual_twist_nonzero (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii) (ha : AnalyticAt ℝ N.returnMap m)
    (hP : P.Mem N) {z : ℂ} (hzBox : z ∈ Z)
    (hdet : N.areaDerivativeMatrix.det = 1)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0 < sigma N.areaDerivativeMatrix z) (hz : ‖z‖ = 1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    twistExpression z (N.normalizedCoefficients z) ≠ 0 :=
  SharedNumeratorCore.actual_twist_ne_zero N hm ha (CompactFlux.values_mem hm)
    hP hzBox numerator_included (Or.inl target_positive) hdet he hσ hz hd

end ABCFlow.KAM.SelectedNumerator
