/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalReturnProducts

/-! The actual spatial derivative on the torus, in its canonical translation
trivialization. It is independent of the chosen Euclidean lift, jointly
continuous, invertible, and satisfies the actual flow cocycle identity. -/
set_option autoImplicit false
namespace ABCFlow
noncomputable section

def torusDerivative (t : ℝ) (p : Torus) : Space →L[ℝ] Space :=
  flowDerivative t (representative p)

theorem flowDerivative_project_congr {x y : Space} (h : project x = project y) (t : ℝ) :
    flowDerivative t x = flowDerivative t y := by
  obtain ⟨k, rfl⟩ := (project_eq_iff x y).mp h
  exact (flowDerivative_deck t x k).symm

theorem torusDerivative_project (t : ℝ) (x : Space) :
    torusDerivative t (project x) = flowDerivative t x :=
  flowDerivative_project_congr (project_representative (project x)) t

theorem torusDerivative_continuous :
    Continuous (fun p : ℝ × Torus => torusDerivative p.1 p.2) := by
  apply (IsOpenQuotientMap.id.prodMap project_openQuotient).continuous_comp_iff.mp
  simpa only [Function.comp_def, Prod.map, id_eq, torusDerivative_project] using!
    flowDerivative_continuous

theorem torusDerivative_zero (p : Torus) : torusDerivative 0 p = ContinuousLinearMap.id ℝ Space :=
  flowDerivative_zero _

theorem torusDerivative_add (s t : ℝ) (p : Torus) :
    torusDerivative (s + t) p =
      (torusDerivative s (torusFlow t p)).comp (torusDerivative t p) := by
  obtain ⟨x, rfl⟩ := project_surjective p
  simp only [torusDerivative_project, torusFlow_project, flowDerivative_add]

theorem torusDerivative_inverse (t : ℝ) (p : Torus) :
    (torusDerivative (-t) (torusFlow t p)).comp (torusDerivative t p) =
      ContinuousLinearMap.id ℝ Space := by
  rw [← torusDerivative_add, neg_add_cancel, torusDerivative_zero]

theorem torusDerivative_injective (t : ℝ) (p : Torus) :
    Function.Injective (torusDerivative t p) := by
  intro v w h
  have hh := congrArg (torusDerivative (-t) (torusFlow t p)) h
  simpa only [← ContinuousLinearMap.comp_apply, torusDerivative_inverse,
    ContinuousLinearMap.id_apply] using hh

theorem torusDerivative_surjective (t : ℝ) (p : Torus) :
    Function.Surjective (torusDerivative t p) := by
  intro v
  refine ⟨torusDerivative (-t) (torusFlow t p) v, ?_⟩
  have hh := congrArg (fun A : Space →L[ℝ] Space => A v)
    (torusDerivative_add t (-t) (torusFlow t p)).symm
  simpa only [add_neg_cancel, torusDerivative_zero, ← Flow.map_add, neg_add_cancel,
    Flow.map_zero, id_eq, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.id_apply] using hh

end
end ABCFlow
