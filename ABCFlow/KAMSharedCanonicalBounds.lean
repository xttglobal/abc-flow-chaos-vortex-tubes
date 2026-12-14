/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSharedFluxContextBounds

/-! The materialized evaluator encloses the canonical jets of the same actual
return map. Named intermediate boxes expose the expression-directed proof;
the evaluator itself remains the shared arithmetic in KAMSharedNumeratorCore.
No concrete raw packet membership or numerical sign is asserted. -/
set_option autoImplicit false
namespace ABCFlow.KAM.SharedNumeratorCore
open RationalInterval FluxJetBounds CanonicalPacketBounds LocalJet
variable {c : Core} {m : Plane} {T : ℝ} {G : Fin 6 → RationalInterval}

def ctxInverseColumns (C : FluxContext) (P : Packet) : Fin 2 → PlaneBox :=
  ![scaleBox C.r (P.A 0),P.A 1]
def ctxInverseHessians (C : FluxContext) (P : Packet) : Fin 3 → PlaneBox :=
  ![scaleBox C.r2 (P.H 0),scaleBox C.r (P.H 1),P.H 2]
def ctxLinear (C : FluxContext) (P : Packet) : Fin 2 → PlaneBox :=
  ![![(P.A 0) 0,C.r.mul ((P.A 0) 1)],
    ![C.rho.mul ((P.A 1) 0),(P.A 1) 1]]
def ctxTransformedHessians (C : FluxContext) (P : Packet) : Fin 3 → PlaneBox :=
  ![![C.r.mul ((P.H 0) 0),C.r2.mul ((P.H 0) 1)],
    ![(P.H 1) 0,C.r.mul ((P.H 1) 1)],
    ![C.rho.mul ((P.H 2) 0),(P.H 2) 1]]
def ctxTransformedCubics (C : FluxContext) (P : Packet) : Fin 4 → PlaneBox :=
  ![![C.r2.mul ((P.K 0) 0),C.r3.mul ((P.K 0) 1)],
    ![C.r.mul ((P.K 1) 0),C.r2.mul ((P.K 1) 1)],
    ![(P.K 2) 0,C.r.mul ((P.K 2) 1)],
    ![C.rho.mul ((P.K 3) 0),(P.K 3) 1]]
def ctxHessians (C : FluxContext) (P : Packet) : Fin 3 → PlaneBox :=
  let V := ctxInverseColumns C P; let L := ctxLinear C P 0
  let H := ctxTransformedHessians C P; let e := C.hCorrections
  ![subBox (addBox (secondBox C (V 0) (V 0)) (H 0)) (scaleBox (e 0) L),
    subBox (addBox (secondBox C (V 0) (V 1)) (H 1)) (scaleBox (e 1) L),
    addBox (secondBox C (V 1) (V 1)) (H 2)]
def ctxMixed (C : FluxContext) (P : Packet) (a : Fin 3) (b : Fin 2) : PlaneBox :=
  secondBox C (ctxInverseHessians C P a) (ctxInverseColumns C P b)
def ctxCubicFlux (C : FluxContext) (P : Packet) (a b d : Fin 2) : PlaneBox :=
  thirdBox C (ctxInverseColumns C P a) (ctxInverseColumns C P b) (ctxInverseColumns C P d)
def ctxCubics (C : FluxContext) (P : Packet) : Fin 4 → PlaneBox :=
  let J := ctxCubicFlux C P; let E := ctxMixed C P
  let D := ctxTransformedCubics C P; let B := ctxHessians C P
  let L := ctxLinear C P 0; let e := C.hCorrections; let j := C.kCorrections
  ![subBox (subBox (addBox (addBox (J 0 0 0) (scaleBox (point 3) (E 0 0))) (D 0))
      (scaleBox ((point 3).mul (e 0)) (B 0))) (scaleBox (j 0) L),
    subBox (subBox (subBox
      (addBox (addBox (addBox (J 0 0 1) (E 0 1)) (scaleBox (point 2) (E 1 0))) (D 1))
      (scaleBox (e 0) (B 1))) (scaleBox ((point 2).mul (e 1)) (B 0))) (scaleBox (j 1) L),
    subBox (subBox
      (addBox (addBox (addBox (J 0 1 1) (scaleBox (point 2) (E 1 1))) (E 2 0)) (D 2))
      (scaleBox ((point 2).mul (e 1)) (B 1))) (scaleBox (j 2) L),
    addBox (addBox (J 1 1 1) (scaleBox (point 3) (E 2 1))) (D 3)]

