/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalStepChecker

/-! Direct linked position/direction boxes for the actual spatial derivative.
Position certificates may be shared verbatim between transported columns. -/
set_option autoImplicit false
namespace ABCFlow.VariationalTrace
abbrev Box := JetChecker.Box

def finishPosition (X : Box) : List VariationalStepCertificate → Box
  | [] => X
  | c :: cs => finishPosition c.position.outputBox cs
def finishDirection (U : Box) : List VariationalStepCertificate → Box
  | [] => U
  | c :: cs => finishDirection c.outputDirectionBox cs
def elapsed : List VariationalStepCertificate → ℚ
  | [] => 0
  | c :: cs => c.position.time + elapsed cs
def check (X U : Box) : List VariationalStepCertificate → Bool
  | [] => true
  | c :: cs => decide (∀ i : Fin 3, (X i).Included (c.position.initialBox i)) &&
      (decide (∀ i : Fin 3, (U i).Included (c.directionBox i)) &&
        (c.check && check c.position.outputBox c.outputDirectionBox cs))

theorem sound (X U : Box) (cs : List VariationalStepCertificate)
    (hc : check X U cs = true) (x u : Space)
    (hx : ∀ i, x i ∈ X i) (hu : ∀ i, u i ∈ U i) :
    (∀ i, coverFlow (elapsed cs : ℝ) x i ∈ finishPosition X cs i) ∧
    (∀ i, flowDerivative (elapsed cs : ℝ) x u i ∈ finishDirection U cs i) := by
  induction cs generalizing X U x u with
  | nil => simpa [elapsed, finishPosition, finishDirection] using And.intro hx hu
  | cons c cs ih =>
    simp only [check, Bool.and_eq_true] at hc
    have hX : ∀ i, (X i).Included (c.position.initialBox i) := of_decide_eq_true hc.1
    have hU : ∀ i, (U i).Included (c.directionBox i) := of_decide_eq_true hc.2.1
    have hxp := fun i => RationalInterval.mem_of_included (hX i) (hx i)
    have hup := fun i => RationalInterval.mem_of_included (hU i) (hu i)
    have hp := c.position.sound (VariationalStepCertificate.position_checked hc.2.2.1) x hxp
    have hd := c.sound hc.2.2.1 x u hxp hup
    rw [elapsed, Rat.cast_add, add_comm (c.position.time : ℝ), Flow.map_add,
      flowDerivative_add, ContinuousLinearMap.comp_apply]
    exact ih c.position.outputBox c.outputDirectionBox hc.2.2.2 _ _ hp hd

end ABCFlow.VariationalTrace
