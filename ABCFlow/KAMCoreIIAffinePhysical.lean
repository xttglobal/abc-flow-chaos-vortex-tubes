/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIReturnHigherJets
import ABCFlow.KAMCoreIIJetFinal198Actual
import ABCFlow.KAMCoreIICubicEndpoint

/-! Actual shared endpoint coordinates and signed time differences.  The same
coordinates feed both the affine event calculation and the cubic observable.
No independent choice or reboxing of a cubic channel is made. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIIAffinePhysical
open KAMCoreIIFrameTrace

abbrev nominalTime : ℝ := (KAMCoreIIC0.Family.centerTime : ℝ)
abbrev frame := KAMCoreIIC0.Family.state199.remainderFrame
abbrev boxes := KAMCoreIIJetStep198.output
def axis (a : Fin 2) : Space := ![e₁ .ii,e₂ .ii] a
def pair : Fin 3 → Fin 2 × Fin 2 := ![(0,0),(0,1),(1,1)]
def triple : Fin 4 → Fin 2 × Fin 2 × Fin 2 := ![(0,0,0),(0,0,1),(0,1,1),(1,1,1)]
def Hbox : Fin 3 → JetChecker.Box := ![boxes.h00,boxes.h01,boxes.h11]
def Kbox : Fin 4 → JetChecker.Box := ![boxes.k000,boxes.k001,boxes.k011,boxes.k111]
def H (t : ℝ) (m : Plane) (j : Fin 3) : Space :=
  flowHessian t (Real.pi • chart .ii m) (axis (pair j).1) (axis (pair j).2)
def K (t : ℝ) (m : Plane) (j : Fin 4) : Space :=
  flowThirdDerivative t (Real.pi • chart .ii m)
    (axis (triple j).1) (axis (triple j).2.1) (axis (triple j).2.2)
def row (m : Plane) (i : Fin 2) : Space := RawReturnProjection.row (field (Real.pi • chart .ii m)) i
def hRadius (j : Fin 3) : ℚ := CoreIIReturnHigherJets.secondRadius (pair j).1 (pair j).2 (Hbox j)
def kRadius : Fin 4 → ℚ := ![
  CoreIIReturnHigherJets.thirdRadius 0 0 0 (Hbox 0) (Hbox 0) (Hbox 0) (Kbox 0),
  CoreIIReturnHigherJets.thirdRadius 0 0 1 (Hbox 0) (Hbox 1) (Hbox 1) (Kbox 1),
  CoreIIReturnHigherJets.thirdRadius 0 1 1 (Hbox 1) (Hbox 1) (Hbox 2) (Kbox 2),
  CoreIIReturnHigherJets.thirdRadius 1 1 1 (Hbox 2) (Hbox 2) (Hbox 2) (Kbox 3)]
def errorH (m : Plane) (T : ℝ) (j : Fin 3) : Space := H T m j-H nominalTime m j
def projectedErrorH (m : Plane) (T : ℝ) (j : Fin 3) (i : Fin 2) : ℝ :=
  dot (row m i) (H T m j)-dot (row m i) (H nominalTime m j)
def projectedErrorK (m : Plane) (T : ℝ) (j : Fin 4) (i : Fin 2) : ℝ :=
  dot (row m i) (K T m j)-dot (row m i) (K nominalTime m j)

theorem source_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    ∃ ξ, KAMCoreIIC0.Family.state0.MemAt ξ (Real.pi • chart .ii m) := by
  obtain ⟨v,hv,hvm⟩ := coreIIParam_preimage m hm
  have h := KAMCoreIIC0.Family.initial_mem v hv
  rw [coreIIStart,hvm] at h
  exact ⟨v,h⟩

theorem nominal_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    boxes.Mem frame (SourceJet3.actual nominalTime (Real.pi • chart .ii m) (e₁ .ii) (e₂ .ii)) := by
  obtain ⟨ξ,hξ⟩ := source_mem m hm
  simpa only [nominalTime,KAMCoreIIC0.Family.centerTime,Rat.cast_div,Rat.cast_ofNat,e₁,e₂]
    using (KAMCoreIIJetFinal198.actual_point_and_jets_mem hξ).2

theorem H_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (j : Fin 3) :
    FrameMem frame (Hbox j) (H nominalTime m j) := by
  obtain ⟨_,_,h00,h01,h11,_,_,_,_⟩ := nominal_mem m hm
  fin_cases j
  · exact h00
  · exact h01
  · exact h11

theorem K_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (j : Fin 4) :
    FrameMem frame (Kbox j) (K nominalTime m j) := by
  obtain ⟨_,_,_,_,_,h000,h001,h011,h111⟩ := nominal_mem m hm
  fin_cases j
  · exact h000
  · exact h001
  · exact h011
  · exact h111

theorem errorH_le (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000))
    (j : Fin 3) (i : Fin 3) : |errorH m T j i| ≤ (hRadius j : ℝ) := by
  have h := HigherVariationalTimePad.second_error
    (coverFlow nominalTime (Real.pi • chart .ii m))
    (flowDerivative nominalTime (Real.pi • chart .ii m) (axis (pair j).1))
    (flowDerivative nominalTime (Real.pi • chart .ii m) (axis (pair j).2))
    (H nominalTime m j) CoreIIReturnFirstJets.displacement_small
    (CoreIIReturnFirstJets.displacement_mem T hT)
    (CoreIIReturnFirstJets.nominal_mem m hm (pair j).1).world_mem
    (CoreIIReturnFirstJets.nominal_mem m hm (pair j).2).world_mem (H_mem m hm j).world_mem i
  simp only [H, TimeTaylor.transportedSecondImage_flow, sub_add_cancel] at h
  exact h

