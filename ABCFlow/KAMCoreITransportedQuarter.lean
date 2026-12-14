/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EndpointHessian
import ABCFlow.TransportedSecondVariationalChecker
import ABCFlow.TransportedThirdVariationalChecker

/-! Direct higher-jet certificates for the short core-I quarter trace.
The accepted position and first-variation certificates are shared verbatim.
Incoming curvature and cubic variation stay in the constant coefficients and
all transported remainder terms. No frame or fresh position integration is
needed for this interface. Actual finite certificates remain separate. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreITransportedQuarter
open JetChecker

structure Pair where
  left : EndpointVariation
  right : EndpointVariation
  same_position : right.position = left.position
  order : ℕ
  incoming : Box
  sinTable : Table
  cosTable : Table
  output : Box

namespace Pair

def Valid (c : Pair) : Prop :=
  c.order ≤ c.left.order ∧ c.order ≤ c.right.order ∧
  SecondVariationalChecker.Valid c.order c.left.position.sinTable c.left.position.cosTable
    c.left.sinTable c.left.cosTable c.right.sinTable c.right.cosTable c.sinTable c.cosTable ∧
  (∀ i : Fin 3,
    (((((c.left.position.sinTable 0 i).neg).mul (c.left.directionBox i)).mul
      (c.right.directionBox i)).add
      ((c.left.position.cosTable 0 i).mul (c.incoming i))).Included (c.sinTable 0 i) ∧
    (((((c.left.position.cosTable 0 i).neg).mul (c.left.directionBox i)).mul
      (c.right.directionBox i)).add
      (((c.left.position.sinTable 0 i).neg).mul (c.incoming i))).Included (c.cosTable 0 i)) ∧
  ∀ i : Fin 3,
    (TransportedSecondVariationalChecker.step (c.order+1) c.left.directionBox c.right.directionBox
      c.incoming c.sinTable c.cosTable (RationalInterval.point c.left.position.time) i).Included
        (c.output i)

instance (c : Pair) : Decidable c.Valid := by unfold Valid; infer_instance

theorem jets_mem (c : Pair) (hp : c.left.position.check = true)
    (hl : c.left.Valid) (hr : c.right.Valid) (hv : c.Valid)
    (x u v z : Space) (hx : ∀ i, x i ∈ c.left.position.initialBox i)
    (hu : ∀ i, u i ∈ c.left.directionBox i) (hw : ∀ i, v i ∈ c.right.directionBox i)
    (hz : ∀ i, z i ∈ c.incoming i) :
    ∀ n ≤ c.order, ∀ i,
      TimeJets.sinTransportedSecond n x u v z i ∈ c.sinTable n i ∧
      TimeJets.cosTransportedSecond n x u v z i ∈ c.cosTable n i := by
  obtain ⟨hs,hc⟩ := c.left.position.input_enclosures hp x hx
  have hcheck := hp
  simp only [FlowStepCertificate.check, Bool.and_eq_true] at hcheck
  have hJ := JetChecker.jets_mem (JetChecker.valid_of_check hcheck.2.1) x hs hc
  have hA := c.left.jets_mem hp hl x u hx hu
  have hB := c.right.jets_mem (by simpa only [c.same_position] using hp) hr x v
    (by simpa only [c.same_position] using hx) hw
  apply TransportedSecondVariationalChecker.variations_mem hv.2.2.1 x u v z
  · intro n hn i
    exact hJ n (hn.trans (hv.1.trans hl.1)) i
  · intro n hn i
    exact hA n (hn.trans hv.1) i
  · intro n hn i
    exact hB n (hn.trans hv.2.1) i
  · intro i
    exact RationalInterval.mem_of_included (hv.2.2.2.1 i).1
      (RationalInterval.add_mem
        (RationalInterval.mul_mem
          (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hu i)) (hw i))
        (RationalInterval.mul_mem (hc i) (hz i)))
  · intro i
    apply RationalInterval.mem_of_included (hv.2.2.2.1 i).2
    have h := RationalInterval.add_mem
      (RationalInterval.mul_mem
        (RationalInterval.mul_mem (RationalInterval.neg_mem (hc i)) (hu i)) (hw i))
      (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hz i))
    simpa only [sub_eq_add_neg, neg_mul] using h

theorem sound (c : Pair) (hp : c.left.position.check = true)
    (hl : c.left.Valid) (hr : c.right.Valid) (hv : c.Valid)
    (x u v z : Space) (hx : ∀ i, x i ∈ c.left.position.initialBox i)
    (hu : ∀ i, u i ∈ c.left.directionBox i) (hw : ∀ i, v i ∈ c.right.directionBox i)
    (hz : ∀ i, z i ∈ c.incoming i) :
    ∀ i, TimeTaylor.transportedSecondImage (c.left.position.time : ℝ) x u v z i ∈ c.output i := by
  intro i
  exact RationalInterval.mem_of_included (hv.2.2.2.2 i)
    (TransportedSecondVariationalChecker.step_mem x u v z (c.jets_mem hp hl hr hv x u v z hx hu hw hz)
      hu hw hz (n := c.order+1) le_rfl hl.2.1 (RationalInterval.mem_point c.left.position.time) i)

