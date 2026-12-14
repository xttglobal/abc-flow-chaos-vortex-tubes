/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScalarPositionFace
import ABCFlow.N0ReturnQuarter0

/-! Exact physical-time composition of scalar remainder witnesses, starting
from the original accepted quarter-zero source trace. -/
set_option autoImplicit false
namespace ABCFlow.ExitScalarAssembly
open ScalarPositionStep QuadraticStepCertificate

theorem carries_step_at (c : QuadraticStepCertificate) (hc : c.check = true)
    {P : Fin 2 → RationalInterval} {r s : RationalVector} {I J : RationalInterval}
    (hbound : (I.add (defect c P r s)).Included J)
    {ξ : Fin 2 → ℝ} {x : Space} (hP : ∀ k, ξ k ∈ P k) (t : ℚ)
    (hx : Carries c.input s I ξ (coverFlow (t : ℝ) x)) :
    Carries c.output r J ξ (coverFlow ((t+c.base.position.time : ℚ) : ℝ) x) := by
  simpa only [Rat.cast_add,Flow.map_add,add_comm (t : ℝ)] using
    carries_step c hc hbound hP hx

def initialTime : ℚ := QuadraticTrace.elapsed (N0ReturnQuarter0.before.take 16)

theorem carries_step_between (c : QuadraticStepCertificate) (hc : c.check = true)
    {P : Fin 2 → RationalInterval} {r s : RationalVector} {I J : RationalInterval}
    (hbound : (I.add (defect c P r s)).Included J)
    {ξ : Fin 2 → ℝ} {x : Space} (hP : ∀ k, ξ k ∈ P k) (t t' : ℚ)
    (ht : t+c.base.position.time = t')
    (hx : Carries c.input s I ξ (coverFlow (t : ℝ) x)) :
    Carries c.output r J ξ (coverFlow (t' : ℝ) x) := by
  simpa only [ht] using carries_step_at c hc hbound hP t hx

theorem initial16 {v : Plane}
    (hv : v ∈ SourceGrid.cell N0Return.grid N0ReturnQuarter0.kq) :
    N0ReturnTrace.Q0.state16.MemAt (SourceGrid.offsets N0Return.grid N0ReturnQuarter0.kq v)
      (coverFlow (initialTime : ℝ) ((Geometry.rectangles 0).chart v)) := by
  have h0 := (RectangleSources.cellInitial_represents 0 N0Return.grid_pos hv 0).1
  have hh := QuadraticTrace.prefix_sound
    (RectangleSources.cellInitial 0 N0Return.grid N0ReturnQuarter0.kq).position
    N0ReturnQuarter0.before N0ReturnQuarter0.before_ok h0 16
  exact hh

end ABCFlow.ExitScalarAssembly
