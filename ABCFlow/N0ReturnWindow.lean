/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnQuarter0
import ABCFlow.N0ReturnQuarter1
import ABCFlow.N0ReturnQuarter2
import ABCFlow.N0ReturnQuarter3

/-! The actual first return of the whole frozen source rectangle to the section,
in the original declared bracket, assembled from the four quarter traces. Legs that
share this source share the window; only the deck offset of the target differs. -/

set_option autoImplicit false

namespace ABCFlow.N0Return

open Set

def before (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![N0ReturnQuarter0.before, N0ReturnQuarter1.before, N0ReturnQuarter2.before, N0ReturnQuarter3.before] (k 1)

def departure (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![N0ReturnQuarter0.departure, N0ReturnQuarter1.departure, N0ReturnQuarter2.departure, N0ReturnQuarter3.departure] (k 1)

def corridor (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![N0ReturnQuarter0.corridor, N0ReturnQuarter1.corridor, N0ReturnQuarter2.corridor, N0ReturnQuarter3.corridor] (k 1)

def windowSteps (k : SourceGrid.Index grid) : List QuadraticStepCertificate :=
  ![N0ReturnQuarter0.windowSteps, N0ReturnQuarter1.windowSteps, N0ReturnQuarter2.windowSteps, N0ReturnQuarter3.windowSteps] (k 1)

theorem before_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (RectangleSources.cellInitial 0 grid k).position (before k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.before_ok
  · exact N0ReturnQuarter1.before_ok
  · exact N0ReturnQuarter2.before_ok
  · exact N0ReturnQuarter3.before_ok

theorem before_left (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (before k) = left := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.before_elapsed
  · exact N0ReturnQuarter1.before_elapsed
  · exact N0ReturnQuarter2.before_elapsed
  · exact N0ReturnQuarter3.before_elapsed

theorem window_ok (k : SourceGrid.Index grid) :
    event.traceCheck (QuadraticTrace.finish (RectangleSources.cellInitial 0 grid k).position (before k)) (windowSteps k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.window_ok
  · exact N0ReturnQuarter1.window_ok
  · exact N0ReturnQuarter2.window_ok
  · exact N0ReturnQuarter3.window_ok

theorem departure_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (RectangleSources.cellInitial 0 grid k).position (departure k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.departure_ok
  · exact N0ReturnQuarter1.departure_ok
  · exact N0ReturnQuarter2.departure_ok
  · exact N0ReturnQuarter3.departure_ok

theorem corridor_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.check (QuadraticTrace.finish (RectangleSources.cellInitial 0 grid k).position (departure k)) (corridor k) = true := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.corridor_ok
  · exact N0ReturnQuarter1.corridor_ok
  · exact N0ReturnQuarter2.corridor_ok
  · exact N0ReturnQuarter3.corridor_ok

theorem corridor_nonempty (k : SourceGrid.Index grid) :
    corridor k ≠ [] := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.corridor_ne
  · exact N0ReturnQuarter1.corridor_ne
  · exact N0ReturnQuarter2.corridor_ne
  · exact N0ReturnQuarter3.corridor_ne

theorem departure_small (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (departure k) ≤ 1 / 4 := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.departure_quarter
  · exact N0ReturnQuarter1.departure_quarter
  · exact N0ReturnQuarter2.departure_quarter
  · exact N0ReturnQuarter3.departure_quarter

theorem slabs_ok (k : SourceGrid.Index grid) :
    ∀ c ∈ corridor k, EventTrace.SlabValid 1 c.tubeBox := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.corridor_slabs
  · exact N0ReturnQuarter1.corridor_slabs
  · exact N0ReturnQuarter2.corridor_slabs
  · exact N0ReturnQuarter3.corridor_slabs

theorem elapsed_ok (k : SourceGrid.Index grid) :
    QuadraticTrace.elapsed (departure k) + QuadraticTrace.elapsed (corridor k) = left := by
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact N0ReturnQuarter0.elapsed_sum
  · exact N0ReturnQuarter1.elapsed_sum
  · exact N0ReturnQuarter2.elapsed_sum
  · exact N0ReturnQuarter3.elapsed_sum

noncomputable def legWindow0 : SectionLegWindow 0 :=
  sectionLegWindowOfCells (e := 0) grid_pos event event_accepted
    before windowSteps departure corridor before_ok before_left window_ok
    departure_ok corridor_ok corridor_nonempty departure_small 1 slabs_ok elapsed_ok
    offset0 rfl
    (by norm_num [Geometry.lowerTime, event, left] <;> first | exact le_rfl) (by norm_num [Geometry.upperTime, event, right] <;> first | exact le_rfl)

theorem legWindow0_left : legWindow0.window.left = (left : ℝ) := rfl

theorem legWindow0_right : legWindow0.window.right = (right : ℝ) := rfl

theorem legWindow0_speed :
    legWindow0.window.speed = ((event.fieldBox 2).lo : ℝ) := rfl

theorem legWindow0_offset : legWindow0.offset = offset0 := rfl

noncomputable def legWindow1 : SectionLegWindow 1 :=
  sectionLegWindowOfCells (e := 1) grid_pos event event_accepted
    before windowSteps departure corridor before_ok before_left window_ok
    departure_ok corridor_ok corridor_nonempty departure_small 1 slabs_ok elapsed_ok
    offset1 rfl
    (by norm_num [Geometry.lowerTime, event, left] <;> first | exact le_rfl) (by norm_num [Geometry.upperTime, event, right] <;> first | exact le_rfl)

theorem legWindow1_left : legWindow1.window.left = (left : ℝ) := rfl

theorem legWindow1_right : legWindow1.window.right = (right : ℝ) := rfl

theorem legWindow1_speed :
    legWindow1.window.speed = ((event.fieldBox 2).lo : ℝ) := rfl

theorem legWindow1_offset : legWindow1.offset = offset1 := rfl

end ABCFlow.N0Return
