/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCanonicalPacketBounds

/-! Finite canonical area-jet enclosure from the same actual raw packet.
All derivatives are at the true fixed point in flux coordinates. These are
conditional enclosure theorems, not a concrete packet or twist certificate. -/
set_option autoImplicit false

namespace ABCFlow.KAM.CanonicalPacketBounds
open RationalInterval FluxJetBounds LocalJet
variable {c : Core} {m : Plane} {T : ℝ}

def hessianBoxes (n : ℕ) (c : Core) (P : Packet) : Fin 3 → PlaneBox :=
  let V := inverseColumns n c P; let L := linearColumns n c P 0
  let H := transformedHessians n c P; let e := hessianCorrections n c
  ![subBox (addBox (secondBox n c (V 0) (V 0)) (H 0)) (scaleBox (e 0) L),
    subBox (addBox (secondBox n c (V 0) (V 1)) (H 1)) (scaleBox (e 1) L),
    addBox (secondBox n c (V 1) (V 1)) (H 2)]

def mixedBoxes (n : ℕ) (c : Core) (P : Packet) (a : Fin 3) (b : Fin 2) : PlaneBox :=
  secondBox n c (inverseHessians n c P a) (inverseColumns n c P b)
def cubicFluxBoxes (n : ℕ) (c : Core) (P : Packet) (a b d : Fin 2) : PlaneBox :=
  thirdBox n c (inverseColumns n c P a) (inverseColumns n c P b) (inverseColumns n c P d)

def cubicBoxes (n : ℕ) (c : Core) (P : Packet) : Fin 4 → PlaneBox :=
  let J := cubicFluxBoxes n c P; let E := mixedBoxes n c P
  let D := transformedCubics n c P; let B := hessianBoxes n c P
  let L := linearColumns n c P 0; let e := hessianCorrections n c
  let j := cubicCorrections n c
  ![subBox (subBox (addBox (addBox (J 0 0 0) (scaleBox (point 3) (E 0 0))) (D 0))
      (scaleBox ((point 3).mul (e 0)) (B 0))) (scaleBox (j 0) L),
    subBox (subBox (subBox
      (addBox (addBox (addBox (J 0 0 1) (E 0 1)) (scaleBox (point 2) (E 1 0))) (D 1))
      (scaleBox (e 0) (B 1))) (scaleBox ((point 2).mul (e 1)) (B 0))) (scaleBox (j 1) L),
    subBox (subBox
      (addBox (addBox (addBox (J 0 1 1) (scaleBox (point 2) (E 1 1))) (E 2 0)) (D 2))
      (scaleBox ((point 2).mul (e 1)) (B 1))) (scaleBox (j 2) L),
    addBox (addBox (J 1 1 1) (scaleBox (point 3) (E 2 1))) (D 3)]

theorem hessianBoxes_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (j : Fin 3) :
    FluxJetBounds.Mem (N.canonicalHessian j) (hessianBoxes n c P j) := by
  have hV := inverseColumns_mem n N hm hP
  have hL := linearColumns_mem n N hm hP 0
  have hH := transformedHessians_mem n N hm hP
  obtain ⟨he00,he01⟩ := hessianCorrections_mem n c hm
  fin_cases j
  · exact subBox_mem (addBox_mem (secondBox_mem n c hm (hV 0) (hV 0)) (hH 0))
      (scaleBox_mem he00 hL)
  · exact subBox_mem (addBox_mem (secondBox_mem n c hm (hV 0) (hV 1)) (hH 1))
      (scaleBox_mem he01 hL)
  · exact addBox_mem (secondBox_mem n c hm (hV 1) (hV 1)) (hH 2)

theorem mixedBoxes_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (a : Fin 3) (b : Fin 2) :
    FluxJetBounds.Mem (second (straighten c (m 0)) m (N.inverseRawHessian a) (N.inverseRawColumn b))
      (mixedBoxes n c P a b) :=
  secondBox_mem n c hm (inverseHessians_mem n N hm hP a) (inverseColumns_mem n N hm hP b)
theorem cubicFluxBoxes_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (a b d : Fin 2) :
    FluxJetBounds.Mem (third (straighten c (m 0)) m (N.inverseRawColumn a)
      (N.inverseRawColumn b) (N.inverseRawColumn d)) (cubicFluxBoxes n c P a b d) :=
  thirdBox_mem n c hm (inverseColumns_mem n N hm hP a)
    (inverseColumns_mem n N hm hP b) (inverseColumns_mem n N hm hP d)

theorem cubicBoxes_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (j : Fin 4) :
    FluxJetBounds.Mem (N.canonicalCubic j) (cubicBoxes n c P j) := by
  have hJ := cubicFluxBoxes_mem n N hm hP
  have hE := mixedBoxes_mem n N hm hP
  have hD := transformedCubics_mem n N hm hP
  have hB := hessianBoxes_mem n N hm hP
  have hL := linearColumns_mem n N hm hP 0
  obtain ⟨he00,he01⟩ := hessianCorrections_mem n c hm
  obtain ⟨hj000,hj001,hj011⟩ := cubicCorrections_mem n c hm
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

theorem actual_linear_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) (j : Fin 2) :
    FluxJetBounds.Mem (fderiv ℝ N.areaReturn (straighten c (m 0) m) (fluxAxis j))
      (linearColumns n c P j) := by
  rw [N.area_linear_canonical (recordedFixedBox_subset_fluxBox c hm) hA]
  exact linearColumns_mem n N hm hP j
theorem actual_hessian_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) (j : Fin 3) :
    FluxJetBounds.Mem (second (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis (canonicalPair j).1) (fluxAxis (canonicalPair j).2)) (hessianBoxes n c P j) := by
  rw [N.area_hessian_canonical (recordedFixedBox_subset_fluxBox c hm) hA]
  exact hessianBoxes_mem n N hm hP j
theorem actual_cubic_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) :
    FluxJetBounds.Mem (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 0) (fluxAxis 0)) (cubicBoxes n c P 0) ∧
    FluxJetBounds.Mem (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 0) (fluxAxis 1)) (cubicBoxes n c P 1) ∧
    FluxJetBounds.Mem (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 0) (fluxAxis 1) (fluxAxis 1)) (cubicBoxes n c P 2) ∧
    FluxJetBounds.Mem (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis 1) (fluxAxis 1) (fluxAxis 1)) (cubicBoxes n c P 3) := by
  obtain ⟨h0,h1,h2,h3⟩ := N.area_cubic_canonical (recordedFixedBox_subset_fluxBox c hm) hA
  rw [h0,h1,h2,h3]
  exact ⟨cubicBoxes_mem n N hm hP 0,cubicBoxes_mem n N hm hP 1,
    cubicBoxes_mem n N hm hP 2,cubicBoxes_mem n N hm hP 3⟩

end ABCFlow.KAM.CanonicalPacketBounds