theorem canonical_eq (C : FluxContext) (P : Packet) :
    canonical C P = ⟨ctxLinear C P,ctxHessians C P,ctxCubics C P⟩ := by
  simp only [canonical, planes2_eq, planes3_eq, planes4_eq, plane_eq]
  rfl

theorem ctxInverseColumns_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (j : Fin 2) :
    Mem (N.inverseRawColumn j) (ctxInverseColumns (mkContext c G) P j) := by
  fin_cases j
  · exact scaleBox_mem (context_r_mem hm hG) (hP.1 0)
  · exact hP.1 1

theorem ctxInverseHessians_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (j : Fin 3) :
    Mem (N.inverseRawHessian j) (ctxInverseHessians (mkContext c G) P j) := by
  fin_cases j
  · exact scaleBox_mem (context_r2_mem hm hG) (hP.2.1 0)
  · exact scaleBox_mem (context_r_mem hm hG) (hP.2.1 1)
  · exact hP.2.1 2

theorem ctxLinear_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (j : Fin 2) :
    Mem (N.canonicalLinear j) (ctxLinear (mkContext c G) P j) := by
  intro i
  fin_cases j <;> fin_cases i
  · exact hP.1 0 0
  · exact mul_mem (context_r_mem hm hG) (hP.1 0 1)
  · exact mul_mem (context_rho_mem hm hG) (hP.1 1 0)
  · exact hP.1 1 1

theorem ctxTransformedHessians_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (j : Fin 3) :
    Mem (N.fluxTransformedHessian j) (ctxTransformedHessians (mkContext c G) P j) := by
  intro i
  fin_cases j <;> fin_cases i
  · exact mul_mem (context_r_mem hm hG) (hP.2.1 0 0)
  · exact mul_mem (context_r2_mem hm hG) (hP.2.1 0 1)
  · exact hP.2.1 1 0
  · exact mul_mem (context_r_mem hm hG) (hP.2.1 1 1)
  · exact mul_mem (context_rho_mem hm hG) (hP.2.1 2 0)
  · exact hP.2.1 2 1

theorem ctxTransformedCubics_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (j : Fin 4) :
    Mem (N.fluxTransformedCubic j) (ctxTransformedCubics (mkContext c G) P j) := by
  intro i
  fin_cases j <;> fin_cases i
  · exact mul_mem (context_r2_mem hm hG) (hP.2.2 0 0)
  · exact mul_mem (context_r3_mem hm hG) (hP.2.2 0 1)
  · exact mul_mem (context_r_mem hm hG) (hP.2.2 1 0)
  · exact mul_mem (context_r2_mem hm hG) (hP.2.2 1 1)
  · exact hP.2.2 2 0
  · exact mul_mem (context_r_mem hm hG) (hP.2.2 2 1)
  · exact mul_mem (context_rho_mem hm hG) (hP.2.2 3 0)
  · exact hP.2.2 3 1

theorem ctxHessians_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (j : Fin 3) :
    Mem (N.canonicalHessian j) (ctxHessians (mkContext c G) P j) := by
  have hV := ctxInverseColumns_mem N hm hG hP
  have hL := ctxLinear_mem N hm hG hP 0
  have hH := ctxTransformedHessians_mem N hm hG hP
  obtain ⟨he00,he01⟩ := context_hCorrections_mem hm hG
  fin_cases j
  · exact subBox_mem (addBox_mem (context_secondBox_mem hG (hV 0) (hV 0)) (hH 0))
      (scaleBox_mem he00 hL)
  · exact subBox_mem (addBox_mem (context_secondBox_mem hG (hV 0) (hV 1)) (hH 1))
      (scaleBox_mem he01 hL)
  · exact addBox_mem (context_secondBox_mem hG (hV 1) (hV 1)) (hH 2)

