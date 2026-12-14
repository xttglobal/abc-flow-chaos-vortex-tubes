/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMEventJointInterval

/-! Assemble actual raw return derivatives from true-time source enclosures
and correlated physical projections. The highest event-time derivative is
eliminated by the accepted projector. No raw return enclosure is a premise. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.RawPacketAssembly

open RationalInterval ScaledFlowJointInterval

structure Context where
  piBox : RationalInterval
  speedBox : RationalInterval
  sine : Box
  cosine : Box
  fieldBox : Box
  rows : Fin 2 → Box

structure Context.Valid (C : Context) (m : Plane) : Prop where
  pi_mem : Real.pi ∈ C.piBox
  speed_pos : 0 < C.speedBox.lo
  speed_mem : coreIIEvent (field (Real.pi • chart .ii m)) ∈ C.speedBox
  sine_mem : Mem C.sine (fun i => Real.sin ((Real.pi • chart .ii m) i))
  cosine_mem : Mem C.cosine (fun i => Real.cos ((Real.pi • chart .ii m) i))
  field_mem : Mem C.fieldBox (scaledField (chart .ii m))
  rows_mem : ∀ i, Mem (C.rows i) (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)

def firstTime (C : Context) (U : Box) : RationalInterval :=
  EventJointInterval.timeBox C.piBox C.speedBox U

def pairJoint (C : Context) (U V : Box) : Box :=
  joint2 C.sine C.cosine C.fieldBox (firstTime C U) U (firstTime C V) V

def secondTime (C : Context) (U V H : Box) : RationalInterval :=
  EventJointInterval.timeBox C.piBox C.speedBox (add H (pairJoint C U V))

def cubicJoint (C : Context) (W U V : Box) : Box :=
  joint3 C.piBox C.sine C.cosine C.fieldBox
    (firstTime C W) W (firstTime C U) U (firstTime C V) V

def leftMixed (C : Context) (U V H W : Box) : Box :=
  joint2 C.sine C.cosine C.fieldBox (secondTime C U V H) H (firstTime C W) W

def rightMixed (C : Context) (W U V H : Box) : Box :=
  joint2 C.sine C.cosine C.fieldBox (firstTime C W) W (secondTime C U V H) H

def dotBox (A U : Box) : RationalInterval :=
  (((point 0).add ((A 0).mul (U 0))).add ((A 1).mul (U 1))).add ((A 2).mul (U 2))

theorem dotBox_mem {A U : Box} {a u : Space} (ha : Mem A a) (hu : Mem U u) :
    KAMCoreIIFrameTrace.dot a u ∈ dotBox A U := by
  have h := RationalInterval.add_mem (RationalInterval.add_mem
    (RationalInterval.add_mem (mem_point 0) (mul_mem (ha 0) (hu 0)))
    (mul_mem (ha 1) (hu 1))) (mul_mem (ha 2) (hu 2))
  simpa only [dotBox, KAMCoreIIFrameTrace.dot, Fin.sum_univ_three, Rat.cast_zero, zero_add] using h

def rawSecond (C : Context) (i : Fin 2) (L : RationalInterval) (U V : Box) : RationalInterval :=
  (C.piBox.mul L).add (dotBox (C.rows i) (pairJoint C U V))

def rawThird (C : Context) (i : Fin 2) (L : RationalInterval)
    (W U V Hwu Hwv Huv : Box) : RationalInterval :=
  let leading := (C.piBox.mul C.piBox).mul L
  let c3 := dotBox (C.rows i) (cubicJoint C W U V)
  let m1 := dotBox (C.rows i) (leftMixed C W U Hwu V)
  let m2 := dotBox (C.rows i) (rightMixed C U W V Hwv)
  let m3 := dotBox (C.rows i) (rightMixed C W U V Huv)
  (((leading.add c3).add m1).add m2).add m3

