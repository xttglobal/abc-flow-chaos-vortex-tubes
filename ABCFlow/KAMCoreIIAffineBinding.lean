/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIAffineScalarEvent

/-! The scalar event graph evaluates the actual jets of one and the same
return neighborhood. Its shared cubic observable uses the same coordinates. -/
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 6000000
noncomputable section
namespace ABCFlow.KAM.CoreIIAffineBinding
open CoreIIAffine CoreIIAffineScaled CoreIIAffineEvent CoreIIAffineScalarEvent
open CoreIIAffineInputs CoreIIAffinePhysical
variable {m : Plane} {T : ℝ}
variable (N : AnalyticAreaReturnNeighborhood .ii m T) (z : ℂ) (c : Coordinates m)

theorem pi_actual : pi (actualInput N z c)=Real.pi := rfl
theorem E_actual : E (actualInput N z c)=CoreIIEventFormula.actual m := by
  unfold E CoreIIEventFormula.actual
  congr 1 <;> (ext i; fin_cases i <;> rfl)
theorem U_actual (j : Fin 2) : U (actualInput N z c) j=ReturnEventJet.source1 .ii T m (fluxAxis j) := by
  ext i
  fin_cases j <;> fin_cases i <;> rfl
theorem rows_actual (j : Fin 2) : rows (actualInput N z c) j=row m j := by
  ext i
  fin_cases j <;> fin_cases i <;> rfl
theorem endpoint_h_actual (j : Fin 3) :
    endpoint (actualInput N z c) (![0,1,2] j)=c.h j := by
  ext i
  fin_cases j <;> fin_cases i <;> rfl
theorem endpoint_k_actual (j : Fin 4) :
    endpoint (actualInput N z c) (![3,4,5,6] j)=c.k j := by
  ext i
  fin_cases j <;> fin_cases i <;> rfl

theorem source2_actual (j : Fin 3) : source2 (actualInput N z c) j=
    ReturnEventJet.source2 .ii T m (fluxAxis (pair j).1) (fluxAxis (pair j).2) := by
  fin_cases j
  · erw [source2_0_eq,pi_actual,frame_eq,endpoint_h_actual N z c 0]
    have he : ![(actualInput N z c) 44,(actualInput N z c) 45,
        (actualInput N z c) 46]=errorH m T 0 := by
      ext i
      fin_cases i <;> rfl
    erw [he,← c.h_eq 0,SourcePhysicalJets.source2_eq]
    change Real.pi • (H nominalTime m 0+(H T m 0-H nominalTime m 0))=Real.pi • H T m 0
    congr 1
    abel
  · erw [source2_1_eq,pi_actual,frame_eq,endpoint_h_actual N z c 1]
    have he : ![(actualInput N z c) 47,(actualInput N z c) 48,
        (actualInput N z c) 49]=errorH m T 1 := by
      ext i
      fin_cases i <;> rfl
    erw [he,← c.h_eq 1,SourcePhysicalJets.source2_eq]
    change Real.pi • (H nominalTime m 1+(H T m 1-H nominalTime m 1))=Real.pi • H T m 1
    congr 1
    abel
  · erw [source2_2_eq,pi_actual,frame_eq,endpoint_h_actual N z c 2]
    have he : ![(actualInput N z c) 50,(actualInput N z c) 51,
        (actualInput N z c) 52]=errorH m T 2 := by
      ext i
      fin_cases i <;> rfl
    erw [he,← c.h_eq 2,SourcePhysicalJets.source2_eq]
    change Real.pi • (H nominalTime m 2+(H T m 2-H nominalTime m 2))=Real.pi • H T m 2
    congr 1
    abel

