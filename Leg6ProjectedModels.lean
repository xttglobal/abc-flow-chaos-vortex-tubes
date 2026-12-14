/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CanonicalProjectedEvent
import ABCFlow.Leg6Window

/-! The four original accepted coarse cells supply the canonical final-step
model without running, repacking, or rechecking any trajectory. -/
set_option autoImplicit false
namespace ABCFlow.Leg6ProjectedModels
open Set Leg6

def initial (b : Fin 4) : QuadraticTangentState :=
  ![Leg6Tangent.Q0.state0, Leg6Tangent.Q1.state0, Leg6Tangent.Q2.state0, Leg6Tangent.Q3.state0] b
def before (b : Fin 4) : List QuadraticTangentStepCertificate :=
  ![Leg6Quarter0.tangentBefore, Leg6Quarter1.tangentBefore,
    Leg6Quarter2.tangentBefore, Leg6Quarter3.tangentBefore] b
def step (b : Fin 4) : QuadraticTangentStepCertificate :=
  ![Leg6Tangent.Q0.step189, Leg6Tangent.Q1.step189,
    Leg6Tangent.Q2.step189, Leg6Tangent.Q3.step189] b

theorem before_checked (b : Fin 4) : QuadraticTangentTrace.check (initial b) (before b) = true := by
  fin_cases b
  · exact QuadraticTangentTrace.check_take _ _ Leg6Quarter0.tangent_accepted 189
  · exact QuadraticTangentTrace.check_take _ _ Leg6Quarter1.tangent_accepted 189
  · exact QuadraticTangentTrace.check_take _ _ Leg6Quarter2.tangent_accepted 189
  · exact QuadraticTangentTrace.check_take _ _ Leg6Quarter3.tangent_accepted 189

theorem before_elapsed (b : Fin 4) : QuadraticTangentTrace.elapsed (before b) = left := by
  fin_cases b
  · exact Leg6Quarter0.tangentBefore_elapsed
  · exact Leg6Quarter1.tangentBefore_elapsed
  · exact Leg6Quarter2.tangentBefore_elapsed
  · exact Leg6Quarter3.tangentBefore_elapsed

theorem before_finish (b : Fin 4) : QuadraticTangentTrace.finish (initial b) (before b) =
    (step b).input := by fin_cases b <;> rfl

theorem step_checked (b : Fin 4) : (step b).check = true := by
  fin_cases b
  · exact Leg6Tangent.Q0.step189_accepted
  · exact Leg6Tangent.Q1.step189_accepted
  · exact Leg6Tangent.Q2.step189_accepted
  · exact Leg6Tangent.Q3.step189_accepted

theorem initial_represents (b : Fin 4) {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter b))
    (j : Fin 2) : (initial b).Represents (SourceGrid.offsets grid (quarter b) v)
      ((Geometry.rectangles 5).chart v) j (SectionLegWindow.sourceDirection 6 j) := by
  fin_cases b <;> exact RectangleSources.cellInitial_represents 5 grid_pos hv j

theorem input_represents (b : Fin 4) {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter b))
    (j : Fin 2) : (step b).input.Represents (SourceGrid.offsets grid (quarter b) v)
      (coverFlow (left : ℝ) ((Geometry.rectangles 5).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 5).chart v)
        (SectionLegWindow.sourceDirection 6 j)) := by
  have h := QuadraticTangentTrace.sound (initial b) (before b) (before_checked b)
    (initial_represents b hv j)
  simpa only [before_finish, before_elapsed] using h

def model (b : Fin 4) : CanonicalProjectedEvent.Model 6 legWindow6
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
    · exact (Leg6Quarter0.field_tangent hv ht).1 i
    · exact (Leg6Quarter1.field_tangent hv ht).1 i
    · exact (Leg6Quarter2.field_tangent hv ht).1 i
    · exact (Leg6Quarter3.field_tangent hv ht).1 i
  positive := by decide +kernel

end ABCFlow.Leg6ProjectedModels
