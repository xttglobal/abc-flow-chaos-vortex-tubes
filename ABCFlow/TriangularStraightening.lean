/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticImplicit
import ABCFlow.HSet
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-! Triangular analytic flux coordinates.

Given an actual analytic primitive F with positive first partial derivative,
the map (a,b) -> (F(a,b),b) has that derivative as its Jacobian, is injective
on sets with interval horizontal slices, has analytic local inverses, and
pushes the corresponding flux measure to ordinary Lebesgue measure.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.TriangularStraightening

open Filter Set MeasureTheory
open scoped Topology

def map (F : Plane → ℝ) (u : Plane) : Plane := ![F u, u 1]

def derivative (D : Plane →L[ℝ] ℝ) : Plane →L[ℝ] Plane :=
  ContinuousLinearMap.pi ![D, ContinuousLinearMap.proj 1]

theorem hasFDerivAt {F : Plane → ℝ} {D : Plane →L[ℝ] ℝ} {u : Plane}
    (hF : HasFDerivAt F D u) : HasFDerivAt (map F) (derivative D) u := by
  apply hasFDerivAt_pi.mpr
  intro i
  fin_cases i
  · exact hF
  · exact hasFDerivAt_apply 1 u

theorem det_derivative (D : Plane →L[ℝ] ℝ) :
    (derivative D).toLinearMap.det = D (Pi.single 0 1) := by
  rw [← LinearMap.det_toMatrix']
  rw [Matrix.det_fin_two]
  simp [derivative, LinearMap.toMatrix'_apply]

theorem first_partial {F : Plane → ℝ} {a b ρ : ℝ}
    (hf : DifferentiableAt ℝ F ![a, b])
    (hρ : HasDerivAt (fun s => F ![s, b]) ρ a) :
    fderiv ℝ F ![a, b] (Pi.single 0 1) = ρ := by
  have hp : HasDerivAt (fun s : ℝ => (![s, b] : Plane)) (Pi.single 0 1) a := by
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa using! hasDerivAt_id a
    · simpa using! hasDerivAt_const a b
  exact (hf.hasFDerivAt.comp_hasDerivAt a hp).unique hρ

theorem det_fderiv {F : Plane → ℝ} {u : Plane} {ρ : ℝ}
    (hf : DifferentiableAt ℝ F u)
    (hρ : HasDerivAt (fun s => F ![s, u 1]) ρ (u 0)) :
    (fderiv ℝ (map F) u).toLinearMap.det = ρ := by
  rw [(hasFDerivAt hf.hasFDerivAt).fderiv, det_derivative]
  have hu : ![u 0, u 1] = u := by ext i; fin_cases i <;> rfl
  have h := first_partial (hu.symm ▸ hf) hρ
  simpa only [hu] using h

theorem analyticAt_map {F : Plane → ℝ} {u : Plane} (hf : AnalyticAt ℝ F u) :
    AnalyticAt ℝ (map F) u := by
  apply AnalyticAt.pi
  intro i
  fin_cases i
  · exact hf
  · exact (ContinuousLinearMap.proj 1 : Plane →L[ℝ] ℝ).analyticAt u

/-- Positivity on interval horizontal slices gives global injectivity on U. -/
theorem injOn_map {F : Plane → ℝ} {ρ : Plane → ℝ} {U : Set Plane}
    (hF : Continuous F)
    (hd : ∀ a b, HasDerivAt (fun s => F ![s, b]) (ρ ![a, b]) a)
    (hslice : ∀ b, Convex ℝ {a | (![a, b] : Plane) ∈ U})
    (hpos : ∀ u ∈ U, 0 < ρ u) : InjOn (map F) U := by
  intro u hu v hv huv
  have h1 : u 1 = v 1 := congrFun huv 1
  have h0 : F u = F v := congrFun huv 0
  have eta (w : Plane) : ![w 0, w 1] = w := by ext i; fin_cases i <;> rfl
  have hm : StrictMonoOn (fun a => F ![a, u 1]) {a | (![a, u 1] : Plane) ∈ U} := by
    apply strictMonoOn_of_deriv_pos (hslice (u 1))
      ((hF.comp (by fun_prop)).continuousOn)
    intro a ha
    change 0 < deriv (fun s => F ![s, u 1]) a
    rw [(hd a (u 1)).deriv]
    exact hpos _ (show a ∈ {a | (![a, u 1] : Plane) ∈ U} from interior_subset ha)
  have hu' : (![u 0, u 1] : Plane) ∈ U := by simpa [eta] using hu
  have hv' : (![v 0, u 1] : Plane) ∈ U := by simpa [h1, eta] using hv
  have he : F ![u 0, u 1] = F ![v 0, u 1] := by
    rw [eta u, h1, eta v]
    exact h0
  have hzero := hm.injOn hu' hv' he
  ext i
  fin_cases i
  · exact hzero
  · exact h1

/-- An analytic map with nonzero determinant has an analytic local inverse. -/
theorem exists_analytic_localInverse {f : Plane → Plane} {u : Plane}
    (hf : AnalyticAt ℝ f u) (hdet : (fderiv ℝ f u).toLinearMap.det ≠ 0) :
    ∃ g : OpenPartialHomeomorph Plane Plane, (g : Plane → Plane) = f ∧
      u ∈ g.source ∧ AnalyticAt ℝ g.symm (f u) := by
  let D := fderiv ℝ f u
  have hunit : IsUnit D.toLinearMap :=
    (LinearMap.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hdet)
  have hker : D.ker = ⊥ := (LinearMap.isUnit_iff_ker_eq_bot _).mp hunit
  have hrange : D.range = ⊤ := (LinearMap.isUnit_iff_range_eq_top _).mp hunit
  let e : Plane ≃L[ℝ] Plane := ContinuousLinearEquiv.ofBijective D hker hrange
  have he : (e : Plane →L[ℝ] Plane) = D := ContinuousLinearEquiv.coe_ofBijective ..
  have hd : HasStrictFDerivAt f (e : Plane →L[ℝ] Plane) u := by
    rw [he]
    exact hf.hasStrictFDerivAt
  let g := hd.toOpenPartialHomeomorph f
  refine ⟨g, rfl, hd.mem_toOpenPartialHomeomorph_source, ?_⟩
  exact g.analyticAt_symm' hd.mem_toOpenPartialHomeomorph_source hf hd.hasFDerivAt.fderiv

theorem localInverse {F : Plane → ℝ} {u : Plane} {ρ : ℝ}
    (hF : AnalyticAt ℝ F u)
    (hd : HasDerivAt (fun s => F ![s, u 1]) ρ (u 0)) (hρ : 0 < ρ) :
    ∃ g : OpenPartialHomeomorph Plane Plane, (g : Plane → Plane) = map F ∧
      u ∈ g.source ∧ AnalyticAt ℝ g.symm (map F u) := by
  apply exists_analytic_localInverse (analyticAt_map hF)
  rw [det_fderiv hF.differentiableAt hd]
  exact hρ.ne'

/-- The pushforward is an equality of actual measures, not just a determinant identity. -/
theorem map_flux_measure {F : Plane → ℝ} {ρ : Plane → ℝ} {U : Set Plane}
    (hU : MeasurableSet U) (hF : Differentiable ℝ F)
    (hd : ∀ a b, HasDerivAt (fun s => F ![s, b]) (ρ ![a, b]) a)
    (hslice : ∀ b, Convex ℝ {a | (![a, b] : Plane) ∈ U})
    (hpos : ∀ u ∈ U, 0 < ρ u) :
    Measure.map (map F) ((volume.restrict U).withDensity (fun u => ENNReal.ofReal (ρ u))) =
      volume.restrict (map F '' U) := by
  have hj (u : Plane) : (fderiv ℝ (map F) u).toLinearMap.det = ρ u := by
    have he : ![u 0, u 1] = u := by ext i; fin_cases i <;> rfl
    exact det_fderiv (hF u) (he ▸ hd (u 0) (u 1))
  have he : (volume.restrict U).withDensity (fun u => ENNReal.ofReal (ρ u)) =
      (volume.restrict U).withDensity
        (fun u => ENNReal.ofReal |(fderiv ℝ (map F) u).toLinearMap.det|) := by
    apply withDensity_congr_ae
    filter_upwards [ae_restrict_mem hU] with u hu
    rw [hj, abs_of_pos (hpos u hu)]
  rw [he]
  exact map_withDensity_abs_det_fderiv_eq_addHaar volume hU.nullMeasurableSet
    (fun u _ => (hasFDerivAt (hF u).hasFDerivAt).differentiableAt.hasFDerivAt.hasFDerivWithinAt)
    (injOn_map hF.continuous hd hslice hpos)

end ABCFlow.TriangularStraightening

