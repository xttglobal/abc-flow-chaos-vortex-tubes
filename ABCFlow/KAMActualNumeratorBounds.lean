/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMUnnormalizedInputBounds
import ABCFlow.TwistNumeratorBounds

/-! The finite consumer for the literal same-germ polynomial numerator.
Raw actual jet and multiplier membership are explicit prerequisites. -/
set_option autoImplicit false
namespace ABCFlow.KAM.ActualNumeratorBounds
open OrientedEllipticBasis NormalForm CanonicalPacketBounds UnnormalizedInputBounds
variable {c : Core} {m : Plane} {T : ℝ}

def actualNumeratorBox (n : ℕ) (c : Core) (P : Packet) (Z : RationalComplexBox) :
    RationalInterval :=
  let C := inputBoxes n c P Z
  scaledTwistNumeratorBox ((linearColumns n c P 1 0).neg.mul Z.im) Z (C 0) (C 1) (C 2)

theorem actualTwistNumerator_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z) :
    N.actualTwistNumerator z ∈ actualNumeratorBox n c P Z :=
  scaledTwistNumeratorBox_mem
    (RationalInterval.mul_mem (RationalInterval.neg_mem (matrix_mem n N hm hA hP 0 1)) hz.2)
    hz (inputBoxes_mem n N hm hA hP hz 0) (inputBoxes_mem n N hm hA hP hz 1)
    (inputBoxes_mem n N hm hA hP hz 2)

theorem actualTwistNumerator_mem_of_included (n : ℕ)
    (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z)
    {I : RationalInterval} (hI : (actualNumeratorBox n c P Z).Included I) :
    N.actualTwistNumerator z ∈ I :=
  RationalInterval.mem_of_included hI (actualTwistNumerator_mem n N hm hA hP hz)

theorem actual_twist_ne_zero (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hzBox : z ∈ Z)
    {I : RationalInterval} (hI : (actualNumeratorBox n c P Z).Included I)
    (hsign : 0<I.lo ∨ I.hi<0)
    (hdet : N.areaDerivativeMatrix.det=1)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    twistExpression z (N.normalizedCoefficients z) ≠ 0 := by
  apply (N.actual_twist_ne_zero_iff_numerator hdet z he hσ hz hd).mpr
  have h := actualTwistNumerator_mem_of_included n N hm hA hP hzBox hI
  rcases hsign with hpos | hneg
  · exact (lt_of_lt_of_le (Rat.cast_pos.mpr hpos) h.1).ne'
  · exact (lt_of_le_of_lt h.2 (Rat.cast_lt_zero.mpr hneg)).ne

theorem actual_twist_pos (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hzBox : z ∈ Z)
    {I : RationalInterval} (hI : (actualNumeratorBox n c P Z).Included I) (hsign : 0<I.lo)
    (hdet : N.areaDerivativeMatrix.det=1)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    0 < twistExpression z (N.normalizedCoefficients z) := by
  apply (N.actual_twist_pos_iff_numerator hdet z he hσ hz hd).mpr
  exact lt_of_lt_of_le (Rat.cast_pos.mpr hsign)
    (actualTwistNumerator_mem_of_included n N hm hA hP hzBox hI).1

end ABCFlow.KAM.ActualNumeratorBounds

