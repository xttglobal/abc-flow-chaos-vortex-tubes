/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CanonicalProjectedEvent
import ABCFlow.N0ReturnWindow

/-! The four original accepted coarse cells supply the canonical final-step
model without running, repacking, or rechecking any trajectory. -/
set_option autoImplicit false
namespace ABCFlow.Leg0ProjectedModels
open Set N0Return

def initial (b : Fin 4) : QuadraticTangentState :=
  ![N0ReturnTangent.Q0.state0, N0ReturnTangent.Q1.state0, N0ReturnTangent.Q2.state0, N0ReturnTangent.Q3.state0] b
def before (b : Fin 4) : List QuadraticTangentStepCertificate :=
  ![N0ReturnQuarter0.tangentBefore, N0ReturnQuarter1.tangentBefore,
    N0ReturnQuarter2.tangentBefore, N0ReturnQuarter3.tangentBefore] b
def step (b : Fin 4) : QuadraticTangentStepCertificate :=
  ![N0ReturnTangent.Q0.step127, N0ReturnTangent.Q1.step127,
    N0ReturnTangent.Q2.step127, N0ReturnTangent.Q3.step127] b

theorem before_checked (b : Fin 4) : QuadraticTangentTrace.check (initial b) (before b) = true := by
  fin_cases b
  · exact QuadraticTangentTrace.check_take _ _ N0ReturnQuarter0.tangent_accepted 127
  · exact QuadraticTangentTrace.check_take _ _ N0ReturnQuarter1.tangent_accepted 127
  · exact QuadraticTangentTrace.check_take _ _ N0ReturnQuarter2.tangent_accepted 127
  · exact QuadraticTangentTrace.check_take _ _ N0ReturnQuarter3.tangent_accepted 127

theorem before_elapsed (b : Fin 4) : QuadraticTangentTrace.elapsed (before b) = left := by
  fin_cases b
  · exact N0ReturnQuarter0.tangentBefore_elapsed
  · exact N0ReturnQuarter1.tangentBefore_elapsed
  · exact N0ReturnQuarter2.tangentBefore_elapsed
  · exact N0ReturnQuarter3.tangentBefore_elapsed

theorem before_finish (b : Fin 4) : QuadraticTangentTrace.finish (initial b) (before b) =
    (step b).input := by fin_cases b <;> rfl

theorem step_checked (b : Fin 4) : (step b).check = true := by
  fin_cases b
  · exact N0ReturnTangent.Q0.step127_accepted
  · exact N0ReturnTangent.Q1.step127_accepted
  · exact N0ReturnTangent.Q2.step127_accepted
  · exact N0ReturnTangent.Q3.step127_accepted

theorem initial_represents (b : Fin 4) {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter b))
    (j : Fin 2) : (initial b).Represents (SourceGrid.offsets grid (quarter b) v)
      ((Geometry.rectangles 0).chart v) j (SectionLegWindow.sourceDirection 0 j) := by
  fin_cases b <;> exact RectangleSources.cellInitial_represents 0 grid_pos hv j

theorem input_represents (b : Fin 4) {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter b))
    (j : Fin 2) : (step b).input.Represents (SourceGrid.offsets grid (quarter b) v)
      (coverFlow (left : ℝ) ((Geometry.rectangles 0).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 0).chart v)
        (SectionLegWindow.sourceDirection 0 j)) := by
  have h := QuadraticTangentTrace.sound (initial b) (before b) (before_checked b)
    (initial_represents b hv j)
  simpa only [before_finish, before_elapsed] using h

def model (b : Fin 4) : CanonicalProjectedEvent.Model 0 legWindow0
    (SourceGrid.cell grid (quarter b)) where
  square := SourceGrid.cell_subset_square grid_pos _
  initialTime := left
  step := step b
  checked := step_checked b
  left := rfl
  right := by
    change (right : ℝ) = (left : ℝ) + (step b).position.base.position.time
    have h : left + (step b).position.base.position.time = right := by
      fin_cases b <;> decide +kernel
    exact_mod_cast h.symm
  winding := 1
  winding_eq := rfl
  represents := fun v hv => ⟨SourceGrid.offsets grid (quarter b) v, fun j => input_represents b hv j⟩
  fieldBox := event.fieldBox
  field_mem := by
    intro v hv t ht i
    fin_cases b
    · exact (N0ReturnQuarter0.field_tangent hv ht).1 i
    · exact (N0ReturnQuarter1.field_tangent hv ht).1 i
    · exact (N0ReturnQuarter2.field_tangent hv ht).1 i
    · exact (N0ReturnQuarter3.field_tangent hv ht).1 i
  positive := by decide +kernel

end ABCFlow.Leg0ProjectedModels
