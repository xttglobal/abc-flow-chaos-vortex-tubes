/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnDerivativeLift
import ABCFlow.Clearance

/-! Section-plus-flow coordinates and the direct-sum geometry of corrected
hyperbolic directions. These facts do not assume an unproved orbit or numerical
enclosure. The final rectangle specialization uses the actual ABC field.
-/

set_option autoImplicit false
namespace ABCFlow
namespace HSet

theorem chartDerivative_vertical (N : HSet) (v : Plane) : N.chartDerivative v 2 = 0 := by
  simp [chartDerivative]

theorem coordinatesDerivative_chartDerivative (N : HSet) (hN : N.determinant ≠ 0)
    (v : Plane) : N.coordinatesDerivative (N.chartDerivative v) = v := by
  rw [N.coordinatesDerivative_apply]
  ext i
  fin_cases i
  · change (((N.exit 0 * v 0 + N.entry 0 * v 1) * N.entry 1 -
      (N.exit 1 * v 0 + N.entry 1 * v 1) * N.entry 0) / N.determinant) = v 0
    field_simp [hN]
    simp only [determinant]
    ring
  · change ((N.exit 0 * (N.exit 1 * v 0 + N.entry 1 * v 1) -
      N.exit 1 * (N.exit 0 * v 0 + N.entry 0 * v 1)) / N.determinant) = v 1
    field_simp [hN]
    simp only [determinant]
    ring

theorem chartDerivative_injective (N : HSet) (hN : N.determinant ≠ 0) :
    Function.Injective N.chartDerivative := by
  intro v w h
  have hh := congrArg N.coordinatesDerivative h
  simpa only [N.coordinatesDerivative_chartDerivative hN] using hh

/-- An explicit, unique decomposition; the denominator is the actual
vertical field component rather than a numerical proxy. -/
theorem sectionFlow_decomposition (N : HSet) (hN : N.determinant ≠ 0)
    (F : Space) (hF : F 2 ≠ 0) (w : Space) :
    w = N.chartDerivative (N.coordinatesDerivative (w - (w 2 / F 2) • F)) +
      (w 2 / F 2) • F := by
  rw [N.chartDerivative_coordinatesDerivative hN]
  · abel
  · change w 2 - (w 2 / F 2) * F 2 = 0
    rw [div_mul_cancel₀ _ hF, sub_self]

theorem sectionFlow_unique (N : HSet) (hN : N.determinant ≠ 0)
    (F : Space) (hF : F 2 ≠ 0) {v w : Plane} {c d : ℝ}
    (h : N.chartDerivative v + c • F = N.chartDerivative w + d • F) :
    v = w ∧ c = d := by
  have hh := congrFun h 2
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, N.chartDerivative_vertical,
    zero_add] at hh
  have hc : c = d := mul_right_cancel₀ hF hh
  refine ⟨N.chartDerivative_injective hN ?_, hc⟩
  rw [hc] at h
  exact add_right_cancel h

noncomputable def correctedDirection (N : HSet) (F : Space) (v : Plane) (c : ℝ) : Space :=
  N.chartDerivative v + c • F

theorem correctedDirection_ne_zero (N : HSet) (hN : N.determinant ≠ 0)
    (F : Space) (hF : F 2 ≠ 0) {v : Plane} (hv : v ≠ 0) (c : ℝ) :
    N.correctedDirection F v c ≠ 0 := by
  intro h
  have he : N.chartDerivative v + c • F = N.chartDerivative 0 + (0 : ℝ) • F := by
    simpa only [correctedDirection, map_zero, zero_smul, add_zero] using h
  exact hv (N.sectionFlow_unique hN F hF he).1

open ConeGraphTransform

