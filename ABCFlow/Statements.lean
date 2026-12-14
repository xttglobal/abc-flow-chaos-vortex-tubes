/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Geometry
import Mathlib.Dynamics.TopologicalEntropy.CoverEntropy

/-!
# Unweakened target statements

This module fixes the meanings of the target conclusions. It does not prove
them; `fullGoal` in `ABCFlow/ABCGoal.lean` does. In particular, the
real ABC flow, the exact N0 rectangle, physical first returns, the full
two-sided shift, and mathlib's topological entropy all occur explicitly.
-/

namespace ABCFlow

abbrev TwoShift := ℤ → Fin 2

def shift (a : TwoShift) : TwoShift := fun n => a (n + 1)

theorem shift_continuous : Continuous shift := by
  unfold shift
  fun_prop

def shiftHomeomorph : TwoShift ≃ₜ TwoShift where
  toFun := shift
  invFun a n := a (n - 1)
  left_inv a := by ext n; simp [shift]
  right_inv a := by ext n; simp [shift]
  continuous_toFun := shift_continuous
  continuous_invFun := by fun_prop

/-- The explicit N0 parallelogram, projected from the section `z = π`. -/
noncomputable def N0 : Set Torus := (Geometry.rectangles 0).carrier

theorem N0_compact : IsCompact N0 := (Geometry.rectangles 0).carrier_compact

theorem N0_nonempty : N0.Nonempty := (Geometry.rectangles 0).carrier_nonempty

/-- A positive first return of the actual flow to the specified section subset.
The exclusion quantifies over every intermediate physical time. -/
def IsFirstReturn (N : Set Torus) (x : Torus) (τ : ℝ) : Prop :=
  0 < τ ∧ torusFlow τ x ∈ N ∧ ∀ t ∈ Set.Ioo 0 τ, torusFlow t x ∉ N

/-- Data required by the full two-symbol semiconjugacy theorem. The return map
is an invertible continuous map of a nonempty compact subset of N0, and is
tied to the real flow by its first-return time. -/
structure ReturnHorseshoe where
  invariantSet : Set Torus
  nonempty : invariantSet.Nonempty
  compact : IsCompact invariantSet
  subset_N0 : invariantSet ⊆ N0
  returnMap : invariantSet ≃ₜ invariantSet
  returnTime : invariantSet → ℝ
  continuous_returnTime : Continuous returnTime
  firstReturn : ∀ x : invariantSet, IsFirstReturn N0 x (returnTime x)
  returnMap_eq_flow : ∀ x, (returnMap x : Torus) = torusFlow (returnTime x) x
  code : invariantSet → TwoShift
  continuous_code : Continuous code
  onto_code : Function.Surjective code
  semiconjugacy : Function.Semiconj code returnMap shift
  return_entropy : (Real.log 2 : EReal) ≤ Dynamics.coverEntropy returnMap Set.univ

/-- The full two-symbol shift conclusion; `fullGoal` in `ABCFlow/ABCGoal.lean`
proves it. -/
def FullShiftClaim : Prop := Nonempty ReturnHorseshoe

/-- Topological entropy of the time-one ABC map, with no rescaling of time. -/
noncomputable def flowEntropy : EReal := Dynamics.coverEntropy (torusFlow 1) Set.univ

/-- The strict entropy conclusion; `fullGoal` in `ABCFlow/ABCGoal.lean` proves
it. -/
def EntropyClaim : Prop := ((131 : ℝ) / 10000 : EReal) < flowEntropy

/-- Both required conclusions. No inhabitant is claimed in this module. -/
def FullGoal : Prop := FullShiftClaim ∧ EntropyClaim

end ABCFlow
