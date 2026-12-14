/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMQuarterDerivative
import ABCFlow.KAMCoreIPhysicalOrbit

/-! Exact historical hyperbolic-orbit shooting geometry. All maps and
derivatives below are those of the actual equal-parameter ABC flow. Numerical
existence, isolation and multiplier bounds are separate obligations. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicOrbit
open Set

def winding : Fin 3 → ℤ := ![-1,1,1]
def start (a : ℝ) : Space := ![1/4,a,1/2-a]
def physicalStart (a : ℝ) : Space := Real.pi • start a
def reversor (b : Bool) (x : Space) : Space :=
  if b then ![-3/2-x 0,5/2-x 2,5/2-x 1]
  else ![1/2-x 0,1/2-x 2,1/2-x 1]
def linear : Space →L[ℝ] Space := ContinuousLinearMap.pi
  ![-ContinuousLinearMap.proj 0,-ContinuousLinearMap.proj 2,-ContinuousLinearMap.proj 1]
def reverseVelocity (v : Space) : Space := ![v 0,v 2,v 1]

@[simp] theorem linear_apply (v : Space) : linear v = ![-v 0,-v 2,-v 1] := by
  ext i; fin_cases i <;> simp [linear]

theorem linear_involutive (v : Space) : linear (linear v)=v := by
  ext i; fin_cases i <;> simp

theorem translated (x : Space) : reversor true x=reversor false x+scaledDeck winding := by
  ext i; fin_cases i <;> simp [reversor,scaledDeck,winding] <;> ring

theorem involutive (b : Bool) (x : Space) : reversor b (reversor b x)=x := by
  cases b <;> ext i <;> fin_cases i <;> simp [reversor]

theorem field_reversor (b : Bool) (x : Space) :
    scaledField (reversor b x)=reverseVelocity (scaledField x) := by
  have hs : Real.sin (Real.pi * (1/2)) = 1 := by
    convert Real.sin_pi_div_two using 1 <;> congr 1 <;> ring
  have hc : Real.cos (Real.pi * (1/2)) = 0 := by
    convert Real.cos_pi_div_two using 1 <;> congr 1 <;> ring
  have h : scaledField (reversor false x)=reverseVelocity (scaledField x) := by
    ext i
    fin_cases i <;>
      simp [reversor,reverseVelocity,scaledField,field,smul_eq_mul,mul_sub,
        Real.sin_sub,Real.cos_sub] <;> ring_nf <;>
      simp only [hs,hc,one_mul,zero_mul,add_zero,sub_zero]
  cases b
  · exact h
  · rw [translated,scaledField_deck]; exact h

theorem reversor_hasFDerivAt (b : Bool) (x : Space) :
    HasFDerivAt (reversor b) linear x := by
  apply hasFDerivAt_pi.mpr
  intro i
  cases b <;> fin_cases i <;>
    simp only [reversor,Bool.false_eq_true,if_false,if_true]
  · simpa [linear] using (hasFDerivAt_apply 0 x).const_sub (1/2 : ℝ)
  · simpa [linear] using (hasFDerivAt_apply 2 x).const_sub (1/2 : ℝ)
  · simpa [linear] using (hasFDerivAt_apply 1 x).const_sub (1/2 : ℝ)
  · simpa [linear] using (hasFDerivAt_apply 0 x).const_sub (-3/2)
  · simpa [linear] using (hasFDerivAt_apply 2 x).const_sub (5/2)
  · simpa [linear] using (hasFDerivAt_apply 1 x).const_sub (5/2)

theorem flow_reversor (b : Bool) (t : ℝ) (x : Space) :
    scaledFlow t (reversor b x)=reversor b (scaledFlow (-t) x) := by
  have h : (fun s => reversor b (scaledFlow (-s) x))=
      fun s => scaledFlow s (reversor b x) := by
    apply scaledFlow_unique
    · intro s
      have hd : HasDerivAt (fun u => scaledFlow (-u) x)
          (-scaledField (scaledFlow (-s) x)) s := by
        have hn : HasDerivAt (fun u : ℝ => -u) (-1) s := by
          convert! (hasDerivAt_id s).neg using 1
        simpa only [Function.comp_def,neg_one_smul] using!
          (scaledFlow_hasDerivAt x (-s)).scomp s hn
      have hh := (reversor_hasFDerivAt b _).comp_hasDerivAt s hd
      rw [field_reversor]
      convert! hh using 1
      ext i; fin_cases i <;> simp [reverseVelocity]
    · simp [scaledFlow_zero]
  exact (congrFun h t).symm