end Pair

structure Triple where
  ab : Pair
  ac : Pair
  bc : Pair
  ac_left : ac.left = ab.left
  bc_left : bc.left = ab.right
  bc_right : bc.right = ac.right
  order : ℕ
  incoming : Box
  sinTable : Table
  cosTable : Table
  output : Box

namespace Triple

def tables (c : Triple) : ThirdVariationalChecker.Tables where
  S := c.ab.left.position.sinTable
  C := c.ab.left.position.cosTable
  AS := c.ab.left.sinTable
  AC := c.ab.left.cosTable
  BS := c.ab.right.sinTable
  BC := c.ab.right.cosTable
  CS := c.ac.right.sinTable
  CC := c.ac.right.cosTable
  ABS := c.ab.sinTable
  ABC := c.ab.cosTable
  ACS := c.ac.sinTable
  ACC := c.ac.cosTable
  BCS := c.bc.sinTable
  BCC := c.bc.cosTable
  TS := c.sinTable
  TC := c.cosTable

def mixed (c : Triple) (i : Fin 3) : RationalInterval :=
  (((c.ab.incoming i).mul (c.ac.right.directionBox i)).add
    ((c.ac.incoming i).mul (c.ab.right.directionBox i))).add
    ((c.bc.incoming i).mul (c.ab.left.directionBox i))

def initialSin (c : Triple) (i : Fin 3) : RationalInterval :=
  ((((((c.ab.left.position.cosTable 0 i).neg).mul (c.ab.left.directionBox i)).mul
    (c.ab.right.directionBox i)).mul (c.ac.right.directionBox i)).add
    (((c.ab.left.position.sinTable 0 i).neg).mul (c.mixed i))).add
    ((c.ab.left.position.cosTable 0 i).mul (c.incoming i))

def initialCos (c : Triple) (i : Fin 3) : RationalInterval :=
  (((((c.ab.left.position.sinTable 0 i).mul (c.ab.left.directionBox i)).mul
    (c.ab.right.directionBox i)).mul (c.ac.right.directionBox i)).add
    (((c.ab.left.position.cosTable 0 i).neg).mul (c.mixed i))).add
    (((c.ab.left.position.sinTable 0 i).neg).mul (c.incoming i))

def Valid (c : Triple) : Prop :=
  c.order ≤ c.ab.order ∧ c.order ≤ c.ac.order ∧ c.order ≤ c.bc.order ∧
  ThirdVariationalChecker.Valid c.order c.tables ∧
  (∀ i : Fin 3, (c.initialSin i).Included (c.sinTable 0 i) ∧
    (c.initialCos i).Included (c.cosTable 0 i)) ∧
  ∀ i : Fin 3,
    (TransportedThirdVariationalChecker.step (c.order+1)
      c.ab.left.directionBox c.ab.right.directionBox c.ac.right.directionBox
      c.ab.incoming c.ac.incoming c.bc.incoming c.incoming c.sinTable c.cosTable
      (RationalInterval.point c.ab.left.position.time) i).Included (c.output i)

instance (c : Triple) : Decidable c.Valid := by unfold Valid; infer_instance

