/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval
import ABCFlow.ScaledFlowJointNormalized

/-! Exact interval evaluation of the normalized joint time-space jets.
The operation order agrees with the raw endpoint converter. The hypotheses
enclose the field and its trigonometric coefficients at one physical point;
no nominal endpoint or variable-time return membership is asserted here. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.ScaledFlowJointInterval

open RationalInterval

abbrev Box := Fin 3 → RationalInterval

def Mem (U : Box) (u : Space) : Prop := ∀ i, u i ∈ U i

def add (U V : Box) : Box := fun i => (U i).add (V i)

def scale (a : RationalInterval) (U : Box) : Box := fun i => a.mul (U i)

theorem add_mem {U V : Box} {u v : Space} (hu : Mem U u) (hv : Mem V v) :
    Mem (add U V) (u + v) := fun i => RationalInterval.add_mem (hu i) (hv i)

theorem scale_mem {A : RationalInterval} {U : Box} {a : ℝ} {u : Space}
    (ha : a ∈ A) (hu : Mem U u) : Mem (scale A U) (a • u) :=
  fun i => RationalInterval.mul_mem ha (hu i)

def sinIndex : Fin 3 → Fin 3 := ![2, 0, 1]
def cosIndex : Fin 3 → Fin 3 := ![1, 2, 0]

def derivative (S C V : Box) : Box := fun i =>
  ((C (sinIndex i)).mul (V (sinIndex i))).add
    (((S (cosIndex i)).mul (V (cosIndex i))).neg)

def secondDerivative (P : RationalInterval) (S C U V : Box) : Box :=
  scale P (fun i =>
    ((((S (sinIndex i)).neg).mul (U (sinIndex i))).mul (V (sinIndex i))).add
      ((((C (cosIndex i)).mul (U (cosIndex i))).mul (V (cosIndex i))).neg))

theorem derivative_mem {S C V : Box} {x v : Space}
    (hS : Mem S (fun i => Real.sin (x i))) (hC : Mem C (fun i => Real.cos (x i)))
    (hv : Mem V v) : Mem (derivative S C V) (jacobian x v) := by
  intro i
  have he : jacobian x v i =
      Real.cos (x (sinIndex i)) * v (sinIndex i) -
        Real.sin (x (cosIndex i)) * v (cosIndex i) := by
    fin_cases i <;> simp [jacobian_apply, sinIndex, cosIndex]
  rw [he]
  simpa only [derivative, sub_eq_add_neg] using
    RationalInterval.add_mem (mul_mem (hC _) (hv _)) (neg_mem (mul_mem (hS _) (hv _)))

theorem secondDerivative_mem {P : RationalInterval} {S C U V : Box}
    {p : ℝ} {x u v : Space} (hp : p ∈ P)
    (hS : Mem S (fun i => Real.sin (x i))) (hC : Mem C (fun i => Real.cos (x i)))
    (hu : Mem U u) (hv : Mem V v) :
    Mem (secondDerivative P S C U V) (p • hessian x u v) := by
  apply scale_mem hp
  intro i
  have he : hessian x u v i =
      -Real.sin (x (sinIndex i)) * u (sinIndex i) * v (sinIndex i) -
        Real.cos (x (cosIndex i)) * u (cosIndex i) * v (cosIndex i) := by
    fin_cases i <;> simp [hessian_apply, sinIndex, cosIndex]
  rw [he]
  simpa only [sub_eq_add_neg] using RationalInterval.add_mem
    (mul_mem (mul_mem (neg_mem (hS _)) (hu _)) (hv _))
    (neg_mem (mul_mem (mul_mem (hC _) (hu _)) (hv _)))

def joint2 (S C F : Box) (A : RationalInterval) (U : Box)
    (B : RationalInterval) (V : Box) : Box :=
  add (add (scale A (derivative S C V)) (scale B (derivative S C U)))
    (scale (A.mul B) (derivative S C F))

