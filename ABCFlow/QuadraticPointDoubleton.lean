/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticEvaluation
import ABCFlow.DoubletonStep

/-! Freeze an exact quadratic source parameter while preserving the
moving remainder frame. A short affine step can then sample that point
without losing correlations by first taking a coordinate box. -/

set_option autoImplicit false

namespace ABCFlow.QuadraticDoubleton

def pointDoubleton (D : QuadraticDoubleton) (ξ : Fin 2 → ℚ) : Doubleton 0 where
  center := D.parameterPoint ξ
  frame := Fin.elim0
  parameters := Fin.elim0
  remainderFrame := D.remainderFrame
  remainderBox := D.remainderBox

theorem pointDoubleton_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℚ} {y : Space}
    (hy : D.MemAt (fun j => (ξ j : ℝ)) y) : (D.pointDoubleton ξ).MemAt Fin.elim0 y := by
  obtain ⟨_, η, hη, rfl⟩ := hy
  refine ⟨fun j => Fin.elim0 j, η, hη, ?_⟩
  rw [D.point_at_rational]
  simp [Doubleton.point, pointDoubleton, affineCombination]

end ABCFlow.QuadraticDoubleton

namespace ABCFlow.Doubleton

def emptyRowBox (D : Doubleton 0) (row : RationalVector) : RationalInterval :=
  (RationalInterval.point (QuadraticDoubleton.rowValue row D.center)).add
    (QuadraticDoubleton.frameRowBox row D.remainderFrame D.remainderBox)

theorem emptyRowBox_mem {D : Doubleton 0} {y : Space} (hy : D.MemAt Fin.elim0 y)
    (row : RationalVector) : rationalRow row y ∈ D.emptyRowBox row := by
  obtain ⟨_, η, hη, rfl⟩ := hy
  have hh := RationalInterval.add_mem (RationalInterval.mem_point (QuadraticDoubleton.rowValue row D.center))
    (QuadraticDoubleton.frameRowBox_mem row D.remainderFrame hη)
  simpa [emptyRowBox, point, affineCombination, QuadraticDoubleton.rowValue_cast] using! hh

end ABCFlow.Doubleton

namespace ABCFlow

structure QuadraticAffinePointSample where
  parameter : Fin 2 → ℚ
  step : DoubletonStepCertificate 0

namespace QuadraticAffinePointSample

def check (c : QuadraticAffinePointSample) (D : QuadraticDoubleton) : Bool :=
  c.step.check && decide (c.step.input = D.pointDoubleton c.parameter)

theorem sound (c : QuadraticAffinePointSample) (D : QuadraticDoubleton) (hc : c.check D = true)
    {y : Space} (hy : D.MemAt (fun j => (c.parameter j : ℝ)) y) :
    c.step.output.MemAt Fin.elim0 (coverFlow (c.step.position.time : ℝ) y) := by
  simp only [check, Bool.and_eq_true] at hc
  have he : c.step.input = D.pointDoubleton c.parameter := of_decide_eq_true hc.2
  exact c.step.sound hc.1 (he.symm ▸ QuadraticDoubleton.pointDoubleton_mem hy)

theorem shifted_sound (c : QuadraticAffinePointSample) (D : QuadraticDoubleton)
    (hc : c.check D = true) {a : ℝ} {x : Space}
    (hx : D.MemAt (fun j => (c.parameter j : ℝ)) (coverFlow a x)) :
    c.step.output.MemAt Fin.elim0 (coverFlow (a + c.step.position.time) x) := by
  have hh := c.sound D hc hx
  simpa only [← Flow.map_add, add_comm a] using hh

end QuadraticAffinePointSample
end ABCFlow
