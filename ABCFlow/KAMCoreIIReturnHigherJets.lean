/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIReturnContext
import ABCFlow.KAMCoreIIReturnFirstJets
import ABCFlow.HigherJetFrameTimeProjection

/-! Same-point higher inputs for the concrete core-II raw-return converter.
The nominal framed H/K memberships remain explicit numerical obligations.
The leading projections retain frame correlation before signed-time padding. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIIReturnHigherJets

open KAMCoreIIFrameTrace

def world (H : JetChecker.Box) : JetChecker.Box :=
  frameBox KAMCoreIIC0.Family.state199.remainderFrame H

def secondRadius (a b : Fin 2) (H : JetChecker.Box) : ℚ :=
  TransportedSecondVariationalChecker.remainderRadius 0
    (CoreIIReturnFirstJets.nominalWorld a) (CoreIIReturnFirstJets.nominalWorld b) (world H) CoreIIReturnFirstJets.signedDisplacement

def source2Box (a b : Fin 2) (H : JetChecker.Box) : JetChecker.Box := fun i =>
  TrigInterval.piBounds.mul ((world H i).pad (secondRadius a b H))

def projectedH (a b i : Fin 2) (H : JetChecker.Box) : RationalInterval :=
  (projection (CoreIIReturnContext.context.rows i) KAMCoreIIC0.Family.state199.remainderFrame H).pad
    (coefficientMagnitude (CoreIIReturnContext.context.rows i) * secondRadius a b H)

def thirdRadius (a b c : Fin 2) (Hab Hac Hbc K : JetChecker.Box) : ℚ :=
  TransportedThirdVariationalChecker.remainderRadius 0
    (CoreIIReturnFirstJets.nominalWorld a) (CoreIIReturnFirstJets.nominalWorld b) (CoreIIReturnFirstJets.nominalWorld c)
    (world Hab) (world Hac) (world Hbc) (world K) CoreIIReturnFirstJets.signedDisplacement

def projectedK (a b c i : Fin 2) (Hab Hac Hbc K : JetChecker.Box) : RationalInterval :=
  (projection (CoreIIReturnContext.context.rows i) KAMCoreIIC0.Family.state199.remainderFrame K).pad
    (coefficientMagnitude (CoreIIReturnContext.context.rows i) * thirdRadius a b c Hab Hac Hbc K)

theorem source2_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000)) (a b : Fin 2) (H : JetChecker.Box)
    (hH : FrameMem KAMCoreIIC0.Family.state199.remainderFrame H
      (flowHessian (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b))) :
    ScaledFlowJointInterval.Mem (source2Box a b H)
      (ReturnEventJet.source2 .ii T m (fluxAxis a) (fluxAxis b)) := by
  rw [SourcePhysicalJets.source2_eq]
  intro i
  have hh := HigherVariationalTimePad.hessian_time_pad_mem
    (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
    (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b)
    CoreIIReturnFirstJets.displacement_small (CoreIIReturnFirstJets.displacement_mem T hT)
    (CoreIIReturnFirstJets.nominal_mem m hm a).world_mem (CoreIIReturnFirstJets.nominal_mem m hm b).world_mem hH.world_mem i
  rw [show (KAMCoreIIC0.Family.centerTime : ℝ) + (T - (KAMCoreIIC0.Family.centerTime : ℝ)) = T by ring] at hh
  exact RationalInterval.mul_mem TrigInterval.pi_mem hh

theorem projectedH_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000)) (a b i : Fin 2) (H : JetChecker.Box)
    (hH : FrameMem KAMCoreIIC0.Family.state199.remainderFrame H
      (flowHessian (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b))) :
    dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
      (flowHessian T (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b)) ∈ projectedH a b i H := by
  have hh := HigherJetFrameTimeProjection.hessian_mem
    (KAMCoreIIC0.Family.centerTime : ℝ)
    (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
    (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b)
    (CoreIIReturnContext.rows_mem m hm i) KAMCoreIIC0.Family.state199.remainderFrame hH
    CoreIIReturnFirstJets.displacement_small (CoreIIReturnFirstJets.displacement_mem T hT)
    (CoreIIReturnFirstJets.nominal_mem m hm a).world_mem (CoreIIReturnFirstJets.nominal_mem m hm b).world_mem
  simpa only [projectedH, secondRadius, world, CoreIIReturnFirstJets.nominalWorld,
    show (KAMCoreIIC0.Family.centerTime : ℝ) + (T - (KAMCoreIIC0.Family.centerTime : ℝ)) = T by ring] using hh

theorem projectedK_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (T : ℝ)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000)) (a b c i : Fin 2)
    (Hab Hac Hbc K : JetChecker.Box)
    (hab : FrameMem KAMCoreIIC0.Family.state199.remainderFrame Hab
      (flowHessian (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b)))
    (hac : FrameMem KAMCoreIIC0.Family.state199.remainderFrame Hac
      (flowHessian (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] c)))
    (hbc : FrameMem KAMCoreIIC0.Family.state199.remainderFrame Hbc
      (flowHessian (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] b) (![e₁ .ii,e₂ .ii] c)))
    (hK : FrameMem KAMCoreIIC0.Family.state199.remainderFrame K
      (flowThirdDerivative (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b) (![e₁ .ii,e₂ .ii] c))) :
    dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
      (flowThirdDerivative T (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b) (![e₁ .ii,e₂ .ii] c)) ∈
      projectedK a b c i Hab Hac Hbc K := by
  have hh := HigherJetFrameTimeProjection.third_mem
    (KAMCoreIIC0.Family.centerTime : ℝ)
    (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
    (Real.pi • chart .ii m)
    (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b) (![e₁ .ii,e₂ .ii] c)
    (CoreIIReturnContext.rows_mem m hm i) KAMCoreIIC0.Family.state199.remainderFrame hK
    CoreIIReturnFirstJets.displacement_small (CoreIIReturnFirstJets.displacement_mem T hT)
    (CoreIIReturnFirstJets.nominal_mem m hm a).world_mem (CoreIIReturnFirstJets.nominal_mem m hm b).world_mem
    (CoreIIReturnFirstJets.nominal_mem m hm c).world_mem hab.world_mem hac.world_mem hbc.world_mem
  simpa only [projectedK, thirdRadius, world, CoreIIReturnFirstJets.nominalWorld,
    show (KAMCoreIIC0.Family.centerTime : ℝ) + (T - (KAMCoreIIC0.Family.centerTime : ℝ)) = T by ring] using hh

end ABCFlow.KAM.CoreIIReturnHigherJets

