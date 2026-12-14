/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIReturnHigherJets
import ABCFlow.KAMCanonicalPacketBounds
import ABCFlow.FramedSourceJetTrace

/-! Bind the seven ordered nominal higher channels to one actual return map.
Numerical nominal memberships and final finite packet inclusions are explicit.
No raw higher-return membership or twist conclusion is assumed. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIIRawHigherPacket

open KAMCoreIIFrameTrace CoreIIReturnHigherJets

def second (a b i : Fin 2) (H : JetChecker.Box) : RationalInterval :=
  RawPacketAssembly.rawSecond CoreIIReturnContext.context i (projectedH a b i H)
    (CoreIIReturnFirstJets.returnWorld a) (CoreIIReturnFirstJets.returnWorld b)

def third (a b c i : Fin 2) (Hab Hac Hbc K : JetChecker.Box) : RationalInterval :=
  RawPacketAssembly.rawThird CoreIIReturnContext.context i (projectedK a b c i Hab Hac Hbc K)
    (CoreIIReturnFirstJets.returnWorld a) (CoreIIReturnFirstJets.returnWorld b)
    (CoreIIReturnFirstJets.returnWorld c)
    (source2Box a b Hab) (source2Box a c Hac) (source2Box b c Hbc)

def hessians (Z : SourceJet3Box) : Fin 3 → FluxJetBounds.PlaneBox :=
  ![fun i => second 0 0 i Z.h00, fun i => second 0 1 i Z.h01,
    fun i => second 1 1 i Z.h11]

def cubics (Z : SourceJet3Box) : Fin 4 → FluxJetBounds.PlaneBox :=
  ![fun i => third 0 0 0 i Z.h00 Z.h00 Z.h00 Z.k000,
    fun i => third 0 0 1 i Z.h00 Z.h01 Z.h01 Z.k001,
    fun i => third 0 1 1 i Z.h01 Z.h01 Z.h11 Z.k011,
    fun i => third 1 1 1 i Z.h11 Z.h11 Z.h11 Z.k111]

variable {m : Plane} {T : ℝ}
variable (hm : m ∈ recordedFixedBox .ii)
variable (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
  (1238586462637/100000000000))
variable (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
variable (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
include hm hT hJ hclose

theorem second_mem (a b i : Fin 2) (H : JetChecker.Box)
    (hH : FrameMem KAMCoreIIC0.Family.state199.remainderFrame H
      (flowHessian (KAMCoreIIC0.Family.centerTime : ℝ) (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b))) :
    LocalJet.second N.returnMap m (fluxAxis a) (fluxAxis b) i ∈ second a b i H :=
  RawPacketAssembly.rawSecond_mem (CoreIIReturnContext.valid m hm) hclose N hJ a b i
    (CoreIIReturnFirstJets.source1_mem m hm T hT a)
    (CoreIIReturnFirstJets.source1_mem m hm T hT b)
    (projectedH_mem m hm T hT a b i H hH)

theorem third_mem (a b c i : Fin 2) (Hab Hac Hbc K : JetChecker.Box)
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
    LocalJet.third N.returnMap m (fluxAxis a) (fluxAxis b) (fluxAxis c) i ∈
      third a b c i Hab Hac Hbc K :=
  RawPacketAssembly.rawThird_mem (CoreIIReturnContext.valid m hm) hclose N hJ a b c i
    (CoreIIReturnFirstJets.source1_mem m hm T hT a)
    (CoreIIReturnFirstJets.source1_mem m hm T hT b)
    (CoreIIReturnFirstJets.source1_mem m hm T hT c)
    (source2_mem m hm T hT a b Hab hab) (source2_mem m hm T hT a c Hac hac)
    (source2_mem m hm T hT b c Hbc hbc)
    (projectedK_mem m hm T hT a b c i Hab Hac Hbc K hab hac hbc hK)

theorem higher_mem (Z : SourceJet3Box)
    (hZ : Z.Mem KAMCoreIIC0.Family.state199.remainderFrame
      (SourceJet3.actual (KAMCoreIIC0.Family.centerTime : ℝ)
        (Real.pi • chart .ii m) (e₁ .ii) (e₂ .ii))) :
    (∀ j, FluxJetBounds.Mem (N.rawHessian j) (hessians Z j)) ∧
    (∀ j, FluxJetBounds.Mem (N.rawCubic j) (cubics Z j)) := by
  obtain ⟨_,_,h00,h01,h11,k000,k001,k011,k111⟩ := hZ
  constructor
  · intro j i
    fin_cases j
    · exact second_mem hm hT N hJ hclose 0 0 i Z.h00 h00
    · exact second_mem hm hT N hJ hclose 0 1 i Z.h01 h01
    · exact second_mem hm hT N hJ hclose 1 1 i Z.h11 h11
  · intro j i
    fin_cases j
    · exact third_mem hm hT N hJ hclose 0 0 0 i Z.h00 Z.h00 Z.h00 Z.k000 h00 h00 h00 k000
    · exact third_mem hm hT N hJ hclose 0 0 1 i Z.h00 Z.h01 Z.h01 Z.k001 h00 h01 h01 k001
    · exact third_mem hm hT N hJ hclose 0 1 1 i Z.h01 Z.h01 Z.h11 Z.k011 h01 h01 h11 k011
    · exact third_mem hm hT N hJ hclose 1 1 1 i Z.h11 Z.h11 Z.h11 Z.k111 h11 h11 h11 k111

theorem packet_mem (Z : SourceJet3Box)
    (hZ : Z.Mem KAMCoreIIC0.Family.state199.remainderFrame
      (SourceJet3.actual (KAMCoreIIC0.Family.centerTime : ℝ)
        (Real.pi • chart .ii m) (e₁ .ii) (e₂ .ii)))
    (P : CanonicalPacketBounds.Packet)
    (hA : ∀ j, FluxJetBounds.Mem (N.rawColumn j) (P.A j))
    (hH : ∀ j i, (hessians Z j i).Included (P.H j i))
    (hK : ∀ j i, (cubics Z j i).Included (P.K j i)) : P.Mem N := by
  obtain ⟨hh,hk⟩ := higher_mem hm hT N hJ hclose Z hZ
  exact ⟨hA, fun j i => RationalInterval.mem_of_included (hH j i) (hh j i),
    fun j i => RationalInterval.mem_of_included (hK j i) (hk j i)⟩

end ABCFlow.KAM.CoreIIRawHigherPacket