/-- Arbitrary flow-direction corrections preserve the full three-dimensional
spanning property of the uniformly separated section directions. -/
theorem correctedDirections_span (N : HSet) (hN : N.determinant ≠ 0)
    (F : Space) (hF : F 2 ≠ 0) (u s : ℝ) (hu : |u| ≤ 1 / 6) (hs : |s| ≤ 1)
    (fu fs : ℝ) (w : Space) :
    ∃ a b c : ℝ, w = a • N.correctedDirection F (unstableVector u) fu +
      b • N.correctedDirection F (stableVector s) fs + c • F := by
  obtain ⟨a, b, hab⟩ := (splitting u s hu hs).2
    (N.coordinatesDerivative (w - (w 2 / F 2) • F))
  refine ⟨a, b, w 2 / F 2 - a * fu - b * fs, ?_⟩
  calc
    w = N.chartDerivative (a • unstableVector u + b • stableVector s) +
        (w 2 / F 2) • F := by rw [← hab]; exact N.sectionFlow_decomposition hN F hF w
    _ = _ := by
      simp only [correctedDirection, map_add, map_smul, smul_add, sub_smul, mul_smul]
      abel

/-- The coefficients in the preceding spanning representation are unique.
This is the direct-sum assertion, not merely three nonzero vectors. -/
theorem correctedDirections_unique (N : HSet) (hN : N.determinant ≠ 0)
    (F : Space) (hF : F 2 ≠ 0) (u s : ℝ) (hu : |u| ≤ 1 / 6) (hs : |s| ≤ 1)
    (fu fs : ℝ) {a b c d e f : ℝ}
    (h : a • N.correctedDirection F (unstableVector u) fu +
        b • N.correctedDirection F (stableVector s) fs + c • F =
      d • N.correctedDirection F (unstableVector u) fu +
        e • N.correctedDirection F (stableVector s) fs + f • F) :
    a = d ∧ b = e ∧ c = f := by
  have he : N.chartDerivative (a • unstableVector u + b • stableVector s) +
      (a * fu + b * fs + c) • F =
      N.chartDerivative (d • unstableVector u + e • stableVector s) +
      (d * fu + e * fs + f) • F := by
    simpa only [correctedDirection, map_add, map_smul, smul_add, add_smul,
      mul_smul, add_assoc, add_left_comm, add_comm] using h
  obtain ⟨hvs, hcoeff⟩ := N.sectionFlow_unique hN F hF he
  obtain ⟨had, hbe⟩ := splitting_unique u s hu hs hvs
  exact ⟨had, hbe, by rw [had, hbe] at hcoeff; linarith⟩

end HSet

namespace PhysicalSectionSplitting
open ConeGraphTransform

/-- Actual frozen ABC sections, with no separate transversality hypothesis.
The supplied cone slopes and correction heights may be any real numbers
satisfying the displayed slope bounds. -/
theorem actual_rectangle (i : Fin 8) (x : HSet.square)
    (u s : ℝ) (hu : |u| ≤ 1 / 6) (hs : |s| ≤ 1) (fu fs : ℝ) :
    let N := Geometry.rectangles i
    let F := field (N.chart x)
    (∀ w : Space, ∃ a b c : ℝ,
      w = a • N.correctedDirection F (unstableVector u) fu +
        b • N.correctedDirection F (stableVector s) fs + c • F) ∧
    (∀ a b c d e f : ℝ,
      a • N.correctedDirection F (unstableVector u) fu +
          b • N.correctedDirection F (stableVector s) fs + c • F =
        d • N.correctedDirection F (unstableVector u) fu +
          e • N.correctedDirection F (stableVector s) fs + f • F →
      a = d ∧ b = e ∧ c = f) := by
  dsimp only
  have hF : field ((Geometry.rectangles i).chart x) 2 ≠ 0 := by
    have hh := Clearance.field_speed_uniform i x.property
    linarith
  exact ⟨(Geometry.rectangles i).correctedDirections_span
      (Geometry.rectangles_nondegenerate i) _ hF u s hu hs fu fs,
    fun _ _ _ _ _ _ he => (Geometry.rectangles i).correctedDirections_unique
      (Geometry.rectangles_nondegenerate i) _ hF u s hu hs fu fs he⟩

end PhysicalSectionSplitting
end ABCFlow

