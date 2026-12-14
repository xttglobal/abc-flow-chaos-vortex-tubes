/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreITransportedQuarter
import ABCFlow.VariationalTrace
import ABCFlow.HigherVariationalTimePad

/-! Reuse complete accepted first-variation traces at every interior step.
The prefix theorem extracts checked input memberships without rerunning any
earlier numerical gate. Higher certificates then advance the actual Hessian
and cubic of the same original source and coordinate directions. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreITransportedQuarter
open JetChecker

def endpointVariation (c : VariationalStepCertificate) : EndpointVariation where
  position := c.position
  order := c.position.order
  directionBox := c.directionBox
  outputBox := c.outputDirectionBox
  sinTable := c.sinTable
  cosTable := c.cosTable

theorem endpointVariation_valid (c : VariationalStepCertificate) (h : c.check = true) :
    (endpointVariation c).Valid := by
  have hv := VariationalStepCertificate.valid_of_check h
  exact ⟨le_rfl,hv.1,hv.2.2.1,hv.2.2.2.1,hv.2.2.2.2.1⟩

/-- Position and tangent at the input of any retained step, with the exact
prefix elapsed time and the original source and direction held fixed. -/
theorem prefix_input_mem (X U : Box) (cs : List VariationalStepCertificate)
    (hc : VariationalTrace.check X U cs = true) (x u : Space)
    (hx : ∀ i, x i ∈ X i) (hu : ∀ i, u i ∈ U i)
    (n : ℕ) (hn : n < cs.length) :
    (∀ i, coverFlow (VariationalTrace.elapsed (cs.take n) : ℝ) x i ∈
      cs[n].position.initialBox i) ∧
    (∀ i, flowDerivative (VariationalTrace.elapsed (cs.take n) : ℝ) x u i ∈
      cs[n].directionBox i) := by
  induction cs generalizing X U x u n with
  | nil => simp at hn
  | cons c cs ih =>
    simp only [VariationalTrace.check, Bool.and_eq_true] at hc
    have hX : ∀ i : Fin 3, (X i).Included (c.position.initialBox i) := of_decide_eq_true hc.1
    have hU : ∀ i : Fin 3, (U i).Included (c.directionBox i) := of_decide_eq_true hc.2.1
    have hxp := fun i => RationalInterval.mem_of_included (hX i) (hx i)
    have hup := fun i => RationalInterval.mem_of_included (hU i) (hu i)
    cases n with
    | zero =>
      simpa only [List.take_zero, VariationalTrace.elapsed, Rat.cast_zero,
        Flow.map_zero, id_eq, flowDerivative_zero, ContinuousLinearMap.id_apply,
        List.getElem_cons_zero] using And.intro hxp hup
    | succ n =>
      have hp := c.position.sound (VariationalStepCertificate.position_checked hc.2.2.1) x hxp
      have hd := c.sound hc.2.2.1 x u hxp hup
      have hi := ih c.position.outputBox c.outputDirectionBox hc.2.2.2
        (coverFlow (c.position.time : ℝ) x) (flowDerivative (c.position.time : ℝ) x u)
        hp hd n (by simpa using hn)
      simpa only [List.take_succ_cons, List.getElem_cons_succ, VariationalTrace.elapsed,
        Rat.cast_add, add_comm (c.position.time : ℝ), Flow.map_add,
        flowDerivative_add, ContinuousLinearMap.comp_apply] using hi

theorem Pair.actual_next (c : Pair) (hp : c.left.position.check = true)
    (hl : c.left.Valid) (hr : c.right.Valid) (hv : c.Valid)
    (t : ℝ) (x u v : Space)
    (hx : ∀ i, coverFlow t x i ∈ c.left.position.initialBox i)
    (hu : ∀ i, flowDerivative t x u i ∈ c.left.directionBox i)
    (hw : ∀ i, flowDerivative t x v i ∈ c.right.directionBox i)
    (hz : ∀ i, flowHessian t x u v i ∈ c.incoming i) :
    ∀ i, flowHessian ((c.left.position.time : ℝ)+t) x u v i ∈ c.output i := by
  have h := c.sound hp hl hr hv (coverFlow t x) (flowDerivative t x u)
    (flowDerivative t x v) (flowHessian t x u v) hx hu hw hz
  simpa only [TimeTaylor.transportedSecondImage_flow] using h

theorem Triple.actual_next (c : Triple) (hp : c.ab.left.position.check = true)
    (ha : c.ab.left.Valid) (hb : c.ab.right.Valid) (hc : c.ac.right.Valid)
    (hab : c.ab.Valid) (hac : c.ac.Valid) (hbc : c.bc.Valid) (hv : c.Valid)
    (t : ℝ) (x u v w : Space)
    (hx : ∀ i, coverFlow t x i ∈ c.ab.left.position.initialBox i)
    (hu : ∀ i, flowDerivative t x u i ∈ c.ab.left.directionBox i)
    (hvdir : ∀ i, flowDerivative t x v i ∈ c.ab.right.directionBox i)
    (hw : ∀ i, flowDerivative t x w i ∈ c.ac.right.directionBox i)
    (huv : ∀ i, flowHessian t x u v i ∈ c.ab.incoming i)
    (huw : ∀ i, flowHessian t x u w i ∈ c.ac.incoming i)
    (hvw : ∀ i, flowHessian t x v w i ∈ c.bc.incoming i)
    (hq : ∀ i, flowThirdDerivative t x u v w i ∈ c.incoming i) :
    ∀ i, flowThirdDerivative ((c.ab.left.position.time : ℝ)+t) x u v w i ∈ c.output i := by
  have h := c.sound hp ha hb hc hab hac hbc hv (coverFlow t x)
    (flowDerivative t x u) (flowDerivative t x v) (flowDerivative t x w)
    (flowHessian t x u v) (flowHessian t x u w) (flowHessian t x v w)
    (flowThirdDerivative t x u v w) hx hu hvdir hw huv huw hvw hq
  simpa only [TimeTaylor.transportedThirdImage_flow] using h

end ABCFlow.KAM.CoreITransportedQuarter

