/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowStepChecker
import ABCFlow.VariationalChecker
import ABCFlow.VariationalODE

/-!
# Complete rational variational-step certificates

Each certificate includes a checked position step, a box of initial vectors,
and differentiated coefficient tables. Acceptance encloses the actual
derivative applied to every vector of that box, at every state of the
position box. A separate output encloses the whole physical-time window.
-/

set_option autoImplicit false

namespace ABCFlow

structure VariationalStepCertificate where
  position : FlowStepCertificate
  directionBox : JetChecker.Box
  outputDirectionBox : JetChecker.Box
  tubeDirectionBox : JetChecker.Box
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table

namespace VariationalStepCertificate

def InputValid (c : VariationalStepCertificate) : Prop := ∀ i : Fin 3,
  ((c.position.cosTable 0 i).mul (c.directionBox i)).Included (c.sinTable 0 i) ∧
    (((c.position.sinTable 0 i).neg).mul (c.directionBox i)).Included (c.cosTable 0 i)

def OutputValid (c : VariationalStepCertificate) : Prop := ∀ i : Fin 3,
  (VariationalChecker.step (c.position.order + 1) c.directionBox c.sinTable c.cosTable
    (RationalInterval.point c.position.time) i).Included (c.outputDirectionBox i)

def TubeValid (c : VariationalStepCertificate) : Prop := ∀ i : Fin 3,
  (VariationalChecker.step (c.position.order + 1) c.directionBox c.sinTable c.cosTable
    ⟨0, c.position.time⟩ i).Included (c.tubeDirectionBox i)

def Valid (c : VariationalStepCertificate) : Prop :=
  TrigInterval.magnitude (RationalInterval.point c.position.time) < 1 / 2 ∧
    TrigInterval.magnitude ⟨0, c.position.time⟩ < 1 / 2 ∧
    VariationalChecker.Valid c.position.order c.position.sinTable c.position.cosTable c.sinTable c.cosTable ∧
    c.InputValid ∧ c.OutputValid ∧ c.TubeValid

instance (c : VariationalStepCertificate) : Decidable c.Valid := by
  unfold Valid InputValid OutputValid TubeValid
  infer_instance

def check (c : VariationalStepCertificate) : Bool := c.position.check && decide c.Valid

theorem position_checked {c : VariationalStepCertificate} (h : c.check = true) :
    c.position.check = true := by
  simp only [check, Bool.and_eq_true] at h
  exact h.1

theorem valid_of_check {c : VariationalStepCertificate} (h : c.check = true) : c.Valid := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem input_enclosures (c : VariationalStepCertificate) (h : c.check = true) (x u : Space)
    (hx : ∀ i, x i ∈ c.position.initialBox i) (hu : ∀ i, u i ∈ c.directionBox i) :
    (∀ i, Real.cos (x i) * u i ∈ c.sinTable 0 i) ∧
      (∀ i, -Real.sin (x i) * u i ∈ c.cosTable 0 i) := by
  obtain ⟨hs, hc⟩ := c.position.input_enclosures (position_checked h) x hx
  have hv := (valid_of_check h).2.2.2.1
  exact ⟨fun i => RationalInterval.mem_of_included (hv i).1 (RationalInterval.mul_mem (hc i) (hu i)),
    fun i => RationalInterval.mem_of_included (hv i).2
      (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hu i))⟩

private theorem position_jets_checked {c : VariationalStepCertificate} (h : c.check = true) :
    JetChecker.check c.position.order c.position.sinTable c.position.cosTable = true := by
  have hp := position_checked h
  simp only [FlowStepCertificate.check, Bool.and_eq_true] at hp
  exact hp.2.1

/-- The output encloses the actual spatial derivative at physical time
`c.position.time` throughout the full input box and direction box. -/
theorem sound (c : VariationalStepCertificate) (h : c.check = true) (x u : Space)
    (hx : ∀ i, x i ∈ c.position.initialBox i) (hu : ∀ i, u i ∈ c.directionBox i) :
    ∀ i, flowDerivative (c.position.time : ℝ) x u i ∈ c.outputDirectionBox i := by
  obtain ⟨hs, hc⟩ := c.position.input_enclosures (position_checked h) x hx
  obtain ⟨hds, hdc⟩ := c.input_enclosures h x u hx hu
  have hv := valid_of_check h
  intro i
  exact RationalInterval.mem_of_included (hv.2.2.2.2.1 i)
    (VariationalChecker.step_mem (position_jets_checked h) (decide_eq_true hv.2.2.1)
      x u hu hs hc hds hdc (n := c.position.order + 1) le_rfl hv.1
      (RationalInterval.mem_point c.position.time) i)

/-- No sampling is used: every derivative in the complete step's time
window is enclosed. -/
theorem tube_sound (c : VariationalStepCertificate) (h : c.check = true) (x u : Space)
    (hx : ∀ i, x i ∈ c.position.initialBox i) (hu : ∀ i, u i ∈ c.directionBox i)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.time : ℝ)) :
    ∀ i, flowDerivative t x u i ∈ c.tubeDirectionBox i := by
  obtain ⟨hs, hc⟩ := c.position.input_enclosures (position_checked h) x hx
  obtain ⟨hds, hdc⟩ := c.input_enclosures h x u hx hu
  have hv := valid_of_check h
  intro i
  exact RationalInterval.mem_of_included (hv.2.2.2.2.2 i)
    (VariationalChecker.step_mem (position_jets_checked h) (decide_eq_true hv.2.2.1)
      x u hu hs hc hds hdc (n := c.position.order + 1) le_rfl hv.2.1
      (show t ∈ (⟨0, c.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩) i)

end VariationalStepCertificate
end ABCFlow
