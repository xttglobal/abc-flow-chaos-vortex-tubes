/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledFlowJointInterval
import ABCFlow.KAMRawReturnProjection
import ABCFlow.DifferentialDeck
import ABCFlow.EventInterval

/-! Interval semantics at the actual closing event of the same core-II orbit.
Initial-point trigonometric boxes apply to the endpoint tensors only through
the supplied deck closure. The event-time denominator is physical and positive;
the normal convention and the factor pi are kept explicit. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.EventJointInterval

open RationalInterval ScaledFlowJointInterval

def eventBox (U : Box) : RationalInterval := ((U 0).neg.add (U 1).neg).add (U 2)

def timeBox (P Speed : RationalInterval) (U : Box) : RationalInterval :=
  ((eventBox U).neg.mul P).dividePositive Speed

private theorem closing_point {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii)) :
    Real.pi • ReturnEventJet.endpoint .ii T m =
      Real.pi • chart .ii m + deck (winding .ii) := by
  rw [ReturnEventJet.endpoint, fixedTimeSource, hclose, smul_add, pi_smul_scaledDeck]

private theorem closing_field {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii)) :
    scaledField (ReturnEventJet.endpoint .ii T m) = scaledField (chart .ii m) := by
  rw [ReturnEventJet.endpoint, fixedTimeSource, hclose, scaledField_deck]

theorem event_mem {U : Box} {u : Space} (hu : Mem U u) : coreIIEvent u ∈ eventBox U := by
  have he : coreIIEvent u = (-u 0 + -u 1) + u 2 := by
    simp [coreIIEvent, normal]
    <;> ring
  rw [he]
  exact RationalInterval.add_mem
    (RationalInterval.add_mem (neg_mem (hu 0)) (neg_mem (hu 1))) (hu 2)

theorem time_mem {P Speed : RationalInterval} {U : Box} {f u : Space}
    (hp : Real.pi ∈ P) (hpos : 0 < Speed.lo) (hs : coreIIEvent f ∈ Speed)
    (hu : Mem U u) :
    -normal .ii u / normal .ii (Real.pi⁻¹ • f) ∈ timeBox P Speed U := by
  have hspeed : coreIIEvent f ≠ 0 :=
    (lt_of_lt_of_le (by exact_mod_cast hpos) hs.1).ne'
  rw [RawReturnProjection.time_functional f u hspeed]
  exact dividePositive_mem hpos (mul_mem (neg_mem (event_mem hu)) hp) hs

theorem closed_joint2_mem {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    {S C F U V : Box} {A B : RationalInterval} {a b : ℝ} {u v : Space}
    (hS : Mem S (fun i => Real.sin ((Real.pi • chart .ii m) i)))
    (hC : Mem C (fun i => Real.cos ((Real.pi • chart .ii m) i)))
    (hf : Mem F (scaledField (chart .ii m)))
    (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (ScaledFlowJointInterval.joint2 S C F A U B V)
      (ReturnEventJet.joint2 .ii T m (a,u) (b,v)) := by
  rw [ReturnEventJet.joint2, scaledFlow_joint_second_zero]
  simp only [closing_point hclose, jacobian_deck, closing_field hclose]
  exact joint2_mem hS hC hf ha hu hb hv

theorem closed_joint3_mem {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    {P A B Cc : RationalInterval} {S C F U V W : Box} {a b c : ℝ} {u v w : Space}
    (hp : Real.pi ∈ P)
    (hS : Mem S (fun i => Real.sin ((Real.pi • chart .ii m) i)))
    (hC : Mem C (fun i => Real.cos ((Real.pi • chart .ii m) i)))
    (hf : Mem F (scaledField (chart .ii m))) (hc : c ∈ Cc) (hw : Mem W w)
    (ha : a ∈ A) (hu : Mem U u) (hb : b ∈ B) (hv : Mem V v) :
    Mem (ScaledFlowJointInterval.joint3 P S C F Cc W A U B V)
      (ReturnEventJet.joint3 .ii T m (c,w) (a,u) (b,v)) := by
  rw [ReturnEventJet.joint3, scaledFlow_joint_third_zero]
  simp only [closing_point hclose, jacobian_deck, hessian_deck, closing_field hclose]
  exact joint3_mem hp hS hC hf hc hw ha hu hb hv

theorem time1_mem {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    {P Speed : RationalInterval} {U : Box} (v : Plane)
    (hp : Real.pi ∈ P) (hpos : 0 < Speed.lo)
    (hs : coreIIEvent (field (Real.pi • chart .ii m)) ∈ Speed)
    (hu : Mem U (ReturnEventJet.source1 .ii T m v)) :
    ReturnEventJet.time1 .ii T m v ∈ timeBox P Speed U := by
  rw [ReturnEventJet.time1, ReturnEventJet.speed, RawReturnProjection.closing_velocity hclose]
  exact time_mem hp hpos hs hu

theorem time2_mem {m : Plane} {T : ℝ}
    (hclose : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    {P Speed : RationalInterval} {R : Box} (u v : Plane)
    (hp : Real.pi ∈ P) (hpos : 0 < Speed.lo)
    (hs : coreIIEvent (field (Real.pi • chart .ii m)) ∈ Speed)
    (hR : Mem R (ReturnEventJet.remainder2 .ii T m u v)) :
    ReturnEventJet.time2 .ii T m u v ∈ timeBox P Speed R := by
  rw [ReturnEventJet.time2, ReturnEventJet.speed, RawReturnProjection.closing_velocity hclose]
  exact time_mem hp hpos hs hR

end ABCFlow.KAM.EventJointInterval

