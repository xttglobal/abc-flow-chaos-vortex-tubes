/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalLineBundles

/-! The actual flow direction and direct-sum splitting along physical return
segments. Existence and uniqueness are transported by the actual invertible
flow derivative, with no assumption of a globally oriented flow-set frame.
-/
set_option autoImplicit false
set_option maxHeartbeats 400000
namespace ABCFlow
noncomputable section

def torusField (q : Torus) : Space := field (representative q)

theorem torusField_project (x : Space) : torusField (project x) = field x := by
  obtain ⟨k, hk⟩ := (project_eq_iff x (representative (project x))).mp
    (project_representative (project x)).symm
  change field (representative (project x)) = field x
  rw [hk, field_deck]

theorem torusField_continuous : Continuous torusField := by
  apply project_openQuotient.continuous_comp_iff.mp
  simpa only [Function.comp_def, torusField_project] using! field_continuous

theorem torusDerivative_field (t : ℝ) (q : Torus) :
    torusDerivative t q (torusField q) = torusField (torusFlow t q) := by
  obtain ⟨x, rfl⟩ := project_surjective q
  rw [torusDerivative_project, torusField_project, torusFlow_project, torusField_project,
    flowDerivative_field]

namespace PhysicalReturnCocycle
open Set CertifiedHyperbolicCocycle CertifiedPhysicalReturnDirections

theorem transported_field (x : Base) (s : ℝ) :
    transported fieldAt (x, s) = torusField (segmentPoint x s) := by
  change flowDerivative s (phase x) (field (phase x)) =
    torusField (torusFlow s (project (phase x)))
  rw [flowDerivative_field, torusFlow_project, torusField_project]

theorem fieldAt_ne_zero (x : Base) : fieldAt x ≠ 0 := by
  intro hh
  have hb := Clearance.field_speed_uniform (x.val 0).1 (x.val 0).2.property
  have hz : field ((Geometry.rectangles (x.val 0).1).chart (x.val 0).2) 2 = 0 :=
    congrFun hh 2
  linarith

theorem torusField_ne_zero_on_tube (q : segmentTube) : torusField q ≠ 0 := by
  rcases q with ⟨q, p, rfl⟩
  change torusField (segmentPoint p.1 (parameterTime p)) ≠ 0
  rw [← transported_field]
  exact transported_ne_zero fieldAt fieldAt_ne_zero _

theorem transported_span (F : ReturnFrame) (x : Base) (s : ℝ) (w : Space) :
    ∃ a b c : ℝ, w = a • transported F.unstable (x, s) +
      b • transported F.stable (x, s) + c • torusField (segmentPoint x s) := by
  obtain ⟨v, hv⟩ := torusDerivative_surjective s (project (phase x)) w
  rw [torusDerivative_project] at hv
  obtain ⟨a, b, c, he⟩ := F.span x v
  rw [he, map_add, map_add, map_smul, map_smul, map_smul] at hv
  refine ⟨a, b, c, ?_⟩
  rw [← transported_field]
  exact hv.symm

theorem transported_unique (F : ReturnFrame) (x : Base) (s : ℝ) (a b c d e f : ℝ)
    (he : a • transported F.unstable (x, s) + b • transported F.stable (x, s) +
        c • torusField (segmentPoint x s) =
      d • transported F.unstable (x, s) + e • transported F.stable (x, s) +
        f • torusField (segmentPoint x s)) : a = d ∧ b = e ∧ c = f := by
  apply F.unique x a b c d e f
  apply torusDerivative_injective s (project (phase x))
  rw [torusDerivative_project]
  simp only [map_add, map_smul]
  rw [← transported_field] at he
  exact he

theorem transported_line_dimension (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (x : Base) (s : ℝ) :
    Module.finrank ℝ (Submodule.span ℝ {transported L (x, s)}) = 1 :=
  finrank_span_singleton (transported_ne_zero L hL (x, s))

/-- Every physical point has two actual nonzero tangent lines and its actual
flow direction, spanning the tangent space with unique scalar coordinates.
Continuity of the unoriented lines is supplied by the projector construction.
-/
theorem physical_splitting (F : ReturnFrame) (q : segmentTube) :
    ∃ U S : Space, U ≠ 0 ∧ S ≠ 0 ∧
      (∀ w : Space, ∃ a b c : ℝ, w = a • U + b • S + c • torusField q) ∧
      (∀ a b c d e f : ℝ, a • U + b • S + c • torusField q =
        d • U + e • S + f • torusField q → a = d ∧ b = e ∧ c = f) := by
  rcases q with ⟨q, p, rfl⟩
  exact ⟨transported F.unstable (p.1, parameterTime p),
    transported F.stable (p.1, parameterTime p),
    transported_ne_zero _ F.unstable_ne_zero _, transported_ne_zero _ F.stable_ne_zero _,
    transported_span F p.1 (parameterTime p), transported_unique F p.1 (parameterTime p)⟩

end PhysicalReturnCocycle
end
end ABCFlow
