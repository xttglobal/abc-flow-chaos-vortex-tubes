/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMActualNumeratorBounds

/-! Generic shared-flux numerator arithmetic.

The block from plane through evaluate is generic interval arithmetic with one
shared flux context. Concrete packets, compact flux data, spectral data, JSON
and IO are not part of this module. The materialization identities are
elementary extensional equalities.

A semantic bridge must use mkContext c G and actual memberships at the same
core, not unrelated FluxContext fields. No membership or sign is asserted here.
-/
set_option autoImplicit false
set_option maxRecDepth 65536

namespace ABCFlow.KAM.SharedNumeratorCore
open RationalInterval FluxJetBounds CanonicalPacketBounds

/-- Materialize both coordinates before the returned function is reused. -/
def plane (V : PlaneBox) : PlaneBox :=
  let a := V 0
  let b := V 1
  ![a,b]
def planes2 (V : Fin 2 → PlaneBox) : Fin 2 → PlaneBox :=
  let a := plane (V 0)
  let b := plane (V 1)
  ![a,b]
def planes3 (V : Fin 3 → PlaneBox) : Fin 3 → PlaneBox :=
  let a := plane (V 0)
  let b := plane (V 1)
  let c := plane (V 2)
  ![a,b,c]
def planes4 (V : Fin 4 → PlaneBox) : Fin 4 → PlaneBox :=
  let a := plane (V 0)
  let b := plane (V 1)
  let c := plane (V 2)
  let d := plane (V 3)
  ![a,b,c,d]

structure FluxContext where
  G : Fin 6 → RationalInterval
  rho : RationalInterval
  r : RationalInterval
  r2 : RationalInterval
  r3 : RationalInterval
  hCorrections : Fin 2 → RationalInterval
  kCorrections : Fin 3 → RationalInterval

def mkContext (c : Core) (flux : Fin 6 → RationalInterval) : FluxContext :=
  let g0 := flux 0; let g1 := flux 1; let g2 := flux 2
  let g3 := flux 3; let g4 := flux 4; let g5 := flux 5
  let G := ![g0,g1,g2,g3,g4,g5]
  let rho : RationalInterval := ⟨max (densityFloor c) g0.lo,g0.hi⟩
  let r := rho.positiveReciprocal
  let r2 := r.pow 2
  let r3 := r.pow 3
  let h := ![g1.mul r2,g2.mul r]
  let k := ![g3.mul r3,g4.mul r2,g5.mul r]
  ⟨G,rho,r,r2,r3,h,k⟩

-- Literal operation order from FluxJetBounds.secondBox and thirdBox.
def secondBox (C : FluxContext) (U V : PlaneBox) : PlaneBox :=
  let G := C.G
  ![(((G 1).mul (U 0)).mul (V 0)).add
    ((G 2).mul (((U 0).mul (V 1)).add ((U 1).mul (V 0)))),point 0]
def thirdBox (C : FluxContext) (W U V : PlaneBox) : PlaneBox :=
  let G := C.G
  ![(((((G 3).mul (W 0)).mul (U 0)).mul (V 0)).add
    ((G 4).mul (((((W 0).mul (U 0)).mul (V 1)).add
      (((W 0).mul (U 1)).mul (V 0))).add (((W 1).mul (U 0)).mul (V 0))))).add
    ((G 5).mul (((((W 0).mul (U 1)).mul (V 1)).add
      (((W 1).mul (U 0)).mul (V 1))).add (((W 1).mul (U 1)).mul (V 0)))),point 0]

structure CanonicalJet where
  A : Fin 2 → PlaneBox
  H : Fin 3 → PlaneBox
  K : Fin 4 → PlaneBox

