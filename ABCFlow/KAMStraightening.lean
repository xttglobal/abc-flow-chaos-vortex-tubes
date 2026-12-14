/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxCoordinates
import ABCFlow.TriangularStraightening

/-! The actual integral flux coordinates for both recorded KAM sections.
The lower endpoint is arbitrary; positivity is required on the set where
injectivity and the measure identity are asserted. No numerical core or
Moser theorem is assumed or supplied by this file.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM

open Set MeasureTheory
open scoped Topology ContDiff

/-- The first coordinate of the flux straightening, with exact lower endpoint. -/
def integralPrimitive (c : Core) (a₀ : ℝ) (u : Plane) : ℝ :=
  primitive c (u 0) (u 1) - primitive c a₀ (u 1)

def straighten (c : Core) (a₀ : ℝ) : Plane → Plane :=
  TriangularStraightening.map (integralPrimitive c a₀)

theorem integralPrimitive_eq_integral (c : Core) (a₀ : ℝ) (u : Plane) :
    integralPrimitive c a₀ u = ∫ s in a₀..u 0, density c ![s, u 1] := by
  rw [integral_density]
  rfl

theorem integralPrimitive_contDiff (c : Core) (a₀ : ℝ) (n : ℕ∞ω) :
    ContDiff ℝ n (integralPrimitive c a₀) := by
  cases c <;> unfold integralPrimitive primitive <;> fun_prop

theorem integralPrimitive_analyticAt (c : Core) (a₀ : ℝ) (u : Plane) :
    AnalyticAt ℝ (integralPrimitive c a₀) u :=
  (integralPrimitive_contDiff c a₀ ω).contDiffAt.analyticAt

theorem integralPrimitive_hasDerivAt (c : Core) (a₀ a b : ℝ) :
    HasDerivAt (fun s => integralPrimitive c a₀ ![s, b]) (density c ![a, b]) a := by
  simpa [integralPrimitive] using! (primitive_hasDerivAt c a b).sub_const (primitive c a₀ b)

theorem straighten_analyticAt (c : Core) (a₀ : ℝ) (u : Plane) :
    AnalyticAt ℝ (straighten c a₀) u :=
  TriangularStraightening.analyticAt_map (integralPrimitive_analyticAt c a₀ u)

theorem straighten_det (c : Core) (a₀ : ℝ) (u : Plane) :
    (fderiv ℝ (straighten c a₀) u).toLinearMap.det = density c u := by
  have he : ![u 0, u 1] = u := by ext i; fin_cases i <;> rfl
  exact TriangularStraightening.det_fderiv
    (integralPrimitive_analyticAt c a₀ u).differentiableAt
    (he ▸ integralPrimitive_hasDerivAt c a₀ (u 0) (u 1))

theorem straighten_injOn (c : Core) (a₀ : ℝ) {U : Set Plane}
    (hslice : ∀ b, Convex ℝ {a | (![a, b] : Plane) ∈ U})
    (hpos : ∀ u ∈ U, 0 < density c u) : InjOn (straighten c a₀) U :=
  TriangularStraightening.injOn_map (integralPrimitive_contDiff c a₀ 0).continuous
    (integralPrimitive_hasDerivAt c a₀) hslice hpos

theorem straighten_localInverse (c : Core) (a₀ : ℝ) (u : Plane)
    (hpos : 0 < density c u) :
    ∃ g : OpenPartialHomeomorph Plane Plane, (g : Plane → Plane) = straighten c a₀ ∧
      u ∈ g.source ∧ AnalyticAt ℝ g.symm (straighten c a₀ u) := by
  apply TriangularStraightening.exists_analytic_localInverse (straighten_analyticAt c a₀ u)
  rw [straighten_det]
  exact hpos.ne'

theorem straighten_map_flux (c : Core) (a₀ : ℝ) {U : Set Plane}
    (hU : MeasurableSet U)
    (hslice : ∀ b, Convex ℝ {a | (![a, b] : Plane) ∈ U})
    (hpos : ∀ u ∈ U, 0 < density c u) :
    Measure.map (straighten c a₀)
      ((volume.restrict U).withDensity (fun u => ENNReal.ofReal (density c u))) =
      volume.restrict (straighten c a₀ '' U) :=
  TriangularStraightening.map_flux_measure hU
    (fun u => (integralPrimitive_analyticAt c a₀ u).differentiableAt)
    (integralPrimitive_hasDerivAt c a₀) hslice hpos

/-- Changing lower endpoint is exactly a shear in the second coordinate. -/
theorem straighten_change_lower (c : Core) (a₀ a₁ : ℝ) (u : Plane) :
    straighten c a₁ u =
      ![(straighten c a₀ u) 0 + primitive c a₀ (u 1) - primitive c a₁ (u 1), u 1] := by
  ext i
  fin_cases i <;> simp [straighten, TriangularStraightening.map, integralPrimitive] <;> ring

/-- The centered coordinates used by the cubic calculation send their center to zero. -/
def centeredStraighten (c : Core) (m : Plane) (u : Plane) : Plane :=
  straighten c (m 0) u - ![0, m 1]

@[simp] theorem centeredStraighten_self (c : Core) (m : Plane) :
    centeredStraighten c m m = 0 := by
  ext i
  fin_cases i <;> simp [centeredStraighten, straighten,
    TriangularStraightening.map, integralPrimitive]

theorem centeredStraighten_analyticAt (c : Core) (m u : Plane) :
    AnalyticAt ℝ (centeredStraighten c m) u := by
  simpa [centeredStraighten] using! (straighten_analyticAt c (m 0) u).sub
    (analyticAt_const (v := (![0, m 1] : Plane)))

theorem centeredStraighten_det (c : Core) (m u : Plane) :
    (fderiv ℝ (centeredStraighten c m) u).toLinearMap.det = density c u := by
  have hd := (straighten_analyticAt c (m 0) u).differentiableAt.hasFDerivAt.sub_const
    (![0, m 1] : Plane)
  rw [show fderiv ℝ (centeredStraighten c m) u = fderiv ℝ (straighten c (m 0)) u from hd.fderiv]
  exact straighten_det c (m 0) u

end ABCFlow.KAM