theorem jets_mem (c : Triple) (hp : c.ab.left.position.check = true)
    (ha : c.ab.left.Valid) (hb : c.ab.right.Valid) (hc : c.ac.right.Valid)
    (hab : c.ab.Valid) (hac : c.ac.Valid) (hbc : c.bc.Valid) (hv : c.Valid)
    (x u v w huv huw hvw q : Space) (hx : ∀ i, x i ∈ c.ab.left.position.initialBox i)
    (hu : ∀ i, u i ∈ c.ab.left.directionBox i) (hvdir : ∀ i, v i ∈ c.ab.right.directionBox i)
    (hw : ∀ i, w i ∈ c.ac.right.directionBox i)
    (huv_mem : ∀ i, huv i ∈ c.ab.incoming i) (huw_mem : ∀ i, huw i ∈ c.ac.incoming i)
    (hvw_mem : ∀ i, hvw i ∈ c.bc.incoming i) (hq : ∀ i, q i ∈ c.incoming i) :
    ∀ n ≤ c.order, ∀ i,
      TimeJets.sinTransportedThird n x u v w huv huw hvw q i ∈ c.sinTable n i ∧
      TimeJets.cosTransportedThird n x u v w huv huw hvw q i ∈ c.cosTable n i := by
  obtain ⟨hs,hcos⟩ := c.ab.left.position.input_enclosures hp x hx
  have hcheck := hp
  simp only [FlowStepCertificate.check, Bool.and_eq_true] at hcheck
  have hJ := JetChecker.jets_mem (JetChecker.valid_of_check hcheck.2.1) x hs hcos
  have hA := c.ab.left.jets_mem hp ha x u hx hu
  have hB := c.ab.right.jets_mem (by simpa only [c.ab.same_position] using hp) hb x v
    (by simpa only [c.ab.same_position] using hx) hvdir
  have hC := c.ac.right.jets_mem
    (by simpa only [c.ac.same_position, c.ac_left] using hp) hc x w
    (by simpa only [c.ac.same_position, c.ac_left] using hx) hw
  have hAB := c.ab.jets_mem hp ha hb hab x u v huv hx hu hvdir huv_mem
  have hAC := c.ac.jets_mem (by simpa only [c.ac_left] using hp)
    (by simpa only [c.ac_left] using ha) hc hac x u w huw
    (by simpa only [c.ac_left] using hx) (by simpa only [c.ac_left] using hu) hw huw_mem
  have hBC := c.bc.jets_mem (by simpa only [c.bc_left, c.ab.same_position] using hp)
    (by simpa only [c.bc_left] using hb) (by simpa only [c.bc_right] using hc) hbc x v w hvw
    (by simpa only [c.bc_left, c.ab.same_position] using hx)
    (by simpa only [c.bc_left] using hvdir) (by simpa only [c.bc_right] using hw) hvw_mem
  have hmixed (i : Fin 3) : huv i*w i + huw i*v i + hvw i*u i ∈ c.mixed i :=
    RationalInterval.add_mem
      (RationalInterval.add_mem (RationalInterval.mul_mem (huv_mem i) (hw i))
        (RationalInterval.mul_mem (huw_mem i) (hvdir i))) (RationalInterval.mul_mem (hvw_mem i) (hu i))
  apply TransportedThirdVariationalChecker.variations_mem (d := c.tables) hv.2.2.2.1
    x u v w huv huw hvw q
  · intro n hn i
    exact hJ n (hn.trans (hv.1.trans (hab.1.trans ha.1))) i
  · intro n hn i
    exact hA n (hn.trans (hv.1.trans hab.1)) i
  · intro n hn i
    exact hB n (hn.trans (hv.1.trans hab.2.1)) i
  · intro n hn i
    exact hC n (hn.trans (hv.2.1.trans hac.2.1)) i
  · intro n hn i
    exact hAB n (hn.trans hv.1) i
  · intro n hn i
    exact hAC n (hn.trans hv.2.1) i
  · intro n hn i
    exact hBC n (hn.trans hv.2.2.1) i
  · intro i
    apply RationalInterval.mem_of_included (hv.2.2.2.2.1 i).1
    have h := RationalInterval.add_mem
      (RationalInterval.add_mem
        (RationalInterval.mul_mem (RationalInterval.mul_mem
          (RationalInterval.mul_mem (RationalInterval.neg_mem (hcos i)) (hu i)) (hvdir i)) (hw i))
        (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hmixed i)))
      (RationalInterval.mul_mem (hcos i) (hq i))
    simpa only [initialSin, sub_eq_add_neg, neg_mul] using h
  · intro i
    apply RationalInterval.mem_of_included (hv.2.2.2.2.1 i).2
    have h := RationalInterval.add_mem
      (RationalInterval.add_mem
        (RationalInterval.mul_mem (RationalInterval.mul_mem
          (RationalInterval.mul_mem (hs i) (hu i)) (hvdir i)) (hw i))
        (RationalInterval.mul_mem (RationalInterval.neg_mem (hcos i)) (hmixed i)))
      (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hq i))
    simpa only [initialCos, sub_eq_add_neg, neg_mul] using h

theorem sound (c : Triple) (hp : c.ab.left.position.check = true)
    (ha : c.ab.left.Valid) (hb : c.ab.right.Valid) (hc : c.ac.right.Valid)
    (hab : c.ab.Valid) (hac : c.ac.Valid) (hbc : c.bc.Valid) (hv : c.Valid)
    (x u v w huv huw hvw q : Space) (hx : ∀ i, x i ∈ c.ab.left.position.initialBox i)
    (hu : ∀ i, u i ∈ c.ab.left.directionBox i) (hvdir : ∀ i, v i ∈ c.ab.right.directionBox i)
    (hw : ∀ i, w i ∈ c.ac.right.directionBox i)
    (huv_mem : ∀ i, huv i ∈ c.ab.incoming i) (huw_mem : ∀ i, huw i ∈ c.ac.incoming i)
    (hvw_mem : ∀ i, hvw i ∈ c.bc.incoming i) (hq : ∀ i, q i ∈ c.incoming i) :
    ∀ i, TimeTaylor.transportedThirdImage (c.ab.left.position.time : ℝ)
      x u v w huv huw hvw q i ∈ c.output i := by
  intro i
  exact RationalInterval.mem_of_included (hv.2.2.2.2.2 i)
    (TransportedThirdVariationalChecker.step_mem x u v w huv huw hvw q
      (c.jets_mem hp ha hb hc hab hac hbc hv x u v w huv huw hvw q hx hu hvdir hw
        huv_mem huw_mem hvw_mem hq)
      hu hvdir hw huv_mem huw_mem hvw_mem hq (n := c.order+1) le_rfl ha.2.1
      (RationalInterval.mem_point c.ab.left.position.time) i)

end Triple
end ABCFlow.KAM.CoreITransportedQuarter