/-- CanonicalPacketBounds / CanonicalAreaBounds arithmetic with shared flux.
All vector-valued intermediates are materialized once; no algebraic reassociation.
-/
def canonical (C : FluxContext) (raw : Packet) : CanonicalJet :=
  let P : Packet := ⟨planes2 raw.A,planes3 raw.H,planes4 raw.K⟩
  let A := planes2 ![![(P.A 0) 0,C.r.mul ((P.A 0) 1)],
    ![C.rho.mul ((P.A 1) 0),(P.A 1) 1]]
  let V := planes2 ![scaleBox C.r (P.A 0),P.A 1]
  let IH := planes3 ![scaleBox C.r2 (P.H 0),scaleBox C.r (P.H 1),P.H 2]
  let TH := planes3 ![![C.r.mul ((P.H 0) 0),C.r2.mul ((P.H 0) 1)],
    ![(P.H 1) 0,C.r.mul ((P.H 1) 1)],
    ![C.rho.mul ((P.H 2) 0),(P.H 2) 1]]
  let TK := planes4 ![![C.r2.mul ((P.K 0) 0),C.r3.mul ((P.K 0) 1)],
    ![C.r.mul ((P.K 1) 0),C.r2.mul ((P.K 1) 1)],
    ![(P.K 2) 0,C.r.mul ((P.K 2) 1)],
    ![C.rho.mul ((P.K 3) 0),(P.K 3) 1]]
  let e := C.hCorrections
  let j := C.kCorrections
  let L := A 0
  let H := planes3 ![
    subBox (addBox (secondBox C (V 0) (V 0)) (TH 0)) (scaleBox (e 0) L),
    subBox (addBox (secondBox C (V 0) (V 1)) (TH 1)) (scaleBox (e 1) L),
    addBox (secondBox C (V 1) (V 1)) (TH 2)]
  let E00 := plane (secondBox C (IH 0) (V 0))
  let E01 := plane (secondBox C (IH 0) (V 1))
  let E10 := plane (secondBox C (IH 1) (V 0))
  let E11 := plane (secondBox C (IH 1) (V 1))
  let E20 := plane (secondBox C (IH 2) (V 0))
  let E21 := plane (secondBox C (IH 2) (V 1))
  let J000 := plane (thirdBox C (V 0) (V 0) (V 0))
  let J001 := plane (thirdBox C (V 0) (V 0) (V 1))
  let J011 := plane (thirdBox C (V 0) (V 1) (V 1))
  let J111 := plane (thirdBox C (V 1) (V 1) (V 1))
  let K := planes4 ![
    subBox (subBox (addBox (addBox J000 (scaleBox (point 3) E00)) (TK 0))
      (scaleBox ((point 3).mul (e 0)) (H 0))) (scaleBox (j 0) L),
    subBox (subBox (subBox
      (addBox (addBox (addBox J001 E01) (scaleBox (point 2) E10)) (TK 1))
      (scaleBox (e 0) (H 1))) (scaleBox ((point 2).mul (e 1)) (H 0))) (scaleBox (j 1) L),
    subBox (subBox
      (addBox (addBox (addBox J011 (scaleBox (point 2) E11)) E20) (TK 2))
      (scaleBox ((point 2).mul (e 1)) (H 1))) (scaleBox (j 2) L),
    addBox (addBox J111 (scaleBox (point 3) E21)) (TK 3)]
  ⟨A,H,K⟩

structure Evaluation where
  jet : CanonicalJet
  hContractions : Fin 3 → RationalComplexBox
  kContractions : Fin 4 → RationalComplexBox
  inputs : Fin 3 → RationalComplexBox
  sigma : RationalInterval
  g1 : RationalInterval
  g3 : RationalInterval
  signedTerms : Fin 3 → RationalInterval
  numerator : RationalInterval

def finish (J : CanonicalJet) (Z : RationalComplexBox) : Evaluation :=
  let B := J.A 1 0
  let D := J.A 1 1
  let p := plane (UnnormalizedInputBounds.pBox Z)
  let q := plane (UnnormalizedInputBounds.qBox B D Z)
  let h0 := UnnormalizedInputBounds.coordBox B D Z (plane (PlaneTensor.hessianEvalBox J.H p p))
  let h1 := UnnormalizedInputBounds.coordBox B D Z (plane (PlaneTensor.hessianEvalBox J.H p q))
  let h2 := UnnormalizedInputBounds.coordBox B D Z (plane (PlaneTensor.hessianEvalBox J.H q q))
  let k0 := UnnormalizedInputBounds.coordBox B D Z (plane (PlaneTensor.cubicEvalBox J.K p p p))
  let k1 := UnnormalizedInputBounds.coordBox B D Z (plane (PlaneTensor.cubicEvalBox J.K p p q))
  let k2 := UnnormalizedInputBounds.coordBox B D Z (plane (PlaneTensor.cubicEvalBox J.K p q q))
  let k3 := UnnormalizedInputBounds.coordBox B D Z (plane (PlaneTensor.cubicEvalBox J.K q q q))
  let HC := ![h0,h1,h2]
  let KC := ![k0,k1,k2,k3]
  let inputs := UnnormalizedInputBounds.assemble HC KC
  let a := inputs 0; let c := inputs 1; let d := inputs 2
  let sigma := B.neg.mul Z.im
  let Z3 := (Z.mul Z).mul Z
  let g1 := (Z.add (NormalForm.realPoint (-1))).normSqFloor 0
  let g3 := (Z3.add (NormalForm.realPoint (-1))).normSqFloor 0
  let t0 := ((sigma.mul g1).mul g3).mul (Z.conj.mul d).im
  let t1 := ((((point 6).mul Z.im).mul g3).mul (a.normSqFloor 0)).neg
  let t2 := ((((point 2).mul Z3.im).mul g1).mul (c.normSqFloor 0)).neg
  let result := NormalForm.scaledTwistNumeratorBox sigma Z a c d
  ⟨J,HC,KC,![a,c,d],sigma,g1,g3,![t0,t1,t2],result⟩

def evaluate (C : FluxContext) (P : Packet) (Z : RationalComplexBox) : Evaluation :=
  finish (canonical C P) Z

@[simp] theorem plane_eq (V : PlaneBox) : plane V = V := by
  funext i
  fin_cases i <;> rfl

@[simp] theorem planes2_eq (V : Fin 2 → PlaneBox) : planes2 V = V := by
  funext i j
  fin_cases i <;> fin_cases j <;> rfl

@[simp] theorem planes3_eq (V : Fin 3 → PlaneBox) : planes3 V = V := by
  funext i j
  fin_cases i <;> fin_cases j <;> rfl

@[simp] theorem planes4_eq (V : Fin 4 → PlaneBox) : planes4 V = V := by
  funext i j
  fin_cases i <;> fin_cases j <;> rfl

end ABCFlow.KAM.SharedNumeratorCore

