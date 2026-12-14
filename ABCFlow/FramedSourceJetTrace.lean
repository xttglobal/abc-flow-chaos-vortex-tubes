/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FramedHigherJetStep
import ABCFlow.SourceJet3

/-! A compact finite certificate for all nine two-direction flow jets.
One basis and three pure pair tables are shared by the four cubic channels.
All gates are finite; soundness is uniform over the complete doubleton source
and every incoming packet. Numerical instances are not supplied here. -/

set_option autoImplicit false
noncomputable section
namespace ABCFlow

structure SourceJet3Box where
  u : JetChecker.Box
  v : JetChecker.Box
  h00 : JetChecker.Box
  h01 : JetChecker.Box
  h11 : JetChecker.Box
  k000 : JetChecker.Box
  k001 : JetChecker.Box
  k011 : JetChecker.Box
  k111 : JetChecker.Box
  deriving DecidableEq

def SourceJet3Box.Mem (Z : SourceJet3Box) (B : Fin 3 → RationalVector) (j : SourceJet3) : Prop :=
  FrameMem B Z.u j.u ∧ FrameMem B Z.v j.v ∧
  FrameMem B Z.h00 j.h00 ∧ FrameMem B Z.h01 j.h01 ∧ FrameMem B Z.h11 j.h11 ∧
  FrameMem B Z.k000 j.k000 ∧ FrameMem B Z.k001 j.k001 ∧
  FrameMem B Z.k011 j.k011 ∧ FrameMem B Z.k111 j.k111

structure FrameCubicData where
  order : ℕ
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table

def FrameCubicData.on (d : FrameCubicData) (b : FrameJetBasis)
    (U V W Huv Huw Hvw : JetChecker.Box) (ab ac bc : FramePairData) : FrameCubicForcing :=
  ⟨b, U, V, W, Huv, Huw, Hvw, ab, ac, bc, d.order, d.sinTable, d.cosTable⟩

structure FramedSourceJetStep (m : ℕ) where
  context : FramedJetContext m
  input : SourceJet3Box
  output : SourceJet3Box
  pair00 : FramePairData
  pair01 : FramePairData
  pair11 : FramePairData
  cubic000 : FrameCubicData
  cubic001 : FrameCubicData
  cubic011 : FrameCubicData
  cubic111 : FrameCubicData
  offsetRadius : ℚ
  uRadius : ℚ
  vRadius : ℚ

namespace FramedSourceJetStep

def tangentU {m : ℕ} (c : FramedSourceJetStep m) : DoubletonTangent m :=
  ⟨c.context.step, c.input.u, c.output.u, c.context.transfer, c.offsetRadius, c.uRadius⟩
def tangentV {m : ℕ} (c : FramedSourceJetStep m) : DoubletonTangent m :=
  ⟨c.context.step, c.input.v, c.output.v, c.context.transfer, c.offsetRadius, c.vRadius⟩
def second00 {m : ℕ} (c : FramedSourceJetStep m) := c.pair00.on c.context.basis c.input.u c.input.u
def second01 {m : ℕ} (c : FramedSourceJetStep m) := c.pair01.on c.context.basis c.input.u c.input.v
def second11 {m : ℕ} (c : FramedSourceJetStep m) := c.pair11.on c.context.basis c.input.v c.input.v
def third000 {m : ℕ} (c : FramedSourceJetStep m) :=
  c.cubic000.on c.context.basis c.input.u c.input.u c.input.u
    c.input.h00 c.input.h00 c.input.h00 c.pair00 c.pair00 c.pair00
def third001 {m : ℕ} (c : FramedSourceJetStep m) :=
  c.cubic001.on c.context.basis c.input.u c.input.u c.input.v
    c.input.h00 c.input.h01 c.input.h01 c.pair00 c.pair01 c.pair01
def third011 {m : ℕ} (c : FramedSourceJetStep m) :=
  c.cubic011.on c.context.basis c.input.u c.input.v c.input.v
    c.input.h01 c.input.h01 c.input.h11 c.pair01 c.pair01 c.pair11
