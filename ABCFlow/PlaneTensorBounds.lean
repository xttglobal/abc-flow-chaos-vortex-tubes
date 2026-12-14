/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PlaneTensorEvaluation
import ABCFlow.KAMCanonicalPacketBounds

/-! Three/four symmetric actual tensor values suffice for interval evaluation
on arbitrary enclosed directions. No polynomial factorial conversion is made. -/
set_option autoImplicit false
namespace ABCFlow.KAM.PlaneTensor
open LocalJet FluxJetBounds CanonicalPacketBounds RationalInterval

def hessianEvalBox (H : Fin 3 → PlaneBox) (U V : PlaneBox) : PlaneBox :=
  addBox (addBox (scaleBox ((U 0).mul (V 0)) (H 0))
    (scaleBox (((U 0).mul (V 1)).add ((U 1).mul (V 0))) (H 1)))
    (scaleBox ((U 1).mul (V 1)) (H 2))

theorem hessianEvalBox_mem {f : Plane → Plane} {x : Plane} (ha : AnalyticAt ℝ f x)
    {H : Fin 3 → PlaneBox} {U V : PlaneBox} {u v : Plane}
    (h00 : Mem (second f x (fluxAxis 0) (fluxAxis 0)) (H 0))
    (h01 : Mem (second f x (fluxAxis 0) (fluxAxis 1)) (H 1))
    (h11 : Mem (second f x (fluxAxis 1) (fluxAxis 1)) (H 2))
    (hu : Mem u U) (hv : Mem v V) : Mem (second f x u v) (hessianEvalBox H U V) := by
  rw [second_evaluation ha]
  exact addBox_mem (addBox_mem (scaleBox_mem (mul_mem (hu 0) (hv 0)) h00)
    (scaleBox_mem (add_mem (mul_mem (hu 0) (hv 1)) (mul_mem (hu 1) (hv 0))) h01))
    (scaleBox_mem (mul_mem (hu 1) (hv 1)) h11)

def cubicEvalBox (K : Fin 4 → PlaneBox) (U V W : PlaneBox) : PlaneBox :=
  let a := ((U 0).mul (V 0)).mul (W 0)
  let b := ((((U 0).mul (V 0)).mul (W 1)).add (((U 0).mul (V 1)).mul (W 0))).add
    (((U 1).mul (V 0)).mul (W 0))
  let c := ((((U 0).mul (V 1)).mul (W 1)).add (((U 1).mul (V 0)).mul (W 1))).add
    (((U 1).mul (V 1)).mul (W 0))
  let d := ((U 1).mul (V 1)).mul (W 1)
  addBox (addBox (addBox (scaleBox a (K 0)) (scaleBox b (K 1))) (scaleBox c (K 2)))
    (scaleBox d (K 3))

theorem cubicEvalBox_mem {f : Plane → Plane} {x : Plane} (ha : AnalyticAt ℝ f x)
    {K : Fin 4 → PlaneBox} {U V W : PlaneBox} {u v w : Plane}
    (h000 : Mem (third f x (fluxAxis 0) (fluxAxis 0) (fluxAxis 0)) (K 0))
    (h001 : Mem (third f x (fluxAxis 0) (fluxAxis 0) (fluxAxis 1)) (K 1))
    (h011 : Mem (third f x (fluxAxis 0) (fluxAxis 1) (fluxAxis 1)) (K 2))
    (h111 : Mem (third f x (fluxAxis 1) (fluxAxis 1) (fluxAxis 1)) (K 3))
    (hu : Mem u U) (hv : Mem v V) (hw : Mem w W) :
    Mem (third f x u v w) (cubicEvalBox K U V W) := by
  rw [third_evaluation ha]
  exact addBox_mem (addBox_mem (addBox_mem
    (scaleBox_mem (mul_mem (mul_mem (hu 0) (hv 0)) (hw 0)) h000)
    (scaleBox_mem (add_mem (add_mem (mul_mem (mul_mem (hu 0) (hv 0)) (hw 1))
      (mul_mem (mul_mem (hu 0) (hv 1)) (hw 0))) (mul_mem (mul_mem (hu 1) (hv 0)) (hw 0))) h001))
    (scaleBox_mem (add_mem (add_mem (mul_mem (mul_mem (hu 0) (hv 1)) (hw 1))
      (mul_mem (mul_mem (hu 1) (hv 0)) (hw 1))) (mul_mem (mul_mem (hu 1) (hv 1)) (hw 0))) h011))
    (scaleBox_mem (mul_mem (mul_mem (hu 1) (hv 1)) (hw 1)) h111)

end ABCFlow.KAM.PlaneTensor

