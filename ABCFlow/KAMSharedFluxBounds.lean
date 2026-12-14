/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSharedNumeratorCore

/-! Canonical memberships to the actual shared numerator.

This small downstream bridge accepts canonical jet memberships and reuses the
existing tensor, coordinate, coefficient-assembly and numerator theorems.
No numerical memberships or spectral assumptions are fabricated here. -/
set_option autoImplicit false
namespace ABCFlow.KAM.SharedFluxBounds
open LocalJet OrientedEllipticBasis NormalForm FluxJetBounds
open CanonicalPacketBounds UnnormalizedInputBounds PlaneTensor
variable {c : Core} {m : Plane} {T : ℝ}

def hBoxes (A : Fin 2 → PlaneBox) (H : Fin 3 → PlaneBox)
    (Z : RationalComplexBox) : Fin 3 → RationalComplexBox :=
  let B := A 1 0; let D := A 1 1
  let p := pBox Z; let q := qBox B D Z
  ![coordBox B D Z (hessianEvalBox H p p),
    coordBox B D Z (hessianEvalBox H p q),
    coordBox B D Z (hessianEvalBox H q q)]

def kBoxes (A : Fin 2 → PlaneBox) (K : Fin 4 → PlaneBox)
    (Z : RationalComplexBox) : Fin 4 → RationalComplexBox :=
  let B := A 1 0; let D := A 1 1
  let p := pBox Z; let q := qBox B D Z
  ![coordBox B D Z (cubicEvalBox K p p p),
    coordBox B D Z (cubicEvalBox K p p q),
    coordBox B D Z (cubicEvalBox K p q q),
    coordBox B D Z (cubicEvalBox K q q q)]

def inputs (A : Fin 2 → PlaneBox) (H : Fin 3 → PlaneBox)
    (K : Fin 4 → PlaneBox) (Z : RationalComplexBox) : Fin 3 → RationalComplexBox :=
  assemble (hBoxes A H Z) (kBoxes A K Z)

def numeratorBox (A : Fin 2 → PlaneBox) (H : Fin 3 → PlaneBox)
    (K : Fin 4 → PlaneBox) (Z : RationalComplexBox) : RationalInterval :=
  let I := inputs A H K Z
  scaledTwistNumeratorBox ((A 1 0).neg.mul Z.im) Z (I 0) (I 1) (I 2)

theorem finish_numerator_eq (J : SharedNumeratorCore.CanonicalJet)
    (Z : RationalComplexBox) :
    (SharedNumeratorCore.finish J Z).numerator = numeratorBox J.A J.H J.K Z := by
  simp only [SharedNumeratorCore.finish, SharedNumeratorCore.plane_eq,
    numeratorBox, inputs, hBoxes, kBoxes]

theorem matrix_mem_of_canonical (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (ha : AnalyticAt ℝ N.returnMap m)
    {A : Fin 2 → PlaneBox}
    (hA : ∀ j, Mem (N.canonicalLinear j) (A j)) (i j : Fin 2) :
    N.areaDerivativeMatrix i j ∈ A j i := by
  have hl : Mem (fderiv ℝ N.areaReturn (straighten c (m 0) m) (fluxAxis j)) (A j) := by
    rw [N.area_linear_canonical hm ha]
    exact hA j
  simpa only [AnalyticAreaReturnNeighborhood.areaDerivativeMatrix,
    LinearMap.toMatrix'_apply, ContinuousLinearMap.coe_coe, fluxAxis] using hl i

theorem inputs_mem_of_canonical (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (ha : AnalyticAt ℝ N.returnMap m)
    {A : Fin 2 → PlaneBox} {H : Fin 3 → PlaneBox} {K : Fin 4 → PlaneBox}
    (hA : ∀ j, Mem (N.canonicalLinear j) (A j))
    (hH : ∀ j, Mem (N.canonicalHessian j) (H j))
    (hK : ∀ j, Mem (N.canonicalCubic j) (K j))
    {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z) (j : Fin 3) :
    N.unnormalizedTwistInputs z j ∈ inputs A H K Z j := by
  let M := N.areaDerivativeMatrix
  let p := unscaledInverse M z 1
  let q := unscaledInverse M z Complex.I
  let h := fun u v => unscaledCoordinate M z
    (second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v)
  let k := fun u v w => unscaledCoordinate M z
    (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v w)
  have hb := matrix_mem_of_canonical N hm ha hA 0 1
  have hd := matrix_mem_of_canonical N hm ha hA 1 1
  have hp := pBox_mem M hz
  have hq := qBox_mem hb hd hz
  have har : AnalyticAt ℝ (N.areaReturn : Plane → Plane) (straighten c (m 0) m) :=
    (N.regular _ N.core_in_domain).1
  have hh (a : Fin 3) : Mem
      (second (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
        (fluxAxis (canonicalPair a).1) (fluxAxis (canonicalPair a).2)) (H a) := by
    rw [N.area_hessian_canonical hm ha]
    exact hH a
  obtain ⟨e0,e1,e2,e3⟩ := N.area_cubic_canonical hm ha
  have hk0 := hK 0
  have hk1 := hK 1
  have hk2 := hK 2
  have hk3 := hK 3
  rw [← e0] at hk0
  rw [← e1] at hk1
  rw [← e2] at hk2
  rw [← e3] at hk3
  have hh' : ∀ a, ![h p p,h p q,h q q] a ∈ hBoxes A H Z a := by
    intro a
    fin_cases a
    · exact coordBox_mem hb hd hz (hessianEvalBox_mem har (hh 0) (hh 1) (hh 2) hp hp)
    · exact coordBox_mem hb hd hz (hessianEvalBox_mem har (hh 0) (hh 1) (hh 2) hp hq)
    · exact coordBox_mem hb hd hz (hessianEvalBox_mem har (hh 0) (hh 1) (hh 2) hq hq)
  have hk' : ∀ a, ![k p p p,k p p q,k p q q,k q q q] a ∈ kBoxes A K Z a := by
    intro a
    fin_cases a
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem har hk0 hk1 hk2 hk3 hp hp hp)
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem har hk0 hk1 hk2 hk3 hp hp hq)
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem har hk0 hk1 hk2 hk3 hp hq hq)
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem har hk0 hk1 hk2 hk3 hq hq hq)
  exact assemble_mem hh' hk' j

theorem actualTwistNumerator_mem_of_canonical
    (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (ha : AnalyticAt ℝ N.returnMap m)
    {A : Fin 2 → PlaneBox} {H : Fin 3 → PlaneBox} {K : Fin 4 → PlaneBox}
    (hA : ∀ j, Mem (N.canonicalLinear j) (A j))
    (hH : ∀ j, Mem (N.canonicalHessian j) (H j))
    (hK : ∀ j, Mem (N.canonicalCubic j) (K j))
    {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z) :
    N.actualTwistNumerator z ∈ numeratorBox A H K Z :=
  scaledTwistNumeratorBox_mem
    (RationalInterval.mul_mem
      (RationalInterval.neg_mem (matrix_mem_of_canonical N hm ha hA 0 1)) hz.2)
    hz (inputs_mem_of_canonical N hm ha hA hH hK hz 0)
    (inputs_mem_of_canonical N hm ha hA hH hK hz 1)
    (inputs_mem_of_canonical N hm ha hA hH hK hz 2)

end ABCFlow.KAM.SharedFluxBounds