theorem leadingH_actual (j : Fin 3) (i : Fin 2) :
    leadingH (actualInput N z c) j i=Real.pi*KAMCoreIIFrameTrace.dot (row m i) (H T m j) := by
  fin_cases j <;> fin_cases i
  · erw [leadingH_0_0_eq,pi_actual,rows_actual,frame_eq,endpoint_h_actual N z c 0]
    change Real.pi*(KAMCoreIIFrameTrace.dot (row m 0) (affineCombination frame (c.h 0))+
      projectedErrorH m T 0 0)=Real.pi*KAMCoreIIFrameTrace.dot (row m 0) (H T m 0)
    erw [← c.h_eq 0]
    unfold projectedErrorH
    ring
  · erw [leadingH_0_1_eq,pi_actual,rows_actual,frame_eq,endpoint_h_actual N z c 0]
    change Real.pi*(KAMCoreIIFrameTrace.dot (row m 1) (affineCombination frame (c.h 0))+
      projectedErrorH m T 0 1)=Real.pi*KAMCoreIIFrameTrace.dot (row m 1) (H T m 0)
    erw [← c.h_eq 0]
    unfold projectedErrorH
    ring
  · erw [leadingH_1_0_eq,pi_actual,rows_actual,frame_eq,endpoint_h_actual N z c 1]
    change Real.pi*(KAMCoreIIFrameTrace.dot (row m 0) (affineCombination frame (c.h 1))+
      projectedErrorH m T 1 0)=Real.pi*KAMCoreIIFrameTrace.dot (row m 0) (H T m 1)
    erw [← c.h_eq 1]
    unfold projectedErrorH
    ring
  · erw [leadingH_1_1_eq,pi_actual,rows_actual,frame_eq,endpoint_h_actual N z c 1]
    change Real.pi*(KAMCoreIIFrameTrace.dot (row m 1) (affineCombination frame (c.h 1))+
      projectedErrorH m T 1 1)=Real.pi*KAMCoreIIFrameTrace.dot (row m 1) (H T m 1)
    erw [← c.h_eq 1]
    unfold projectedErrorH
    ring
  · erw [leadingH_2_0_eq,pi_actual,rows_actual,frame_eq,endpoint_h_actual N z c 2]
    change Real.pi*(KAMCoreIIFrameTrace.dot (row m 0) (affineCombination frame (c.h 2))+
      projectedErrorH m T 2 0)=Real.pi*KAMCoreIIFrameTrace.dot (row m 0) (H T m 2)
    erw [← c.h_eq 2]
    unfold projectedErrorH
    ring
  · erw [leadingH_2_1_eq,pi_actual,rows_actual,frame_eq,endpoint_h_actual N z c 2]
    change Real.pi*(KAMCoreIIFrameTrace.dot (row m 1) (affineCombination frame (c.h 2))+
      projectedErrorH m T 2 1)=Real.pi*KAMCoreIIFrameTrace.dot (row m 1) (H T m 2)
    erw [← c.h_eq 2]
    unfold projectedErrorH
    ring

theorem leadingK_actual (j : Fin 4) (i : Fin 2) :
    leadingK (actualInput N z c) j i=Real.pi^2*KAMCoreIIFrameTrace.dot (row m i) (K T m j) := by
  fin_cases j <;> fin_cases i
  · erw [leadingK_0_0_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 0]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 0) (affineCombination frame (c.k 0))+
      projectedErrorK m T 0 0)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 0) (K T m 0)
    erw [← c.k_eq 0]
    unfold projectedErrorK
    ring
  · erw [leadingK_0_1_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 0]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 1) (affineCombination frame (c.k 0))+
      projectedErrorK m T 0 1)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 1) (K T m 0)
    erw [← c.k_eq 0]
    unfold projectedErrorK
    ring
  · erw [leadingK_1_0_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 1]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 0) (affineCombination frame (c.k 1))+
      projectedErrorK m T 1 0)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 0) (K T m 1)
    erw [← c.k_eq 1]
    unfold projectedErrorK
    ring
  · erw [leadingK_1_1_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 1]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 1) (affineCombination frame (c.k 1))+
      projectedErrorK m T 1 1)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 1) (K T m 1)
    erw [← c.k_eq 1]
    unfold projectedErrorK
    ring
  · erw [leadingK_2_0_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 2]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 0) (affineCombination frame (c.k 2))+
      projectedErrorK m T 2 0)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 0) (K T m 2)
    erw [← c.k_eq 2]
    unfold projectedErrorK
    ring
  · erw [leadingK_2_1_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 2]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 1) (affineCombination frame (c.k 2))+
      projectedErrorK m T 2 1)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 1) (K T m 2)
    erw [← c.k_eq 2]
    unfold projectedErrorK
    ring
  · erw [leadingK_3_0_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 3]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 0) (affineCombination frame (c.k 3))+
      projectedErrorK m T 3 0)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 0) (K T m 3)
    erw [← c.k_eq 3]
    unfold projectedErrorK
    ring
  · erw [leadingK_3_1_eq,pi_actual,rows_actual,frame_eq,endpoint_k_actual N z c 3]
    change Real.pi^2*(KAMCoreIIFrameTrace.dot (row m 1) (affineCombination frame (c.k 3))+
      projectedErrorK m T 3 1)=Real.pi^2*KAMCoreIIFrameTrace.dot (row m 1) (K T m 3)
    erw [← c.k_eq 3]
    unfold projectedErrorK
    ring