theorem start_fixed (a : ℝ) : reversor false (start a)=start a := by
  ext i; fin_cases i <;> simp [reversor,start] <;> ring

theorem target_fixed_iff (x : Space) :
    reversor true x=x ↔ x 0 = -3/4 ∧ x 1+x 2=5/2 := by
  constructor
  · intro h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [reversor,if_true,Matrix.cons_val_zero,Matrix.cons_val_one] at h0 h1
    constructor <;> linarith
  · rintro ⟨h0,h1⟩
    ext i
    fin_cases i <;> simp [reversor] <;> linarith

theorem closes_of_half_hit (a t : ℝ)
    (hx : scaledFlow t (start a) 0 = -3/4)
    (hyz : scaledFlow t (start a) 1+scaledFlow t (start a) 2=5/2) :
    scaledFlow (2*t) (start a)=start a+scaledDeck winding := by
  have hq := (target_fixed_iff _).mpr ⟨hx,hyz⟩
  calc
    scaledFlow (2*t) (start a) = scaledFlow t (scaledFlow t (start a)) := by
      rw [← scaledFlow_add]; congr 1; ring
    _ = scaledFlow t (reversor true (scaledFlow t (start a))) := by rw [hq]
    _ = reversor true (scaledFlow (-t) (scaledFlow t (start a))) := flow_reversor _ _ _
    _ = reversor true (start a) := by rw [← scaledFlow_add]; simp
    _ = start a+scaledDeck winding := by rw [translated,start_fixed]

theorem physical_closes (a t : ℝ)
    (hx : scaledFlow t (start a) 0 = -3/4)
    (hyz : scaledFlow t (start a) 1+scaledFlow t (start a) 2=5/2) :
    coverFlow (2*t) (physicalStart a)=physicalStart a+deck winding := by
  have h := congrArg (fun y : Space => Real.pi • y) (closes_of_half_hit a t hx hyz)
  simpa only [physicalStart,pi_smul_scaledFlow,smul_add,pi_smul_scaledDeck] using h

theorem least_period_of_half_hit (a t : ℝ) (ht : 0<t)
    (hx : scaledFlow t (start a) 0 = -3/4)
    (hyz : scaledFlow t (start a) 1+scaledFlow t (start a) 2=5/2) :
    IsLeast {s : ℝ | 0<s ∧ torusFlow s (project (physicalStart a))=
      project (physicalStart a)} (2*t) := by
  have hp : 0<2*t := by positivity
  have hc := physical_closes a t hx hyz
  have hn := torus_nonstationary_of_unit_deck hp hc 1 (by simp [winding])
  exact CoverDrift.least_period_of_unit_deck_coordinate hp hc hn 1 (by simp [winding])

theorem derivative_reversor (b : Bool) (t : ℝ) (x : Space) :
    scaledSpatialDerivative t (reversor b x)=
      (linear.comp (scaledSpatialDerivative (-t) x)).comp linear := by
  have hl := (scaledFlow_hasFDerivAt_spatial t (reversor b x)).comp x
    (reversor_hasFDerivAt b x)
  have hr := (reversor_hasFDerivAt b (scaledFlow (-t) x)).comp x
    (scaledFlow_hasFDerivAt_spatial (-t) x)
  have he : scaledFlow t ∘ reversor b=reversor b ∘ scaledFlow (-t) :=
    funext (flow_reversor b t)
  rw [he] at hl
  have hd := hl.unique hr
  apply ContinuousLinearMap.ext
  intro v
  have hv := congrArg (fun L : Space →L[ℝ] Space => L (linear v)) hd
  simpa only [ContinuousLinearMap.comp_apply,linear_involutive] using hv

theorem actual_monodromy (a t : ℝ)
    (hx : scaledFlow t (start a) 0 = -3/4)
    (hyz : scaledFlow t (start a) 1+scaledFlow t (start a) 2=5/2) :
    scaledSpatialDerivative (2*t) (start a)=
      ((linear.comp (scaledSpatialDerivative (-t) (scaledFlow t (start a)))).comp linear).comp
        (scaledSpatialDerivative t (start a)) := by
  have hq := (target_fixed_iff _).mpr ⟨hx,hyz⟩
  have hd := derivative_reversor true t (scaledFlow t (start a))
  rw [hq] at hd
  rw [show 2*t=t+t by ring,scaledSpatialDerivative_add,hd]

end ABCFlow.HyperbolicOrbit
