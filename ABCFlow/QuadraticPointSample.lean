/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticEvaluation

/-!
A short scalar position certificate samples a retained quadratic trace at
one exact source parameter. This avoids repeating the full variational
trace when evaluating the many centers used by an event-image certificate.
-/

set_option autoImplicit false

namespace ABCFlow

structure QuadraticPointSample where
  parameter : Fin 2 → ℚ
  step : FlowStepCertificate

namespace QuadraticPointSample

def Valid (c : QuadraticPointSample) (D : QuadraticDoubleton) : Prop :=
  ∀ i : Fin 3, (D.pointBox c.parameter i).Included (c.step.initialBox i)

instance (c : QuadraticPointSample) (D : QuadraticDoubleton) : Decidable (c.Valid D) := by
  unfold Valid
  infer_instance

def check (c : QuadraticPointSample) (D : QuadraticDoubleton) : Bool :=
  c.step.check && decide (c.Valid D)

theorem check_of_parts (c : QuadraticPointSample) (D : QuadraticDoubleton)
    (hs : c.step.check = true) (hi : c.Valid D) : c.check D = true := by
  rw [check, Bool.and_eq_true]
  exact ⟨hs, decide_eq_true hi⟩

theorem sound (c : QuadraticPointSample) (D : QuadraticDoubleton) (hc : c.check D = true)
    {y : Space} (hy : D.MemAt (fun j => (c.parameter j : ℝ)) y) :
    ∀ i, coverFlow (c.step.time : ℝ) y i ∈ c.step.outputBox i := by
  simp only [check, Bool.and_eq_true] at hc
  have hv : c.Valid D := of_decide_eq_true hc.2
  exact c.step.sound hc.1 y (fun i => RationalInterval.mem_of_included (hv i)
    (QuadraticDoubleton.pointBox_mem hy i))

theorem shifted_sound (c : QuadraticPointSample) (D : QuadraticDoubleton) (hc : c.check D = true)
    {a : ℝ} {x : Space} (hx : D.MemAt (fun j => (c.parameter j : ℝ)) (coverFlow a x)) :
    ∀ i, coverFlow (a + c.step.time) x i ∈ c.step.outputBox i := by
  have hh := c.sound D hc hx
  simpa only [← Flow.map_add, add_comm a] using hh

end QuadraticPointSample
end ABCFlow