def joint3 (P : RationalInterval) (S C F : Box)
    (Cc : RationalInterval) (W : Box) (A : RationalInterval) (U : Box)
    (B : RationalInterval) (V : Box) : Box :=
  let Y := add (scale Cc F) W
  add (add (add (scale Cc (secondDerivative P S C U V))
    (scale A (add (secondDerivative P S C Y V)
      (derivative S C (scale Cc (derivative S C V))))))
    (scale B (add (secondDerivative P S C Y U)
      (derivative S C (scale Cc (derivative S C U))))))
    (scale (A.mul B) (add (secondDerivative P S C Y F)
      (derivative S C (derivative S C Y))))

theorem joint2_mem {S C F U V : Box} {A B : RationalInterval}
    {x f u v : Space} {a b : ℝ}
    (hS : Mem S (fun i => Real.sin (x i))) (hC : Mem C (fun i => Real.cos (x i)))
    (hf : Mem F f) (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (joint2 S C F A U B V)
      (a • jacobian x v + b • jacobian x u + (a*b) • jacobian x f) :=
  add_mem (add_mem (scale_mem ha (derivative_mem hS hC hv))
    (scale_mem hb (derivative_mem hS hC hu)))
    (scale_mem (mul_mem ha hb) (derivative_mem hS hC hf))

theorem joint3_mem {P A B Cc : RationalInterval} {S C F U V W : Box}
    {p a b c : ℝ} {x f u v w : Space} (hp : p ∈ P)
    (hS : Mem S (fun i => Real.sin (x i))) (hC : Mem C (fun i => Real.cos (x i)))
    (hf : Mem F f) (hc : c ∈ Cc) (hw : Mem W w)
    (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (joint3 P S C F Cc W A U B V)
      (let D := jacobian x
       let E := fun q r : Space => p • hessian x q r
       let Y := c • f + w
       c • E u v + a • (E Y v + D (c • D v)) +
         b • (E Y u + D (c • D u)) + (a*b) • (E Y f + D (D Y))) := by
  have hY := add_mem (scale_mem hc hf) hw
  exact add_mem (add_mem (add_mem
    (scale_mem hc (secondDerivative_mem hp hS hC hu hv))
    (scale_mem ha (add_mem (secondDerivative_mem hp hS hC hY hv)
      (derivative_mem hS hC (scale_mem hc (derivative_mem hS hC hv))))))
    (scale_mem hb (add_mem (secondDerivative_mem hp hS hC hY hu)
      (derivative_mem hS hC (scale_mem hc (derivative_mem hS hC hu))))))
    (scale_mem (mul_mem ha hb) (add_mem (secondDerivative_mem hp hS hC hY hf)
      (derivative_mem hS hC (derivative_mem hS hC hY))))

theorem scaledFlow_second_mem {S C F U V : Box} {A B : RationalInterval}
    (x : Space) {u v : Space} {a b : ℝ}
    (hS : Mem S (fun i => Real.sin ((Real.pi • x) i)))
    (hC : Mem C (fun i => Real.cos ((Real.pi • x) i)))
    (hf : Mem F (scaledField x))
    (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (joint2 S C F A U B V)
      (iteratedFDeriv ℝ 2 (fun q : ℝ × Space => scaledFlow q.1 q.2) (0,x)
        ![(a,u),(b,v)]) := by
  rw [scaledFlow_joint_second_zero]
  exact joint2_mem hS hC hf ha hu hb hv

theorem scaledFlow_third_mem {P A B Cc : RationalInterval} {S C F U V W : Box}
    (x : Space) {u v w : Space} {a b c : ℝ} (hp : Real.pi ∈ P)
    (hS : Mem S (fun i => Real.sin ((Real.pi • x) i)))
    (hC : Mem C (fun i => Real.cos ((Real.pi • x) i)))
    (hf : Mem F (scaledField x)) (hc : c ∈ Cc) (hw : Mem W w)
    (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (joint3 P S C F Cc W A U B V)
      (iteratedFDeriv ℝ 3 (fun q : ℝ × Space => scaledFlow q.1 q.2) (0,x)
        ![(c,w),(a,u),(b,v)]) := by
  rw [scaledFlow_joint_third_zero]
  exact joint3_mem hp hS hC hf hc hw ha hu hb hv

end ABCFlow.ScaledFlowJointInterval

