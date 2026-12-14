/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledTwistNumerator
import ABCFlow.RationalComplexBox

/-! Rational bounds on a polynomial scalar, with no spectral assumptions.
Norm-square lower endpoints are clamped at zero using actual nonnegativity. -/
set_option autoImplicit false
namespace ABCFlow.NormalForm
open RationalComplexBox

def scaledTwistNumeratorBox (S : RationalInterval) (Z A C D : RationalComplexBox) : RationalInterval :=
  let Z3 := (Z.mul Z).mul Z
  let G1 := (Z.add (realPoint (-1))).normSqFloor 0
  let G3 := (Z3.add (realPoint (-1))).normSqFloor 0
  (((S.mul G1).mul G3).mul (Z.conj.mul D).im).add
    ((((RationalInterval.point 6).mul Z.im).mul G3).mul (A.normSqFloor 0)).neg |>.add
    ((((RationalInterval.point 2).mul Z3.im).mul G1).mul (C.normSqFloor 0)).neg

theorem scaledTwistNumeratorBox_mem {S : RationalInterval} {Z A C D : RationalComplexBox}
    {σ : ℝ} {z a c d : ℂ} (hσ : σ ∈ S) (hz : z ∈ Z)
    (ha : a ∈ A) (hc : c ∈ C) (hd : d ∈ D) :
    scaledTwistNumerator σ z a c d ∈ scaledTwistNumeratorBox S Z A C D := by
  have hz3 : z^3 ∈ (Z.mul Z).mul Z := by
    simpa only [pow_succ,pow_zero,one_mul] using mul_mem (mul_mem hz hz) hz
  have hz1 : z-1 ∈ Z.add (realPoint (-1)) := by
    simpa [sub_eq_add_neg] using add_mem hz (realPoint_mem (-1))
  have hz31 : z^3-1 ∈ ((Z.mul Z).mul Z).add (realPoint (-1)) := by
    simpa [sub_eq_add_neg] using add_mem hz3 (realPoint_mem (-1))
  have hg1 := normSqFloor_mem (q:=0) hz1 (by simpa using Complex.normSq_nonneg (z-1))
  have hg3 := normSqFloor_mem (q:=0) hz31 (by simpa using Complex.normSq_nonneg (z^3-1))
  have hna := normSqFloor_mem (q:=0) ha (by simpa using Complex.normSq_nonneg a)
  have hnc := normSqFloor_mem (q:=0) hc (by simpa using Complex.normSq_nonneg c)
  have h6 : (6:ℝ) ∈ RationalInterval.point 6 := by simpa using RationalInterval.mem_point 6
  have h2 : (2:ℝ) ∈ RationalInterval.point 2 := by simpa using RationalInterval.mem_point 2
  simpa only [scaledTwistNumerator,scaledTwistNumeratorBox,sub_eq_add_neg] using
    RationalInterval.add_mem
      (RationalInterval.add_mem
        (RationalInterval.mul_mem (RationalInterval.mul_mem (RationalInterval.mul_mem hσ hg1) hg3)
          (mul_mem (conj_mem hz) hd).2)
        (RationalInterval.neg_mem (RationalInterval.mul_mem
          (RationalInterval.mul_mem (RationalInterval.mul_mem h6 hz.2) hg3) hna)))
      (RationalInterval.neg_mem (RationalInterval.mul_mem
        (RationalInterval.mul_mem (RationalInterval.mul_mem h2 hz3.2) hg1) hnc))

end ABCFlow.NormalForm

