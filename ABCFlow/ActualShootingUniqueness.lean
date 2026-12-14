/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowJointJet3
import ABCFlow.KAMCoreIIReturnTrace
import ABCFlow.KAMCoreIIFrameTrace
import Mathlib.Analysis.Calculus.MeanValue

/-! Uniqueness of actual closing trajectories on a convex source/time box.
Time is parametrised by pi times the third coordinate, cancelling all pi
factors in the shooting derivative. No implicit return map is assumed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.ActualShootingUniqueness
open KAM Set

def plane (x : Space) : Plane := ![x 0,x 1]
def source (x : Space) : Space := Real.pi • chart .ii (plane x)
def time (x : Space) : ℝ := Real.pi*x 2
def shooting (x : Space) : Space := Real.pi⁻¹ •
  (coverFlow (time x) (source x)-source x-deck (winding .ii))

def coord (i : Fin 3) : Space →L[ℝ] ℝ := ContinuousLinearMap.proj i
def chartLinear : Space →L[ℝ] Space := ContinuousLinearMap.pi fun i =>
  ![coord 0+coord 1,-coord 0,coord 1] i

theorem source_hasFDerivAt (x : Space) :
    HasFDerivAt source (Real.pi • chartLinear) x := by
  have h := ((Real.pi • chartLinear).hasFDerivAt (x := x)).add_const
    (Real.pi • base .ii)
  convert! h using 1
  funext y
  ext i
  fin_cases i <;> simp [source,plane,chart_ii,chartLinear,coord,base,sectionC] <;> ring

theorem time_hasFDerivAt (x : Space) :
    HasFDerivAt time (Real.pi • coord 2) x := by
  convert! ((Real.pi • coord 2).hasFDerivAt (x := x)) using 1

theorem shooting_differentiable (x : Space) : DifferentiableAt ℝ shooting x := by
  exact (((coverFlow_hasStrictFDerivAt_joint (time x,source x)).hasFDerivAt.comp x
    ((time_hasFDerivAt x).prodMk (source_hasFDerivAt x))).sub
    (source_hasFDerivAt x)).sub_const (deck (winding .ii)) |>.const_smul Real.pi⁻¹
      |>.differentiableAt

theorem shooting_fderiv (x h : Space) :
    fderiv ℝ shooting x h = h 2 • field (coverFlow (time x) (source x)) +
      flowDerivative (time x) (source x) (chartLinear h)-chartLinear h := by
  have hd := ((((coverFlow_hasStrictFDerivAt_joint (time x,source x)).hasFDerivAt.comp x
    ((time_hasFDerivAt x).prodMk (source_hasFDerivAt x))).sub
    (source_hasFDerivAt x)).sub_const (deck (winding .ii))).const_smul Real.pi⁻¹
  change HasFDerivAt shooting _ x at hd
  rw [hd.fderiv]
  simp only [ContinuousLinearMap.smul_apply,ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.comp_apply,ContinuousLinearMap.coprod_apply,
    ContinuousLinearMap.prod_apply,coord,ContinuousLinearMap.proj_apply,
    ContinuousLinearMap.toSpanSingleton_apply,smul_eq_mul,map_smul,
    smul_sub,smul_add,smul_smul]
  simp only [← mul_assoc,inv_mul_cancel₀ Real.pi_ne_zero,one_mul,one_smul,flowDerivative]

theorem shooting_columns (x : Space) (j : Fin 3) :
    fderiv ℝ shooting x (Pi.single j 1) =
      ![flowDerivative (time x) (source x) (e₁ .ii)-e₁ .ii,
        flowDerivative (time x) (source x) (e₂ .ii)-e₂ .ii,
        field (coverFlow (time x) (source x))] j := by
  rw [shooting_fderiv]
  have he (j : Fin 3) : chartLinear (Pi.single j 1) = ![e₁ .ii,e₂ .ii,0] j := by
    ext i
    fin_cases j <;> fin_cases i <;> norm_num [chartLinear,coord,e₁,e₂,Pi.single_apply]
  rw [he]
  fin_cases j <;> simp [Pi.single_apply]

def rowTimeBox (a : RationalVector) (B : Fin 3 → RationalVector)
    (C : JetChecker.Box) (δ : ℚ) : RationalInterval :=
  (KAMCoreIIFrameTrace.projection (fun i => RationalInterval.point (a i)) B C).pad
    (rowMagnitude a * variationalTimePad δ (frameBox B C))

