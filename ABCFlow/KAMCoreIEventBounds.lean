/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterBounds
import ABCFlow.KAMCoreEventJets
import ABCFlow.DifferentialDeck
import ABCFlow.EventInterval

/-! Core-I variable-event correction from true-time fixed-source jets.
The physical time is unchanged; the context speed and field are both scaled
by pi inverse, while joint spatial Hessians retain their required pi factor.
The same return neighborhood and its actual event identities are used. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIEventBounds
open RationalInterval ScaledFlowJointInterval

structure Context where
  piBox : RationalInterval
  speedBox : RationalInterval
  sine : Box
  cosine : Box
  fieldBox : Box

structure Context.Valid (C : Context) (m : Plane) : Prop where
  pi_mem : Real.pi ∈ C.piBox
  speed_pos : 0 < C.speedBox.lo
  speed_mem : scaledField (chart .i m) 0 ∈ C.speedBox
  sine_mem : Mem C.sine (fun i => Real.sin ((Real.pi • chart .i m) i))
  cosine_mem : Mem C.cosine (fun i => Real.cos ((Real.pi • chart .i m) i))
  field_mem : Mem C.fieldBox (scaledField (chart .i m))

def time (C : Context) (U : Box) : RationalInterval := (U 0).neg.dividePositive C.speedBox
def project (C : Context) (U : Box) : Fin 2 → RationalInterval :=
  ![(U 1).add ((time C U).mul (C.fieldBox 1)),
    (U 2).add ((time C U).mul (C.fieldBox 2))]

def pairJoint (C : Context) (U V : Box) : Box :=
  joint2 C.sine C.cosine C.fieldBox (time C U) U (time C V) V
def remainder2 (C : Context) (U V H : Box) : Box := add H (pairJoint C U V)
def cubicJoint (C : Context) (W U V : Box) : Box :=
  joint3 C.piBox C.sine C.cosine C.fieldBox (time C W) W (time C U) U (time C V) V
def leftMixed (C : Context) (W U H V : Box) : Box :=
  joint2 C.sine C.cosine C.fieldBox (time C (remainder2 C W U H)) H (time C V) V
def rightMixed (C : Context) (U W V H : Box) : Box :=
  joint2 C.sine C.cosine C.fieldBox (time C U) U (time C (remainder2 C W V H)) H
def remainder3 (C : Context) (W U V Hwu Hwv Huv K : Box) : Box :=
  add (add (add (add K (cubicJoint C W U V)) (leftMixed C W U Hwu V))
    (rightMixed C U W V Hwv)) (rightMixed C W U V Huv)

variable {C : Context} {m : Plane} {T : ℝ}
variable (hC : C.Valid m)
variable (hclose : scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i))
include hC hclose

omit hC in
theorem closing_point : Real.pi • ReturnEventJet.endpoint .i T m =
    Real.pi • chart .i m + deck (winding .i) := by
  rw [ReturnEventJet.endpoint, fixedTimeSource, hclose, smul_add, pi_smul_scaledDeck]

omit hC in
theorem closing_field : ReturnEventJet.velocity .i T m = scaledField (chart .i m) := by
  rw [ReturnEventJet.velocity, ReturnEventJet.endpoint, fixedTimeSource, hclose, scaledField_deck]

theorem time_mem {U : Box} {u : Space} (hu : Mem U u) :
    -normal .i u / ReturnEventJet.speed .i T m ∈ time C U := by
  rw [ReturnEventJet.speed, closing_field hclose]
  exact dividePositive_mem hC.speed_pos (RationalInterval.neg_mem (hu 0)) hC.speed_mem

theorem project_mem {U : Box} {u : Space} (hu : Mem U u) :
    ∀ i, sectionCoordinates .i
      (u + (-normal .i u / ReturnEventJet.speed .i T m) • ReturnEventJet.velocity .i T m) i ∈
      project C U i := by
  have ht := time_mem hC hclose hu
  rw [closing_field hclose]
  intro i
  fin_cases i
  · exact RationalInterval.add_mem (hu 1) (mul_mem ht (hC.field_mem 1))
  · exact RationalInterval.add_mem (hu 2) (mul_mem ht (hC.field_mem 2))