theorem ctxMixed_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (a : Fin 3) (b : Fin 2) :
    Mem (second (straighten c (m 0)) m (N.inverseRawHessian a) (N.inverseRawColumn b))
      (ctxMixed (mkContext c G) P a b) :=
  context_secondBox_mem hG (ctxInverseHessians_mem N hm hG hP a)
    (ctxInverseColumns_mem N hm hG hP b)

theorem ctxCubicFlux_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (a b d : Fin 2) :
    Mem (third (straighten c (m 0)) m (N.inverseRawColumn a)
      (N.inverseRawColumn b) (N.inverseRawColumn d)) (ctxCubicFlux (mkContext c G) P a b d) :=
  context_thirdBox_mem hG (ctxInverseColumns_mem N hm hG hP a)
    (ctxInverseColumns_mem N hm hG hP b) (ctxInverseColumns_mem N hm hG hP d)

theorem ctxCubics_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) (j : Fin 4) :
    Mem (N.canonicalCubic j) (ctxCubics (mkContext c G) P j) := by
  have hJ := ctxCubicFlux_mem N hm hG hP
  have hE := ctxMixed_mem N hm hG hP
  have hD := ctxTransformedCubics_mem N hm hG hP
  have hB := ctxHessians_mem N hm hG hP
  have hL := ctxLinear_mem N hm hG hP 0
  obtain ⟨he00,he01⟩ := context_hCorrections_mem hm hG
  obtain ⟨hj000,hj001,hj011⟩ := context_kCorrections_mem hm hG
  have h2 : (2 : ℝ) ∈ point 2 := by simpa using mem_point 2
  have h3 : (3 : ℝ) ∈ point 3 := by simpa using mem_point 3
  fin_cases j
  · exact subBox_mem (subBox_mem
      (addBox_mem (addBox_mem (hJ 0 0 0) (scaleBox_mem h3 (hE 0 0))) (hD 0))
      (scaleBox_mem (mul_mem h3 he00) (hB 0))) (scaleBox_mem hj000 hL)
  · exact subBox_mem (subBox_mem (subBox_mem
      (addBox_mem (addBox_mem (addBox_mem (hJ 0 0 1) (hE 0 1)) (scaleBox_mem h2 (hE 1 0))) (hD 1))
      (scaleBox_mem he00 (hB 1))) (scaleBox_mem (mul_mem h2 he01) (hB 0))) (scaleBox_mem hj001 hL)
  · exact subBox_mem (subBox_mem
      (addBox_mem (addBox_mem (addBox_mem (hJ 0 1 1) (scaleBox_mem h2 (hE 1 1))) (hE 2 0)) (hD 2))
      (scaleBox_mem (mul_mem h2 he01) (hB 1))) (scaleBox_mem hj011 hL)
  · exact addBox_mem (addBox_mem (hJ 1 1 1) (scaleBox_mem h3 (hE 2 1))) (hD 3)

theorem canonical_mem (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c)
    (hG : ∀ j, FluxDensityBounds.values c m j ∈ G j)
    {P : Packet} (hP : P.Mem N) :
    let J := canonical (mkContext c G) P
    (∀ j, Mem (N.canonicalLinear j) (J.A j)) ∧
    (∀ j, Mem (N.canonicalHessian j) (J.H j)) ∧
    (∀ j, Mem (N.canonicalCubic j) (J.K j)) := by
  dsimp only
  rw [canonical_eq]
  exact ⟨ctxLinear_mem N hm hG hP,ctxHessians_mem N hm hG hP,ctxCubics_mem N hm hG hP⟩

end ABCFlow.KAM.SharedNumeratorCore

