/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIPrecise.Trace
import ABCFlow.KAMSourcePhysicalJets
import ABCFlow.ScaledFlowJointInterval

/-! Actual first-source jets at every certified core-II return time.
Reuse both complete retained first-variation traces, at the same original
point in the full recorded rectangle, then apply signed short-time padding. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIIReturnFirstJets

open KAMCoreIIFrameTrace

def columns : Fin 2 → JetChecker.Box :=
  ![KAMCoreIIPrecise.Column0.finalCoordinateBox, KAMCoreIIPrecise.Column1.finalCoordinateBox]

def nominalWorld (j : Fin 2) : JetChecker.Box :=
  frameBox KAMCoreIIC0.Family.state199.remainderFrame (columns j)

def returnWorld (j : Fin 2) : JetChecker.Box := fun i =>
  (nominalWorld j i).pad (variationalTimePad KAMCoreIIPrecise.delta (nominalWorld j))

def signedDisplacement : RationalInterval := ⟨-KAMCoreIIPrecise.delta, KAMCoreIIPrecise.delta⟩

theorem nominal_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (j : Fin 2) :
    FrameMem KAMCoreIIC0.Family.state199.remainderFrame (columns j)
      (flowDerivative (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] j)) := by
  obtain ⟨v,hv,hvm⟩ := coreIIParam_preimage m hm
  have hstart : coreIIStart v = Real.pi • chart .ii m := by rw [coreIIStart,hvm]
  have hU := KAMCoreIIPrecise.Column0.final_mem v hv
  have hV := KAMCoreIIPrecise.Column1.final_mem v hv
  rw [hstart] at hU hV
  fin_cases j
  · exact hU
  · exact hV

theorem displacement_mem (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000)) :
    T - (KAMCoreIIC0.Family.centerTime : ℝ) ∈ signedDisplacement := by
  change ((-KAMCoreIIPrecise.delta : ℚ) : ℝ) ≤ T - (KAMCoreIIC0.Family.centerTime : ℝ) ∧
    T - (KAMCoreIIC0.Family.centerTime : ℝ) ≤ (KAMCoreIIPrecise.delta : ℝ)
  norm_num only [KAMCoreIIC0.Family.centerTime, KAMCoreIIPrecise.delta,
    Rat.cast_div, Rat.cast_neg, Rat.cast_ofNat]
  constructor <;> linarith [hT.1,hT.2]

theorem displacement_magnitude : TrigInterval.magnitude signedDisplacement =
    KAMCoreIIPrecise.delta := by decide +kernel

theorem displacement_small : TrigInterval.magnitude signedDisplacement < 1/2 := by
  rw [displacement_magnitude]
  decide +kernel

theorem return_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000)) (j : Fin 2) :
    ScaledFlowJointInterval.Mem (returnWorld j)
      (flowDerivative T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] j)) := by
  have hd : |T - (KAMCoreIIC0.Family.centerTime : ℝ)| ≤ (KAMCoreIIPrecise.delta : ℝ) := by
    rw [← displacement_magnitude]
    exact TrigInterval.abs_le_magnitude (displacement_mem T hT)
  exact flowDerivative_time_pad_mem _ _
    (by decide +kernel : 0 ≤ KAMCoreIIPrecise.delta)
    (by decide +kernel : KAMCoreIIPrecise.delta < 1/2) hd
    (nominal_mem m hm j).world_mem

theorem source1_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000)) (j : Fin 2) :
    ScaledFlowJointInterval.Mem (returnWorld j)
      (ReturnEventJet.source1 .ii T m (fluxAxis j)) := by
  rw [SourcePhysicalJets.source1_eq]
  exact return_mem m hm T hT j

end ABCFlow.KAM.CoreIIReturnFirstJets

