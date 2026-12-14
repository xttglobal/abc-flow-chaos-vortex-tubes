/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HSet
import ABCFlow.IntervalCrossing

/-!
Paths across the section square and their transport through a rectangular
covering. Both orientations are allowed independently at every step.
Only continuity, entry containment and exit-face crossing are used.
-/

set_option autoImplicit false

namespace ABCFlow.PlanarCrossing

open Set

abbrev parameterInterval : Set ℝ := Icc 0 1

structure CrossingPath where
  point : ℝ → Plane
  continuous : ContinuousOn point parameterInterval
  mem : MapsTo point parameterInterval HSet.square
  left : point 0 0 = -1
  right : point 1 0 = 1

def Covers (f : Plane → Plane) : Prop :=
  ContinuousOn f HSet.square ∧
    (∀ x ∈ HSet.square, f x 1 ∈ Ioo (-1) 1) ∧
    ((∀ x ∈ HSet.square, (x 0 = -1 → f x 0 < -1) ∧ (x 0 = 1 → 1 < f x 0)) ∨
      (∀ x ∈ HSet.square, (x 0 = -1 → 1 < f x 0) ∧ (x 0 = 1 → f x 0 < -1)))

noncomputable def initialPath : CrossingPath where
  point t := ![2 * t - 1, 0]
  continuous := by fun_prop
  mem := by
    intro t ht
    constructor <;> intro i <;> fin_cases i <;> dsimp <;> linarith [ht.1, ht.2]
  left := by norm_num
  right := by norm_num

private theorem lift_of_brackets {f : Plane → Plane} {p : ℝ → Plane}
    (hf : ContinuousOn f HSet.square)
    (hentry : ∀ x ∈ HSet.square, f x 1 ∈ Ioo (-1) 1)
    (hp : ContinuousOn p parameterInterval) (hmem : MapsTo p parameterInterval HSet.square)
    (hleft : f (p 0) 0 ≤ -1) (hright : 1 ≤ f (p 1) 0) :
    ∃ q : CrossingPath, ∃ ρ : ℝ → ℝ, Continuous ρ ∧
      MapsTo ρ parameterInterval parameterInterval ∧ ∀ t, q.point t = f (p (ρ t)) := by
  have hcomp : ContinuousOn (fun t => f (p t)) parameterInterval := hf.comp hp hmem
  have hcoord : ContinuousOn (fun t => f (p t) 0) parameterInterval :=
    (continuous_apply 0).comp_continuousOn hcomp
  obtain ⟨ρ, hρ, hρmem, hρleft, hρright, hρbetween⟩ :=
    IntervalCrossing.exists_reparametrization (by norm_num) hcoord hleft hright
  refine ⟨{
    point := fun t => f (p (ρ t))
    continuous := hcomp.comp hρ.continuousOn hρmem
    mem := ?_
    left := hρleft
    right := hρright
  }, ρ, hρ, hρmem, fun _ => rfl⟩
  intro t ht
  have h0 := hρbetween t ht
  have h1 := hentry _ (hmem (hρmem ht))
  constructor <;> intro i <;> fin_cases i
  · exact h0.1
  · exact h1.1.le
  · exact h0.2
  · exact h1.2.le

/-- A covering carries a subpath of every crossing path onto a new crossing
path. The parameter map retains every point needed to lift the new path
through any previously constructed finite itinerary. -/
theorem Covers.lift {f : Plane → Plane} (h : Covers f) (p : CrossingPath) :
    ∃ q : CrossingPath, ∃ ρ : ℝ → ℝ, Continuous ρ ∧
      MapsTo ρ parameterInterval parameterInterval ∧ ∀ t, q.point t = f (p.point (ρ t)) := by
  have h0 : (0 : ℝ) ∈ parameterInterval := by constructor <;> norm_num
  have h1 : (1 : ℝ) ∈ parameterInterval := by constructor <;> norm_num
  rcases h.2.2 with hpos | hneg
  · exact lift_of_brackets h.1 h.2.1 p.continuous p.mem
      ((hpos _ (p.mem h0)).1 p.left).le ((hpos _ (p.mem h1)).2 p.right).le
  · have hp : ContinuousOn (fun t => p.point (1 - t)) parameterInterval :=
      p.continuous.comp (by fun_prop) IntervalCrossing.reverse_mapsTo
    have hmem : MapsTo (fun t => p.point (1 - t)) parameterInterval HSet.square :=
      p.mem.comp IntervalCrossing.reverse_mapsTo
    obtain ⟨q, ρ, hρ, hρmem, hq⟩ := lift_of_brackets h.1 h.2.1 hp hmem
      (by simpa using ((hneg _ (p.mem h1)).2 p.right).le)
      (by simpa using ((hneg _ (p.mem h0)).1 p.left).le)
    exact ⟨q, fun t => 1 - ρ t, by fun_prop,
      IntervalCrossing.reverse_mapsTo.comp hρmem, hq⟩

end ABCFlow.PlanarCrossing