variable (hJ : EventJetData N)
variable (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
include hJ hclose

theorem correction2_actual (j : Fin 3) : correction2 (actualInput N z c) j=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis (pair j).1))
      (ReturnEventJet.graph1 .ii T m (fluxAxis (pair j).2)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  fin_cases j
  · erw [← correction2_0_eq]
    simp only [E_actual,U_actual,← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl
  · erw [← correction2_1_eq]
    simp only [E_actual,U_actual,← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl
  · erw [← correction2_2_eq]
    simp only [E_actual,U_actual,← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem secondTimes_actual (j : Fin 3) : secondTimes (actualInput N z c) j=
    ReturnEventJet.time2 .ii T m (fluxAxis (pair j).1) (fluxAxis (pair j).2) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  fin_cases j
  · erw [← second_time_0_eq,E_actual,source2_actual,correction2_actual N z c hJ hclose]
    erw [CoreIIEventFormula.time2_actual hclose hs]
    simp only [ReturnEventJet.graph1,CoreIIEventFormula.closed_joint2 hclose] <;> rfl
  · erw [← second_time_1_eq,E_actual,source2_actual,correction2_actual N z c hJ hclose]
    erw [CoreIIEventFormula.time2_actual hclose hs]
    simp only [ReturnEventJet.graph1,CoreIIEventFormula.closed_joint2 hclose] <;> rfl
  · erw [← second_time_2_eq,E_actual,source2_actual,correction2_actual N z c hJ hclose]
    erw [CoreIIEventFormula.time2_actual hclose hs]
    simp only [ReturnEventJet.graph1,CoreIIEventFormula.closed_joint2 hclose] <;> rfl

theorem correction3_actual (j : Fin 4) : correction3 (actualInput N z c) j=
    ReturnEventJet.joint3 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis (triple j).1))
      (ReturnEventJet.graph1 .ii T m (fluxAxis (triple j).2.1))
      (ReturnEventJet.graph1 .ii T m (fluxAxis (triple j).2.2)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  fin_cases j
  · erw [← correction3_0_eq]
    simp only [E_actual,U_actual,← CoreIIEventFormula.time1_actual hclose hs,
      ReturnEventJet.graph1,CoreIIEventFormula.closed_joint3 hclose,triple] <;> rfl
  · erw [← correction3_1_eq]
    simp only [E_actual,U_actual,← CoreIIEventFormula.time1_actual hclose hs,
      ReturnEventJet.graph1,CoreIIEventFormula.closed_joint3 hclose,triple] <;> rfl
  · erw [← correction3_2_eq]
    simp only [E_actual,U_actual,← CoreIIEventFormula.time1_actual hclose hs,
      ReturnEventJet.graph1,CoreIIEventFormula.closed_joint3 hclose,triple] <;> rfl
  · erw [← correction3_3_eq]
    simp only [E_actual,U_actual,← CoreIIEventFormula.time1_actual hclose hs,
      ReturnEventJet.graph1,CoreIIEventFormula.closed_joint3 hclose,triple] <;> rfl

theorem mixed_0_0_actual : mixed (actualInput N z c) 0 0=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 0)) (ReturnEventJet.graph1 .ii T m (fluxAxis 0)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_0_0_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_0_1_actual : mixed (actualInput N z c) 0 1=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 0)) (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 0)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_0_1_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_0_2_actual : mixed (actualInput N z c) 0 2=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 0)) (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 0)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_0_2_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_1_0_actual : mixed (actualInput N z c) 1 0=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 0)) (ReturnEventJet.graph1 .ii T m (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_1_0_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_1_1_actual : mixed (actualInput N z c) 1 1=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 0)) (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_1_1_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_1_2_actual : mixed (actualInput N z c) 1 2=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 0)) (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_1_2_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_2_0_actual : mixed (actualInput N z c) 2 0=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 1)) (ReturnEventJet.graph1 .ii T m (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_2_0_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_2_1_actual : mixed (actualInput N z c) 2 1=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 1)) (ReturnEventJet.graph2 .ii T m (fluxAxis 0) (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_2_1_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_2_2_actual : mixed (actualInput N z c) 2 2=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 0)) (ReturnEventJet.graph2 .ii T m (fluxAxis 1) (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_2_2_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_3_0_actual : mixed (actualInput N z c) 3 0=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph2 .ii T m (fluxAxis 1) (fluxAxis 1)) (ReturnEventJet.graph1 .ii T m (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_3_0_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_3_1_actual : mixed (actualInput N z c) 3 1=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 1)) (ReturnEventJet.graph2 .ii T m (fluxAxis 1) (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_3_1_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem mixed_3_2_actual : mixed (actualInput N z c) 3 2=
    ReturnEventJet.joint2 .ii T m (ReturnEventJet.graph1 .ii T m (fluxAxis 1)) (ReturnEventJet.graph2 .ii T m (fluxAxis 1) (fluxAxis 1)) := by
  have hs := RawReturnProjection.physical_speed_ne_zero N hJ hclose
  erw [← mixed_3_2_eq]
  simp only [E_actual,U_actual,secondTimes_actual N z c hJ hclose,source2_actual,
    ← CoreIIEventFormula.time1_actual hclose hs,ReturnEventJet.graph1,ReturnEventJet.graph2,
    CoreIIEventFormula.closed_joint2 hclose,pair] <;> rfl

theorem rawH_actual (j : Fin 3) : (P (actualInput N z c)).H j=N.rawHessian j := by
  ext i
  fin_cases j
  · erw [rawH_0_eq,leadingH_actual,rows_actual,correction2_actual N z c hJ hclose]
    change _=LocalJet.second N.returnMap m (fluxAxis 0) (fluxAxis 0) i
    exact (RawReturnProjection.second_axis N hJ hclose 0 0 i).symm
  · erw [rawH_1_eq,leadingH_actual,rows_actual,correction2_actual N z c hJ hclose]
    change _=LocalJet.second N.returnMap m (fluxAxis 0) (fluxAxis 1) i
    exact (RawReturnProjection.second_axis N hJ hclose 0 1 i).symm
  · erw [rawH_2_eq,leadingH_actual,rows_actual,correction2_actual N z c hJ hclose]
    change _=LocalJet.second N.returnMap m (fluxAxis 1) (fluxAxis 1) i
    exact (RawReturnProjection.second_axis N hJ hclose 1 1 i).symm

theorem rawK_actual (j : Fin 4) : (P (actualInput N z c)).K j=N.rawCubic j := by
  ext i
  fin_cases j
  · erw [rawK_0_eq,leadingK_actual,rows_actual,correction3_actual N z c hJ hclose,
      mixed_0_0_actual N z c hJ hclose,mixed_0_1_actual N z c hJ hclose]
    change _=LocalJet.third N.returnMap m (fluxAxis 0) (fluxAxis 0) (fluxAxis 0) i
    exact (RawReturnProjection.third_axis N hJ hclose 0 0 0 i).symm
  · erw [rawK_1_eq,leadingK_actual,rows_actual,correction3_actual N z c hJ hclose,
      mixed_1_0_actual N z c hJ hclose,mixed_1_1_actual N z c hJ hclose]
    change _=LocalJet.third N.returnMap m (fluxAxis 0) (fluxAxis 0) (fluxAxis 1) i
    exact (RawReturnProjection.third_axis N hJ hclose 0 0 1 i).symm
  · erw [rawK_2_eq,leadingK_actual,rows_actual,correction3_actual N z c hJ hclose,
      mixed_2_0_actual N z c hJ hclose,mixed_2_1_actual N z c hJ hclose,mixed_2_2_actual N z c hJ hclose]
    change _=LocalJet.third N.returnMap m (fluxAxis 0) (fluxAxis 1) (fluxAxis 1) i
    exact (RawReturnProjection.third_axis N hJ hclose 0 1 1 i).symm
  · erw [rawK_3_eq,leadingK_actual,rows_actual,correction3_actual N z c hJ hclose,
      mixed_3_0_actual N z c hJ hclose,mixed_3_1_actual N z c hJ hclose]
    change _=LocalJet.third N.returnMap m (fluxAxis 1) (fluxAxis 1) (fluxAxis 1) i
    exact (RawReturnProjection.third_axis N hJ hclose 1 1 1 i).symm

omit hJ hclose
theorem packet_actual (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hJ : EventJetData N)
    (hclose : scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii))
    (z : ℂ) (c : Coordinates m) : P (actualInput N z c)=ExactCanonicalTwist.actualPacket N := by
  have hA : (P (actualInput N z c)).A=N.rawColumn := by
    ext j i
    fin_cases j <;> fin_cases i <;> rfl
  have hH : (P (actualInput N z c)).H=N.rawHessian := funext (rawH_actual N z c hJ hclose)
  have hK : (P (actualInput N z c)).K=N.rawCubic := funext (rawK_actual N z c hJ hclose)
  cases hp : P (actualInput N z c)
  simp only [hp] at hA hH hK
  cases hA; cases hH; cases hK
  rfl

theorem G_actual : G (actualInput N z c)=FluxDensityBounds.values .ii m := by
  ext i
  fin_cases i <;> rfl

theorem Z_actual : Z (actualInput N z c)=z := by
  apply Complex.ext <;> rfl

theorem observable_actual : CoreIIAffineEvent.observable (actualInput N z c)=CoreIIAffinePhysical.observable c := by
  have h9 : v9 (actualInput N z c)=c.k 0 0 := rfl
  have h10 : v10 (actualInput N z c)=c.k 0 1 := rfl
  have h11 : v11 (actualInput N z c)=c.k 0 2 := rfl
  have h12 : v12 (actualInput N z c)=c.k 1 0 := rfl
  have h13 : v13 (actualInput N z c)=c.k 1 1 := rfl
  have h14 : v14 (actualInput N z c)=c.k 1 2 := rfl
  have h15 : v15 (actualInput N z c)=c.k 2 0 := rfl
  have h16 : v16 (actualInput N z c)=c.k 2 1 := rfl
  have h17 : v17 (actualInput N z c)=c.k 2 2 := rfl
  have h18 : v18 (actualInput N z c)=c.k 3 0 := rfl
  have h19 : v19 (actualInput N z c)=c.k 3 1 := rfl
  have h20 : v20 (actualInput N z c)=c.k 3 2 := rfl
  simp only [CoreIIAffineEvent.observable,CoreIIAffinePhysical.observable,KAMCoreIICubicEndpoint.value_k000,KAMCoreIICubicEndpoint.row_k000,KAMCoreIICubicEndpoint.value_k001,KAMCoreIICubicEndpoint.row_k001,KAMCoreIICubicEndpoint.value_k011,KAMCoreIICubicEndpoint.row_k011,KAMCoreIICubicEndpoint.value_k111,KAMCoreIICubicEndpoint.row_k111,
    KAMCoreIICubicObservable198.weight_k000,KAMCoreIICubicObservable198.weight_k001,KAMCoreIICubicObservable198.weight_k011,KAMCoreIICubicObservable198.weight_k111,Fin.sum_univ_three,v1548,v1549,v1550,v1551,v1552,v1553,v1554,v1555,v1556,v1557,v1558,v1559,v1560,v1561,v1562,v1563,v1564,v1565,v1566,v1567,v1568,v1569,v1570,v1571,v1572,v1573,v1574,v1575,v1576,v1577,v1578,v1579,v1580,v1581,v1582,h9,h10,h11,h12,h13,h14,h15,h16,h17,h18,h19,h20,
    Matrix.cons_val_zero,Matrix.cons_val_succ,Matrix.cons_val_fin_one,
    Matrix.cons_val_one,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail,
    Function.comp_apply,Fin.succ_zero_eq_one,
    Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat]
  ring

theorem observable_mem (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii) (z : ℂ) (c : Coordinates m) :
    CoreIIAffineEvent.observable (actualInput N z c) ∈ KAMCoreIICubicEndpoint.combined := by
  erw [observable_actual]
  exact CoreIIAffinePhysical.observable_mem m hm c

end ABCFlow.KAM.CoreIIAffineBinding