theorem row_time_mem (a : RationalVector) (B : Fin 3 → RationalVector)
    {C : JetChecker.Box} (x u : Space) {s t : ℝ} {δ : ℚ}
    (hu : FrameMem B C (flowDerivative s x u)) (hδ : 0 ≤ δ) (hsmall : δ < 1/2)
    (ht : |t-s| ≤ (δ : ℝ)) :
    rationalRow a (flowDerivative t x u) ∈ rowTimeBox a B C δ := by
  have hm := KAMCoreIIFrameTrace.projection_mem (rationalVector a)
    (fun i => RationalInterval.mem_point (a i)) B hu
  have he := KAMCoreIIFrameTrace.dot_error_le (rationalVector a)
    (fun i => RationalInterval.mem_point (a i))
    (flowDerivative t x u) (flowDerivative s x u)
    (KAMCoreIIFrameTrace.time_error_le x u hδ hsmall ht hu.world_mem)
  have hh := RationalInterval.pad_mem hm he
  simpa [rowTimeBox,KAMCoreIIFrameTrace.coefficientMagnitude,
    TrigInterval.magnitude,RationalInterval.point,rowMagnitude,
    KAMCoreIIFrameTrace.dot,rationalVector,rationalRow_apply] using hh

def preconditioner (C : Fin 3 → RationalVector) : Space →L[ℝ] Space :=
  ContinuousLinearMap.pi fun i => rationalRow (C i)
def newton (C : Fin 3 → RationalVector) (x : Space) : Space :=
  x-preconditioner C (shooting x)

theorem newton_hasFDerivAt (C : Fin 3 → RationalVector) (x : Space) :
    HasFDerivAt (newton C)
      (ContinuousLinearMap.id ℝ Space-(preconditioner C).comp (fderiv ℝ shooting x)) x :=
  (hasFDerivAt_id x).sub ((preconditioner C).hasFDerivAt.comp x
    (shooting_differentiable x).hasFDerivAt)

theorem matrix_norm_le (L : Space →L[ℝ] Space) (b : Fin 3 → Fin 3 → ℝ) (q : ℝ)
    (hq : 0 ≤ q) (hb : ∀ i j, |L (Pi.single j 1) i| ≤ b i j)
    (hs : ∀ i, ∑ j, b i j ≤ q) : ‖L‖ ≤ q := by
  apply L.opNorm_le_bound hq
  intro v
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg hq (norm_nonneg v))).mpr
  intro i
  have he : v = ∑ j : Fin 3, v j • Pi.single j (1 : ℝ) := by
    ext k
    simp [Finset.sum_apply,Pi.smul_apply,Pi.single_apply]
  have hv : L v i = ∑ j : Fin 3, v j * L (Pi.single j 1) i := by
    conv_lhs => rw [he]
    simp only [map_sum,map_smul,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  rw [Real.norm_eq_abs,hv]
  calc
    _ ≤ ∑ j, |v j * L (Pi.single j 1) i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, ‖v‖ * b i j := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      exact mul_le_mul (norm_le_pi_norm v j) (hb i j) (abs_nonneg _)
        (norm_nonneg v)
    _ = ‖v‖ * ∑ j, b i j := (Finset.mul_sum _ _ _).symm
    _ ≤ q * ‖v‖ := by nlinarith [hs i,norm_nonneg v]

theorem closing_unique (C : Fin 3 → RationalVector) (S : Set Space)
    (hS : Convex ℝ S) (q : ℝ) (hq : 0 ≤ q) (hq1 : q < 1)
    (bound : ∀ x ∈ S,
      ‖ContinuousLinearMap.id ℝ Space-(preconditioner C).comp (fderiv ℝ shooting x)‖ ≤ q)
    {x y : Space} (hx : x ∈ S) (hy : y ∈ S)
    (hxc : shooting x=0) (hyc : shooting y=0) : x=y := by
  have h := hS.norm_image_sub_le_of_norm_hasFDerivWithin_le
    (fun x _ => (newton_hasFDerivAt C x).hasFDerivWithinAt) bound hx hy
  simp only [newton,hxc,hyc,map_zero,sub_zero] at h
  have hz : ‖y-x‖=0 := by nlinarith [norm_nonneg (y-x)]
  exact (sub_eq_zero.mp (norm_eq_zero.mp hz)).symm

end ABCFlow.ActualShootingUniqueness
