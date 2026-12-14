/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Quarter0
import ABCFlow.Leg2Quarter1
import ABCFlow.Leg2Quarter2
import ABCFlow.Leg2Quarter3

/-! The actual first return of the whole frozen source rectangle to the section,
in the original declared bracket, assembled from the four quarter traces. Legs that
share this source share the window; only the deck offset of the target differs. -/

set_option autoImplicit false

namespace ABCFlow.Leg2

open Set

def before (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg2Quarter0.before, Leg2Quarter1.before, Leg2Quarter2.before, Leg2Quarter3.before] (k 1)

def departure (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg2Quarter0.departure, Leg2Quarter1.departure, Leg2Quarter2.departure, Leg2Quarter3.departure] (k 1)

def corridor (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg2Quarter0.corridor, Leg2Quarter1.corridor, Leg2Quarter2.corridor, Leg2Quarter3.corridor] (k 1)

def windowSteps (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg2Quarter0.windowSteps, Leg2Quarter1.windowSteps, Leg2Quarter2.windowSteps, Leg2Quarter3.windowSteps] (k 1)

theorem before_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (RectangleSources.cellInitial 1 grid k).position (before k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.before_ok
  · exact Leg2Quarter1.before_ok
  · exact Leg2Quarter2.before_ok
  · exact Leg2Quarter3.before_ok

theorem before_left (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (before k) = left := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.before_elapsed
  · exact Leg2Quarter1.before_elapsed
  · exact Leg2Quarter2.before_elapsed
  · exact Leg2Quarter3.before_elapsed

theorem window_ok (k : SourceGrid.Index grid) :
    event.traceCheck (QuadraticTrace.finish (RectangleSources.cellInitial 1 grid k).position (before k)) (windowSteps k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.window_ok
  · exact Leg2Quarter1.window_ok
  · exact Leg2Quarter2.window_ok
  · exact Leg2Quarter3.window_ok

theorem departure_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (RectangleSources.cellInitial 1 grid k).position (departure k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.departure_ok
  · exact Leg2Quarter1.departure_ok
  · exact Leg2Quarter2.departure_ok
  · exact Leg2Quarter3.departure_ok

theorem corridor_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (QuadraticTrace.finish (RectangleSources.cellInitial 1 grid k).position (departure k)) (corridor k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.corridor_ok
  · exact Leg2Quarter1.corridor_ok
  · exact Leg2Quarter2.corridor_ok
  · exact Leg2Quarter3.corridor_ok

theorem corridor_nonempty (k : SourceGrid.Index grid) :
    corridor k ≠ [] := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.corridor_ne
  · exact Leg2Quarter1.corridor_ne
  · exact Leg2Quarter2.corridor_ne
  · exact Leg2Quarter3.corridor_ne

theorem departure_small (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (departure k) ≤ 1 / 4 := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.departure_quarter
  · exact Leg2Quarter1.departure_quarter
  · exact Leg2Quarter2.departure_quarter
  · exact Leg2Quarter3.departure_quarter

theorem slabs_ok (k : SourceGrid.Index grid) :
    ∀ c ∈ corridor k, EventTrace.SlabValid 1 c.tubeBox := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.corridor_slabs
  · exact Leg2Quarter1.corridor_slabs
  · exact Leg2Quarter2.corridor_slabs
  · exact Leg2Quarter3.corridor_slabs

theorem elapsed_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (departure k) + QuadraticTrace.elapsed (corridor k) = left := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2Quarter0.elapsed_sum
  · exact Leg2Quarter1.elapsed_sum
  · exact Leg2Quarter2.elapsed_sum
  · exact Leg2Quarter3.elapsed_sum

noncomputable def legWindow2 : SectionLegWindow 2 :=
  sectionLegWindowOfCells (e := 2) grid_pos event event_accepted
    before windowSteps departure corridor before_ok before_left window_ok
    departure_ok corridor_ok corridor_nonempty departure_small 1 slabs_ok elapsed_ok
    offset2 rfl
    (by norm_num [Geometry.lowerTime, event, left] <;> first | exact le_rfl) (by norm_num [Geometry.upperTime, event, right] <;> first | exact le_rfl)

theorem legWindow2_left : legWindow2.window.left = (left : ℝ) := rfl

theorem legWindow2_right : legWindow2.window.right = (right : ℝ) := rfl

theorem legWindow2_speed :
    legWindow2.window.speed = ((event.fieldBox 2).lo : ℝ) := rfl

theorem legWindow2_offset : legWindow2.offset = offset2 := rfl

end ABCFlow.Leg2
