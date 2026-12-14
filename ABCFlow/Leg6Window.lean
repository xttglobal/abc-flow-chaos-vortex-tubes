/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Quarter0
import ABCFlow.Leg6Quarter1
import ABCFlow.Leg6Quarter2
import ABCFlow.Leg6Quarter3

/-! The actual first return of the whole frozen source rectangle to the section,
in the original declared bracket, assembled from the four quarter traces. Legs that
share this source share the window; only the deck offset of the target differs. -/

set_option autoImplicit false

namespace ABCFlow.Leg6

open Set

def before (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg6Quarter0.before, Leg6Quarter1.before, Leg6Quarter2.before, Leg6Quarter3.before] (k 1)

def departure (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg6Quarter0.departure, Leg6Quarter1.departure, Leg6Quarter2.departure, Leg6Quarter3.departure] (k 1)

def corridor (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg6Quarter0.corridor, Leg6Quarter1.corridor, Leg6Quarter2.corridor, Leg6Quarter3.corridor] (k 1)

def windowSteps (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![Leg6Quarter0.windowSteps, Leg6Quarter1.windowSteps, Leg6Quarter2.windowSteps, Leg6Quarter3.windowSteps] (k 1)

theorem before_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (RectangleSources.cellInitial 5 grid k).position (before k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.before_ok
  · exact Leg6Quarter1.before_ok
  · exact Leg6Quarter2.before_ok
  · exact Leg6Quarter3.before_ok

theorem before_left (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (before k) = left := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.before_elapsed
  · exact Leg6Quarter1.before_elapsed
  · exact Leg6Quarter2.before_elapsed
  · exact Leg6Quarter3.before_elapsed

theorem window_ok (k : SourceGrid.Index grid) :
    event.traceCheck (QuadraticTrace.finish (RectangleSources.cellInitial 5 grid k).position (before k)) (windowSteps k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.window_ok
  · exact Leg6Quarter1.window_ok
  · exact Leg6Quarter2.window_ok
  · exact Leg6Quarter3.window_ok

theorem departure_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (RectangleSources.cellInitial 5 grid k).position (departure k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.departure_ok
  · exact Leg6Quarter1.departure_ok
  · exact Leg6Quarter2.departure_ok
  · exact Leg6Quarter3.departure_ok

theorem corridor_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (QuadraticTrace.finish (RectangleSources.cellInitial 5 grid k).position (departure k)) (corridor k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.corridor_ok
  · exact Leg6Quarter1.corridor_ok
  · exact Leg6Quarter2.corridor_ok
  · exact Leg6Quarter3.corridor_ok

theorem corridor_nonempty (k : SourceGrid.Index grid) :
    corridor k ≠ [] := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.corridor_ne
  · exact Leg6Quarter1.corridor_ne
  · exact Leg6Quarter2.corridor_ne
  · exact Leg6Quarter3.corridor_ne

theorem departure_small (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (departure k) ≤ 1 / 4 := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.departure_quarter
  · exact Leg6Quarter1.departure_quarter
  · exact Leg6Quarter2.departure_quarter
  · exact Leg6Quarter3.departure_quarter

theorem slabs_ok (k : SourceGrid.Index grid) :
    ∀ c ∈ corridor k, EventTrace.SlabValid 1 c.tubeBox := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.corridor_slabs
  · exact Leg6Quarter1.corridor_slabs
  · exact Leg6Quarter2.corridor_slabs
  · exact Leg6Quarter3.corridor_slabs

theorem elapsed_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (departure k) + QuadraticTrace.elapsed (corridor k) = left := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6Quarter0.elapsed_sum
  · exact Leg6Quarter1.elapsed_sum
  · exact Leg6Quarter2.elapsed_sum
  · exact Leg6Quarter3.elapsed_sum

noncomputable def legWindow6 : SectionLegWindow 6 :=
  sectionLegWindowOfCells (e := 6) grid_pos event event_accepted
    before windowSteps departure corridor before_ok before_left window_ok
    departure_ok corridor_ok corridor_nonempty departure_small 1 slabs_ok elapsed_ok
    offset6 rfl
    (by norm_num [Geometry.lowerTime, event, left] <;> first | exact le_rfl) (by norm_num [Geometry.upperTime, event, right] <;> first | exact le_rfl)

theorem legWindow6_left : legWindow6.window.left = (left : ℝ) := rfl

theorem legWindow6_right : legWindow6.window.right = (right : ℝ) := rfl

theorem legWindow6_speed :
    legWindow6.window.speed = ((event.fieldBox 2).lo : ℝ) := rfl

theorem legWindow6_offset : legWindow6.offset = offset6 := rfl

end ABCFlow.Leg6