def third111 {m : ℕ} (c : FramedSourceJetStep m) :=
  c.cubic111.on c.context.basis c.input.v c.input.v c.input.v
    c.input.h11 c.input.h11 c.input.h11 c.pair11 c.pair11 c.pair11

/-- Validity of one framed source jet step: both tangent residual checks, the
second- and third-order step checks, and inclusion of every candidate second- and
third-order coordinate in the output jet. -/
def Valid {m : ℕ} (c : FramedSourceJetStep m) : Prop :=
  DoubletonTangentSemantic.ResidualValid c.tangentU ∧
  DoubletonTangentSemantic.ResidualValid c.tangentV ∧
  c.second00.Valid ∧ c.second01.Valid ∧ c.second11.Valid ∧
  c.third000.Valid ∧ c.third001.Valid ∧ c.third011.Valid ∧ c.third111.Valid ∧
  ∀ i : Fin 3,
    (FramedHigherJetStep.secondCandidate c.context c.second00 c.input.h00 i).Included (c.output.h00 i) ∧
    (FramedHigherJetStep.secondCandidate c.context c.second01 c.input.h01 i).Included (c.output.h01 i) ∧
    (FramedHigherJetStep.secondCandidate c.context c.second11 c.input.h11 i).Included (c.output.h11 i) ∧
    (FramedHigherJetStep.thirdCandidate c.context c.third000 c.input.k000 i).Included (c.output.k000 i) ∧
    (FramedHigherJetStep.thirdCandidate c.context c.third001 c.input.k001 i).Included (c.output.k001 i) ∧
    (FramedHigherJetStep.thirdCandidate c.context c.third011 c.input.k011 i).Included (c.output.k011 i) ∧
    (FramedHigherJetStep.thirdCandidate c.context c.third111 c.input.k111 i).Included (c.output.k111 i)

instance {m : ℕ} (c : FramedSourceJetStep m) : Decidable c.Valid := by unfold Valid; infer_instance

theorem jets_sound {m : ℕ} (c : FramedSourceJetStep m) (hc : c.context.Accepted) (hv : c.Valid)
    {ξ : Fin m → ℝ} {y : Space} {j : SourceJet3}
    (hy : c.context.step.input.MemAt ξ y) (hj : c.input.Mem c.context.step.input.remainderFrame j) :
    c.output.Mem c.context.step.output.remainderFrame
      (SourceJet3.advance (c.context.step.position.time : ℝ) y j) := by
  obtain ⟨hU,hV,h00,h01,h11,h000,h001,h011,h111,ho⟩ := hv
  obtain ⟨hu,hv,hH00,hH01,hH11,hK000,hK001,hK011,hK111⟩ := hj
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact DoubletonTangentSemantic.sound c.tangentU hc.1 (c.context.center_bounds hc) hU hy hu
  · exact DoubletonTangentSemantic.sound c.tangentV hc.1 (c.context.center_bounds hc) hV hy hv
  · exact FramedHigherJetStep.second_sound c.context hc c.second00 rfl h00 _ _
      (fun i => (ho i).1) hy hu hu hH00
  · exact FramedHigherJetStep.second_sound c.context hc c.second01 rfl h01 _ _
      (fun i => (ho i).2.1) hy hu hv hH01
  · exact FramedHigherJetStep.second_sound c.context hc c.second11 rfl h11 _ _
      (fun i => (ho i).2.2.1) hy hv hv hH11
  · exact FramedHigherJetStep.third_sound c.context hc c.third000 rfl h000 _ _
      (fun i => (ho i).2.2.2.1) hy hu hu hu hH00 hH00 hH00 hK000
  · exact FramedHigherJetStep.third_sound c.context hc c.third001 rfl h001 _ _
      (fun i => (ho i).2.2.2.2.1) hy hu hu hv hH00 hH01 hH01 hK001
  · exact FramedHigherJetStep.third_sound c.context hc c.third011 rfl h011 _ _
      (fun i => (ho i).2.2.2.2.2.1) hy hu hv hv hH01 hH01 hH11 hK011
  · exact FramedHigherJetStep.third_sound c.context hc c.third111 rfl h111 _ _
      (fun i => (ho i).2.2.2.2.2.2) hy hv hv hv hH11 hH11 hH11 hK111

