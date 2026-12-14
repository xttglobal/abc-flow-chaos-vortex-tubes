/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalStepChecker

/-! Endpoint derivative bounds with an order independent of the position
certificate. No derivative tube is checked or asserted by this interface. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow

structure EndpointVariation where
  position : FlowStepCertificate
  order : ℕ
  directionBox : JetChecker.Box
  outputBox : JetChecker.Box
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table

namespace EndpointVariation

def Valid (c : EndpointVariation) : Prop :=
  c.order ≤ c.position.order ∧
    TrigInterval.magnitude (RationalInterval.point c.position.time) < 1/2 ∧
    VariationalChecker.Valid c.order c.position.sinTable c.position.cosTable c.sinTable c.cosTable ∧
    (∀ i : Fin 3,
      ((c.position.cosTable 0 i).mul (c.directionBox i)).Included (c.sinTable 0 i) ∧
      (((c.position.sinTable 0 i).neg).mul (c.directionBox i)).Included (c.cosTable 0 i)) ∧
    ∀ i : Fin 3, (VariationalChecker.step (c.order+1) c.directionBox c.sinTable c.cosTable
      (RationalInterval.point c.position.time) i).Included (c.outputBox i)

instance (c : EndpointVariation) : Decidable c.Valid := by
  unfold Valid
  infer_instance

theorem position_prefix (c : EndpointVariation) (hp : c.position.check = true) (hv : c.Valid) :
    JetChecker.check c.order c.position.sinTable c.position.cosTable = true := by
  have hh := hp
  simp only [FlowStepCertificate.check, Bool.and_eq_true] at hh
  have hj := JetChecker.valid_of_check hh.2.1
  apply decide_eq_true
  intro n hn i
  exact hj n (Finset.mem_range.mpr ((Finset.mem_range.mp hn).trans_le hv.1)) i

theorem sound (c : EndpointVariation) (hp : c.position.check = true) (hv : c.Valid)
    (x u : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    (hu : ∀ i, u i ∈ c.directionBox i) :
    ∀ i, flowDerivative (c.position.time : ℝ) x u i ∈ c.outputBox i := by
  obtain ⟨hs,hc⟩ := c.position.input_enclosures hp x hx
  have hds (i : Fin 3) : Real.cos (x i)*u i ∈ c.sinTable 0 i :=
    RationalInterval.mem_of_included (hv.2.2.2.1 i).1 (RationalInterval.mul_mem (hc i) (hu i))
  have hdc (i : Fin 3) : -Real.sin (x i)*u i ∈ c.cosTable 0 i :=
    RationalInterval.mem_of_included (hv.2.2.2.1 i).2
      (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hu i))
  intro i
  exact RationalInterval.mem_of_included (hv.2.2.2.2 i)
    (VariationalChecker.step_mem (c.position_prefix hp hv) (decide_eq_true hv.2.2.1)
      x u hu hs hc hds hdc (n := c.order+1) le_rfl hv.2.1
      (RationalInterval.mem_point c.position.time) i)

end EndpointVariation
end ABCFlow