variable {m : Plane} {T : ℝ} {C : Context}
variable (hC : C.Valid m)
variable (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
include hC hclose

theorem firstTime_mem {U : Box} {u : Plane}
    (hu : Mem U (ReturnEventJet.source1 .ii T m u)) :
    ReturnEventJet.time1 .ii T m u ∈ firstTime C U :=
  EventJointInterval.time1_mem hclose u hC.pi_mem hC.speed_pos hC.speed_mem hu

theorem pairJoint_mem {U V : Box} {u v : Plane}
    (hu : Mem U (ReturnEventJet.source1 .ii T m u))
    (hv : Mem V (ReturnEventJet.source1 .ii T m v)) :
    Mem (pairJoint C U V) (ReturnEventJet.joint2 .ii T m
      (ReturnEventJet.graph1 .ii T m u) (ReturnEventJet.graph1 .ii T m v)) :=
  EventJointInterval.closed_joint2_mem hclose hC.sine_mem hC.cosine_mem hC.field_mem
    (firstTime_mem hC hclose hu) hu (firstTime_mem hC hclose hv) hv

theorem secondTime_mem {U V H : Box} {u v : Plane}
    (hu : Mem U (ReturnEventJet.source1 .ii T m u))
    (hv : Mem V (ReturnEventJet.source1 .ii T m v))
    (hh : Mem H (ReturnEventJet.source2 .ii T m u v)) :
    ReturnEventJet.time2 .ii T m u v ∈ secondTime C U V H :=
  EventJointInterval.time2_mem hclose u v hC.pi_mem hC.speed_pos hC.speed_mem
    (ScaledFlowJointInterval.add_mem hh (pairJoint_mem hC hclose hu hv))

theorem rawSecond_mem (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (a b i : Fin 2) {U V : Box} {L : RationalInterval}
    (hu : Mem U (ReturnEventJet.source1 .ii T m (fluxAxis a)))
    (hv : Mem V (ReturnEventJet.source1 .ii T m (fluxAxis b)))
    (hl : KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
      (flowHessian T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b)) ∈ L) :
    LocalJet.second N.returnMap m (fluxAxis a) (fluxAxis b) i ∈ rawSecond C i L U V := by
  rw [RawReturnProjection.second_axis N hJ hclose]
  exact RationalInterval.add_mem (mul_mem hC.pi_mem hl)
    (dotBox_mem (hC.rows_mem i) (pairJoint_mem hC hclose hu hv))

theorem rawThird_mem (N : AnalyticAreaReturnNeighborhood .ii m T) (hJ : EventJetData N)
    (w u v i : Fin 2) {W U V Hwu Hwv Huv : Box} {L : RationalInterval}
    (hw : Mem W (ReturnEventJet.source1 .ii T m (fluxAxis w)))
    (hu : Mem U (ReturnEventJet.source1 .ii T m (fluxAxis u)))
    (hv : Mem V (ReturnEventJet.source1 .ii T m (fluxAxis v)))
    (hwu : Mem Hwu (ReturnEventJet.source2 .ii T m (fluxAxis w) (fluxAxis u)))
    (hwv : Mem Hwv (ReturnEventJet.source2 .ii T m (fluxAxis w) (fluxAxis v)))
    (huv : Mem Huv (ReturnEventJet.source2 .ii T m (fluxAxis u) (fluxAxis v)))
    (hl : KAMCoreIIFrameTrace.dot (RawReturnProjection.row (field (Real.pi • chart .ii m)) i)
      (flowThirdDerivative T (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] w) (![e₁ .ii,e₂ .ii] u) (![e₁ .ii,e₂ .ii] v)) ∈ L) :
    LocalJet.third N.returnMap m (fluxAxis w) (fluxAxis u) (fluxAxis v) i ∈
      rawThird C i L W U V Hwu Hwv Huv := by
  have tw := firstTime_mem hC hclose hw
  have tu := firstTime_mem hC hclose hu
  have tv := firstTime_mem hC hclose hv
  have twu := secondTime_mem hC hclose hw hu hwu
  have twv := secondTime_mem hC hclose hw hv hwv
  have tuv := secondTime_mem hC hclose hu hv huv
  have hc3 := EventJointInterval.closed_joint3_mem hclose hC.pi_mem
    hC.sine_mem hC.cosine_mem hC.field_mem tw hw tu hu tv hv
  have hm1 := EventJointInterval.closed_joint2_mem hclose
    hC.sine_mem hC.cosine_mem hC.field_mem twu hwu tv hv
  have hm2 := EventJointInterval.closed_joint2_mem hclose
    hC.sine_mem hC.cosine_mem hC.field_mem tu hu twv hwv
  have hm3 := EventJointInterval.closed_joint2_mem hclose
    hC.sine_mem hC.cosine_mem hC.field_mem tw hw tuv huv
  rw [RawReturnProjection.third_axis N hJ hclose, pow_two]
  exact RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
    (RationalInterval.add_mem (mul_mem (mul_mem hC.pi_mem hC.pi_mem) hl)
      (dotBox_mem (hC.rows_mem i) hc3)) (dotBox_mem (hC.rows_mem i) hm1))
      (dotBox_mem (hC.rows_mem i) hm2)) (dotBox_mem (hC.rows_mem i) hm3)

end ABCFlow.KAM.RawPacketAssembly

