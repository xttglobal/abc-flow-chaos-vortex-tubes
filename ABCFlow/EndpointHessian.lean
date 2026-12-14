/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EndpointVariation
import ABCFlow.SecondVariationalChecker

/-! Endpoint Hessian enclosures reusing an accepted position certificate and
two independently checked first variations. No affine-step or tube check is
required. All orders below are orders of normalized time coefficients. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow

namespace EndpointVariation

/-- Expose the actual first-variation coefficients already justified by `Valid`.
This companion theorem leaves the accepted endpoint interface unchanged. -/
theorem jets_mem (c : EndpointVariation) (hp : c.position.check = true) (hv : c.Valid)
    (x u : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    (hu : ∀ i, u i ∈ c.directionBox i) :
    ∀ n ≤ c.order, ∀ i,
      TimeJets.sinVariation n x u i ∈ c.sinTable n i ∧
        TimeJets.cosVariation n x u i ∈ c.cosTable n i := by
  obtain ⟨hs, hc⟩ := c.position.input_enclosures hp x hx
  have hds (i : Fin 3) : Real.cos (x i) * u i ∈ c.sinTable 0 i :=
    RationalInterval.mem_of_included (hv.2.2.2.1 i).1
      (RationalInterval.mul_mem (hc i) (hu i))
  have hdc (i : Fin 3) : -Real.sin (x i) * u i ∈ c.cosTable 0 i :=
    RationalInterval.mem_of_included (hv.2.2.2.1 i).2
      (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hu i))
  exact VariationalChecker.variations_mem
    (JetChecker.valid_of_check (c.position_prefix hp hv)) hv.2.2.1 x u hs hc hds hdc

end EndpointVariation

/-- The first-variation certificates share the exact position certificate,
including its source box and signed endpoint time. The equality proofs are
structural bindings, separate from the finite numerical `Valid` predicate. -/
structure EndpointHessian where
  position : FlowStepCertificate
  left : EndpointVariation
  right : EndpointVariation
  left_position : left.position = position
  right_position : right.position = position
  order : ℕ
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table
  outputBox : JetChecker.Box

namespace EndpointHessian

def Valid (c : EndpointHessian) : Prop :=
  c.order ≤ c.position.order ∧
    c.order ≤ c.left.order ∧
    c.order ≤ c.right.order ∧
    SecondVariationalChecker.Valid c.order c.position.sinTable c.position.cosTable
      c.left.sinTable c.left.cosTable c.right.sinTable c.right.cosTable
      c.sinTable c.cosTable ∧
    (∀ i : Fin 3,
      ((((c.position.sinTable 0 i).neg).mul (c.left.directionBox i)).mul
        (c.right.directionBox i)).Included (c.sinTable 0 i) ∧
      ((((c.position.cosTable 0 i).neg).mul (c.left.directionBox i)).mul
        (c.right.directionBox i)).Included (c.cosTable 0 i)) ∧
    ∀ i : Fin 3,
      (SecondVariationalChecker.step (c.order + 1) c.left.directionBox c.right.directionBox
        c.sinTable c.cosTable (RationalInterval.point c.position.time) i).Included
          (c.outputBox i)

instance (c : EndpointHessian) : Decidable c.Valid := by
  unfold Valid
  infer_instance

/-- Membership of the actual second sine/cosine variations through the selected
order, uniformly for every source point and both real direction boxes. -/
theorem jets_mem (c : EndpointHessian) (hp : c.position.check = true)
    (hl : c.left.Valid) (hr : c.right.Valid) (hv : c.Valid)
    (x u v : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    (hu : ∀ i, u i ∈ c.left.directionBox i)
    (hvdir : ∀ i, v i ∈ c.right.directionBox i) :
    ∀ n ≤ c.order, ∀ i,
      TimeJets.sinSecondVariation n x u v i ∈ c.sinTable n i ∧
        TimeJets.cosSecondVariation n x u v i ∈ c.cosTable n i := by
  rcases hv with ⟨horder, hleftorder, hrightorder, hrec, hinit, _⟩
  obtain ⟨hs, hc⟩ := c.position.input_enclosures hp x hx
  have hcheck := hp
  simp only [FlowStepCertificate.check, Bool.and_eq_true] at hcheck
  have hJ := JetChecker.jets_mem (JetChecker.valid_of_check hcheck.2.1) x hs hc
  have hleftcheck : c.left.position.check = true := by
    simpa only [c.left_position] using hp
  have hrightcheck : c.right.position.check = true := by
    simpa only [c.right_position] using hp
  have hxleft : ∀ i, x i ∈ c.left.position.initialBox i := by
    simpa only [c.left_position] using hx
  have hxright : ∀ i, x i ∈ c.right.position.initialBox i := by
    simpa only [c.right_position] using hx
  have hA := c.left.jets_mem hleftcheck hl x u hxleft hu
  have hB := c.right.jets_mem hrightcheck hr x v hxright hvdir
  apply SecondVariationalChecker.variations_mem hrec x u v
  · intro n hn i
    exact hJ n (hn.trans horder) i
  · intro n hn i
    exact hA n (hn.trans hleftorder) i
  · intro n hn i
    exact hB n (hn.trans hrightorder) i
  · intro i
    exact RationalInterval.mem_of_included (hinit i).1
      (RationalInterval.mul_mem
        (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i)) (hu i)) (hvdir i))
  · intro i
    exact RationalInterval.mem_of_included (hinit i).2
      (RationalInterval.mul_mem
        (RationalInterval.mul_mem (RationalInterval.neg_mem (hc i)) (hu i)) (hvdir i))

/-- The endpoint enclosure concerns the actual flow Hessian, at every point of
the accepted source box. The short-time premise is inherited from the first
variation at the exact same signed time. No derivative tube is asserted. -/
theorem sound (c : EndpointHessian) (hp : c.position.check = true)
    (hl : c.left.Valid) (hr : c.right.Valid) (hv : c.Valid)
    (x u v : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    (hu : ∀ i, u i ∈ c.left.directionBox i)
    (hvdir : ∀ i, v i ∈ c.right.directionBox i) :
    ∀ i, flowHessian (c.position.time : ℝ) x u v i ∈ c.outputBox i := by
  have hQ := c.jets_mem hp hl hr hv x u v hx hu hvdir
  have htime : TrigInterval.magnitude (RationalInterval.point c.position.time) < 1 / 2 := by
    simpa only [c.left_position] using hl.2.1
  intro i
  exact RationalInterval.mem_of_included (hv.2.2.2.2.2 i)
    (SecondVariationalChecker.step_mem x u v hQ hu hvdir
      (n := c.order + 1) le_rfl htime (RationalInterval.mem_point c.position.time) i)

end EndpointHessian
end ABCFlow