theorem joint2_mem {A B : RationalInterval} {U V : Box} {a b : ℝ} {u v : Space}
    (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (ScaledFlowJointInterval.joint2 C.sine C.cosine C.fieldBox A U B V)
      (ReturnEventJet.joint2 .i T m (a,u) (b,v)) := by
  rw [ReturnEventJet.joint2, scaledFlow_joint_second_zero]
  simp only [closing_point hclose, jacobian_deck]
  have hf : scaledField (ReturnEventJet.endpoint .i T m) = scaledField (chart .i m) :=
    closing_field hclose
  rw [hf]
  exact ScaledFlowJointInterval.joint2_mem hC.sine_mem hC.cosine_mem hC.field_mem ha hu hb hv

theorem joint3_mem {A B D : RationalInterval} {W U V : Box} {a b d : ℝ} {w u v : Space}
    (hd : d ∈ D) (hw : Mem W w) (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (ScaledFlowJointInterval.joint3 C.piBox C.sine C.cosine C.fieldBox D W A U B V)
      (ReturnEventJet.joint3 .i T m (d,w) (a,u) (b,v)) := by
  rw [ReturnEventJet.joint3, scaledFlow_joint_third_zero]
  simp only [closing_point hclose, jacobian_deck, hessian_deck]
  have hf : scaledField (ReturnEventJet.endpoint .i T m) = scaledField (chart .i m) :=
    closing_field hclose
  rw [hf]
  exact ScaledFlowJointInterval.joint3_mem hC.pi_mem hC.sine_mem hC.cosine_mem hC.field_mem hd hw ha hu hb hv

theorem pairJoint_mem {U V : Box} {u v : Plane}
    (hu : Mem U (ReturnEventJet.source1 .i T m u))
    (hv : Mem V (ReturnEventJet.source1 .i T m v)) :
    Mem (pairJoint C U V) (ReturnEventJet.joint2 .i T m
      (ReturnEventJet.graph1 .i T m u) (ReturnEventJet.graph1 .i T m v)) :=
  joint2_mem hC hclose (time_mem hC hclose hu) hu (time_mem hC hclose hv) hv

theorem remainder2_mem {U V H : Box} {u v : Plane}
    (hu : Mem U (ReturnEventJet.source1 .i T m u))
    (hv : Mem V (ReturnEventJet.source1 .i T m v))
    (hh : Mem H (ReturnEventJet.source2 .i T m u v)) :
    Mem (remainder2 C U V H) (ReturnEventJet.remainder2 .i T m u v) :=
  add_mem hh (pairJoint_mem hC hclose hu hv)

theorem remainder3_mem {W U V Hwu Hwv Huv K : Box} {w u v : Plane}
    (hw : Mem W (ReturnEventJet.source1 .i T m w))
    (hu : Mem U (ReturnEventJet.source1 .i T m u))
    (hv : Mem V (ReturnEventJet.source1 .i T m v))
    (hwu : Mem Hwu (ReturnEventJet.source2 .i T m w u))
    (hwv : Mem Hwv (ReturnEventJet.source2 .i T m w v))
    (huv : Mem Huv (ReturnEventJet.source2 .i T m u v))
    (hk : Mem K (ReturnEventJet.source3 .i T m w u v)) :
    Mem (remainder3 C W U V Hwu Hwv Huv K) (ReturnEventJet.remainder3 .i T m w u v) := by
  have tw := time_mem hC hclose hw
  have tu := time_mem hC hclose hu
  have tv := time_mem hC hclose hv
  have twu := time_mem hC hclose (remainder2_mem hC hclose hw hu hwu)
  have twv := time_mem hC hclose (remainder2_mem hC hclose hw hv hwv)
  have tuv := time_mem hC hclose (remainder2_mem hC hclose hu hv huv)
  exact add_mem (add_mem (add_mem (add_mem hk (joint3_mem hC hclose tw hw tu hu tv hv))
    (joint2_mem hC hclose twu hwu tv hv)) (joint2_mem hC hclose tu hu twv hwv))
    (joint2_mem hC hclose tw hw tuv huv)

theorem raw_first_mem (N : AnalyticAreaReturnNeighborhood .i m T) (hJ : EventJetData N)
    {U : Box} {u : Plane} (hu : Mem U (ReturnEventJet.source1 .i T m u)) :
    ∀ i, fderiv ℝ N.returnMap m u i ∈ project C U i := by
  rw [(hJ.first u).2]
  exact project_mem hC hclose hu

theorem raw_second_mem (N : AnalyticAreaReturnNeighborhood .i m T) (hJ : EventJetData N)
    {U V H : Box} {u v : Plane}
    (hu : Mem U (ReturnEventJet.source1 .i T m u))
    (hv : Mem V (ReturnEventJet.source1 .i T m v))
    (hh : Mem H (ReturnEventJet.source2 .i T m u v)) :
    ∀ i, LocalJet.second N.returnMap m u v i ∈ project C (remainder2 C U V H) i := by
  rw [LocalJet.second_eq_iterated, (hJ.second u v).2]
  exact project_mem hC hclose (remainder2_mem hC hclose hu hv hh)

theorem raw_third_mem (N : AnalyticAreaReturnNeighborhood .i m T) (hJ : EventJetData N)
    {W U V Hwu Hwv Huv K : Box} {w u v : Plane}
    (hw : Mem W (ReturnEventJet.source1 .i T m w))
    (hu : Mem U (ReturnEventJet.source1 .i T m u))
    (hv : Mem V (ReturnEventJet.source1 .i T m v))
    (hwu : Mem Hwu (ReturnEventJet.source2 .i T m w u))
    (hwv : Mem Hwv (ReturnEventJet.source2 .i T m w v))
    (huv : Mem Huv (ReturnEventJet.source2 .i T m u v))
    (hk : Mem K (ReturnEventJet.source3 .i T m w u v)) :
    ∀ i, LocalJet.third N.returnMap m w u v i ∈
      project C (remainder3 C W U V Hwu Hwv Huv K) i := by
  rw [LocalJet.third_eq_iterated, (hJ.third w u v).2]
  exact project_mem hC hclose (remainder3_mem hC hclose hw hu hv hwu hwv huv hk)

end ABCFlow.KAM.CoreIEventBounds

