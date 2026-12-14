/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalEntropy
import ABCFlow.M0EventCovering
import ABCFlow.N0EventCovering0
import ABCFlow.N0EventCovering1
import ABCFlow.Leg2EventCovering2
import ABCFlow.Leg3EventCovering3
import ABCFlow.Leg4EventCovering4
import ABCFlow.Leg6EventCovering6
import ABCFlow.Leg7EventCovering7
import ABCFlow.Leg8EventCovering8

/-!
# Both target statements, unconditionally

The nine frozen legs, each an actual first return of its source rectangle to the
section inside the original declared time bracket, together with its signed
covering inequalities on the exact frozen rectangles. `fullGoal_of_event_windows`
turns them into `FullGoal`, which is by definition the conjunction of the two
target conclusions: a full two-symbol shift semiconjugacy for the actual ABC
flow at `A = B = C = 1` (`FullShiftClaim`), and physical flow entropy greater
than `0.0131` (`EntropyClaim`), where `flowEntropy` is mathlib's
`Dynamics.coverEntropy` of `torusFlow 1` on the whole torus.

Nothing is assumed here. Every leg window and every covering bound below is a
closed proof term; this module only collects them.
-/

set_option autoImplicit false

namespace ABCFlow

/-- The nine actual section legs of the frozen covering graph. -/
noncomputable def legWindows : ∀ e : Fin 9, SectionLegWindow e
  | 0 => N0Return.legWindow0
  | 1 => N0Return.legWindow1
  | 2 => Leg2.legWindow2
  | 3 => Leg3.legWindow3
  | 4 => Leg4.legWindow4
  | 5 => M0QuadraticWindow.legWindow
  | 6 => Leg6.legWindow6
  | 7 => Leg7.legWindow7
  | 8 => Leg8.legWindow8

/-- The frozen signed covering inequalities of all nine legs. -/
theorem legWindows_coveringBounds : ∀ e, (legWindows e).CoveringBounds
  | 0 => N0EventCovering0.covering_bounds
  | 1 => N0EventCovering1.covering_bounds
  | 2 => Leg2EventCovering2.covering_bounds
  | 3 => Leg3EventCovering3.covering_bounds
  | 4 => Leg4EventCovering4.covering_bounds
  | 5 => M0EventCovering.covering_bounds
  | 6 => Leg6EventCovering6.covering_bounds
  | 7 => Leg7EventCovering7.covering_bounds
  | 8 => Leg8EventCovering8.covering_bounds

/-- Both target conclusions, with no remaining hypothesis. -/
theorem fullGoal : FullGoal :=
  fullGoal_of_event_windows legWindows legWindows_coveringBounds

/-- The actual ABC flow at `A = B = C = 1` carries a full two-symbol shift. -/
theorem fullShiftClaim : FullShiftClaim := fullGoal.1

/-- The physical flow entropy of the actual ABC flow exceeds `0.0131`. -/
theorem entropyClaim : EntropyClaim := fullGoal.2

end ABCFlow