theorem sound {m : ℕ} (c : FramedSourceJetStep m) (hc : c.context.Accepted) (hv : c.Valid)
    {ξ : Fin m → ℝ} {y : Space} {j : SourceJet3}
    (hy : c.context.step.input.MemAt ξ y) (hj : c.input.Mem c.context.step.input.remainderFrame j) :
    c.context.step.output.MemAt ξ (coverFlow (c.context.step.position.time : ℝ) y) ∧
      c.output.Mem c.context.step.output.remainderFrame
        (SourceJet3.advance (c.context.step.position.time : ℝ) y j) :=
  ⟨c.context.step.sound hc.1 hy, c.jets_sound hc hv hy hj⟩

end FramedSourceJetStep

namespace FramedSourceJetTrace

def finishState {m : ℕ} (D : Doubleton m) : List (FramedSourceJetStep m) → Doubleton m
  | [] => D
  | c::cs => finishState c.context.step.output cs
def finishBoxes {m : ℕ} (Z : SourceJet3Box) : List (FramedSourceJetStep m) → SourceJet3Box
  | [] => Z
  | c::cs => finishBoxes c.output cs
def elapsed {m : ℕ} : List (FramedSourceJetStep m) → ℚ
  | [] => 0
  | c::cs => elapsed cs + c.context.step.position.time
def Accepted {m : ℕ} (D : Doubleton m) (Z : SourceJet3Box) : List (FramedSourceJetStep m) → Prop
  | [] => True
  | c::cs => D=c.context.step.input ∧ Z=c.input ∧ c.context.Accepted ∧ c.Valid ∧
      Accepted c.context.step.output c.output cs

/-- The same source parameter and original directions survive every step.
Input H/K are actual accumulated derivatives, never reset at an interior step. -/
theorem actual_sound {m : ℕ} (D : Doubleton m) (Z : SourceJet3Box)
    (cs : List (FramedSourceJetStep m)) (hc : Accepted D Z cs)
    {ξ : Fin m → ℝ} (t : ℝ) (x a b : Space)
    (hx : D.MemAt ξ (coverFlow t x))
    (hj : Z.Mem D.remainderFrame (SourceJet3.actual t x a b)) :
    (finishState D cs).MemAt ξ (coverFlow ((elapsed cs : ℝ)+t) x) ∧
      (finishBoxes Z cs).Mem (finishState D cs).remainderFrame
        (SourceJet3.actual ((elapsed cs : ℝ)+t) x a b) := by
  induction cs generalizing D Z t with
  | nil => simpa only [finishState, finishBoxes, elapsed, Rat.cast_zero, zero_add] using And.intro hx hj
  | cons c cs ih =>
    obtain ⟨hD,hZ,hcontext,hvalid,hrest⟩ := hc
    subst D
    subst Z
    have h := c.sound hcontext hvalid hx hj
    rw [← Flow.map_add, SourceJet3.advance_actual] at h
    have htail := ih c.context.step.output c.output hrest ((c.context.step.position.time : ℝ)+t) h.1 h.2
    simpa only [finishState, finishBoxes, elapsed, Rat.cast_add, add_assoc] using htail

theorem initial_sound {m : ℕ} (D : Doubleton m) (Z : SourceJet3Box)
    (cs : List (FramedSourceJetStep m)) (hc : Accepted D Z cs)
    {ξ : Fin m → ℝ} (x a b : Space) (hx : D.MemAt ξ x)
    (hj : Z.Mem D.remainderFrame (SourceJet3.initial a b)) :
    (finishState D cs).MemAt ξ (coverFlow (elapsed cs : ℝ) x) ∧
      (finishBoxes Z cs).Mem (finishState D cs).remainderFrame
        (SourceJet3.actual (elapsed cs : ℝ) x a b) := by
  simpa using actual_sound D Z cs hc (ξ := ξ) 0 x a b
    (by simpa using hx) (by simpa using hj)

end FramedSourceJetTrace
end ABCFlow