theorem projectedErrorH_le (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000))
    (j : Fin 3) (i : Fin 2) : |projectedErrorH m T j i| ≤
      ((coefficientMagnitude (CoreIIReturnContext.context.rows i)*hRadius j : ℚ) : ℝ) :=
  dot_error_le (row m i) (CoreIIReturnContext.rows_mem m hm i) _ _ (errorH_le m hm T hT j)

theorem errorK_le (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000))
    (j : Fin 4) (i : Fin 3) : |K T m j i-K nominalTime m j i| ≤ (kRadius j : ℝ) := by
  have hgen (a b c : Fin 2) (Hab Hac Hbc Q : JetChecker.Box)
      (hab : FrameMem frame Hab (flowHessian nominalTime (Real.pi • chart .ii m) (axis a) (axis b)))
      (hac : FrameMem frame Hac (flowHessian nominalTime (Real.pi • chart .ii m) (axis a) (axis c)))
      (hbc : FrameMem frame Hbc (flowHessian nominalTime (Real.pi • chart .ii m) (axis b) (axis c)))
      (hq : FrameMem frame Q (flowThirdDerivative nominalTime (Real.pi • chart .ii m) (axis a) (axis b) (axis c))) :
      |flowThirdDerivative T (Real.pi • chart .ii m) (axis a) (axis b) (axis c) i-
        flowThirdDerivative nominalTime (Real.pi • chart .ii m) (axis a) (axis b) (axis c) i| ≤
          (CoreIIReturnHigherJets.thirdRadius a b c Hab Hac Hbc Q : ℝ) := by
    have h := HigherVariationalTimePad.third_error
      (coverFlow nominalTime (Real.pi • chart .ii m))
      (flowDerivative nominalTime (Real.pi • chart .ii m) (axis a))
      (flowDerivative nominalTime (Real.pi • chart .ii m) (axis b))
      (flowDerivative nominalTime (Real.pi • chart .ii m) (axis c))
      _ _ _ _ CoreIIReturnFirstJets.displacement_small (CoreIIReturnFirstJets.displacement_mem T hT)
      (CoreIIReturnFirstJets.nominal_mem m hm a).world_mem
      (CoreIIReturnFirstJets.nominal_mem m hm b).world_mem
      (CoreIIReturnFirstJets.nominal_mem m hm c).world_mem
      hab.world_mem hac.world_mem hbc.world_mem hq.world_mem i
    simpa only [TimeTaylor.transportedThirdImage_flow,sub_add_cancel,
      CoreIIReturnHigherJets.thirdRadius,CoreIIReturnHigherJets.world,
      CoreIIReturnFirstJets.nominalWorld,frame] using! h
  fin_cases j
  · exact hgen 0 0 0 _ _ _ _ (H_mem m hm 0) (H_mem m hm 0) (H_mem m hm 0) (K_mem m hm 0)
  · exact hgen 0 0 1 _ _ _ _ (H_mem m hm 0) (H_mem m hm 1) (H_mem m hm 1) (K_mem m hm 1)
  · exact hgen 0 1 1 _ _ _ _ (H_mem m hm 1) (H_mem m hm 1) (H_mem m hm 2) (K_mem m hm 2)
  · exact hgen 1 1 1 _ _ _ _ (H_mem m hm 2) (H_mem m hm 2) (H_mem m hm 2) (K_mem m hm 3)

theorem projectedErrorK_le (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000))
    (j : Fin 4) (i : Fin 2) : |projectedErrorK m T j i| ≤
      ((coefficientMagnitude (CoreIIReturnContext.context.rows i)*kRadius j : ℚ) : ℝ) :=
  dot_error_le (row m i) (CoreIIReturnContext.rows_mem m hm i) _ _ (errorK_le m hm T hT j)

structure Coordinates (m : Plane) where
  h : Fin 3 → Space
  k : Fin 4 → Space
  h_mem : ∀ j i, h j i ∈ Hbox j i
  k_mem : ∀ j i, k j i ∈ Kbox j i
  h_eq : ∀ j, H nominalTime m j = affineCombination frame (h j)
  k_eq : ∀ j, K nominalTime m j = affineCombination frame (k j)

theorem coordinates_exist (m : Plane) (hm : m ∈ recordedFixedBox .ii) : Nonempty (Coordinates m) := by
  classical
  choose h hh he using H_mem m hm
  choose k hk ke using K_mem m hm
  exact ⟨⟨h,k,hh,hk,he,ke⟩⟩

def observable {m : Plane} (c : Coordinates m) : ℝ :=
  KAMCoreIICubicEndpoint.value_k000 (c.k 0)+KAMCoreIICubicEndpoint.value_k001 (c.k 1)+
  KAMCoreIICubicEndpoint.value_k011 (c.k 2)+KAMCoreIICubicEndpoint.value_k111 (c.k 3)

theorem observable_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (c : Coordinates m) :
    observable c ∈ KAMCoreIICubicEndpoint.combined := by
  obtain ⟨ξ,hξ⟩ := source_mem m hm
  have ht : nominalTime = KAMCoreIICubicEndpoint.nominalTime := by
    norm_num [nominalTime,KAMCoreIIC0.Family.centerTime,KAMCoreIICubicEndpoint.nominalTime]
  apply KAMCoreIICubicEndpoint.combined_bound hξ (c.k 0) (c.k 1) (c.k 2) (c.k 3)
  · have he := c.k_eq 0
    rw [ht] at he
    exact he
  · have he := c.k_eq 1
    rw [ht] at he
    exact he
  · have he := c.k_eq 2
    rw [ht] at he
    exact he
  · have he := c.k_eq 3
    rw [ht] at he
    exact he


end ABCFlow.KAM.CoreIIAffinePhysical
