/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NormalFormMeasureNeighborhood

/-! Retain the actual local homeomorphism and analytic inverse, with measure
preservation on its source. No invariant source or planar separation premise. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Set Filter MeasureTheory
open scoped Topology

def AnalyticMeasuredLocalEquivData (K : ℂ → ℂ) (ρ : ℂ → ℝ) : Prop :=
  ∃ g : OpenPartialHomeomorph ℂ ℂ, (g : ℂ → ℂ)=K ∧ 0∈g.source ∧
    (∀ w∈g.source, AnalyticAt ℝ K w) ∧
    (∀ y∈g.target, AnalyticAt ℝ g.symm y) ∧
    (∀ w∈g.source, 0<ρ w) ∧ (∀ y∈g.target, 0<ρ y) ∧
    ∀ S : Set ℂ, MeasurableSet S → S⊆g.source →
      weightedArea ρ (K '' S)=weightedArea ρ S ∧
      Measure.map K ((weightedArea ρ).restrict S)=(weightedArea ρ).restrict (K '' S)

theorem analyticMeasuredLocalEquivData_of_germ {K : ℂ → ℂ} {ρ : ℂ → ℝ} {z : ℂ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (hz : z≠0) (hp : ∀ᶠ w in 𝓝 (0 : ℂ), 0<ρ w)
    (hb : ∀ᶠ w in 𝓝 (0 : ℂ), ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w) :
    AnalyticMeasuredLocalEquivData K ρ := by
  let e : ℂ ≃L[ℝ] ℂ := ContinuousLinearEquiv.smulLeft (Units.mk0 z hz)
  have he : fderiv ℝ K 0=(e : ℂ →L[ℝ] ℂ) := by
    ext w
    simpa [e,Units.smul_def,smul_eq_mul] using h1 w
  have hd : HasStrictFDerivAt K (e : ℂ →L[ℝ] ℂ) 0 := by
    rw [← he]
    exact ha.hasStrictFDerivAt
  let g := hd.toOpenPartialHomeomorph K
  have hgi : AnalyticAt ℝ g.symm 0 := by
    have hi : AnalyticAt ℝ g.symm (K 0) :=
      g.analyticAt_symm' hd.mem_toOpenPartialHomeomorph_source ha he
    simpa only [h0] using hi
  have ht : Tendsto K (𝓝 (0 : ℂ)) (𝓝 (0 : ℂ)) := by
    simpa only [ContinuousAt,h0] using ha.continuousAt
  obtain ⟨V,hV,hV0,_,haV,hpV,hpKV,hbV⟩ := analytic_density_neighborhood ha h0 h1 hz hp hb
  have hn : ∀ᶠ w in 𝓝 (0 : ℂ), w∈V ∧ AnalyticAt ℝ g.symm (K w) := by
    filter_upwards [hV.mem_nhds hV0,ht.eventually hgi.eventually_analyticAt] with w hw hi
    exact ⟨hw,hi⟩
  obtain ⟨U,hU,hUo,hU0⟩ := eventually_nhds_iff.mp hn
  let j := g.restrOpen U hUo
  have hj (w : ℂ) (hw : w∈j.source) : w∈V := (hU w hw.2).1
  refine ⟨j,rfl,⟨hd.mem_toOpenPartialHomeomorph_source,hU0⟩,
    fun w hw => haV w (hj w hw),?_,fun w hw => hpV w (hj w hw),?_,?_⟩
  · intro y hy
    have hx := j.map_target hy
    have hi := (hU (j.symm y) hx.2).2
    have hxy : K (j.symm y)=y := j.right_inv hy
    rw [hxy] at hi
    exact hi
  · intro y hy
    have hpos := hpKV (j.symm y) (hj _ (j.map_target hy))
    have hxy : K (j.symm y)=y := j.right_inv hy
    rwa [hxy] at hpos
  · intro S hS hSj
    have hdS (w : ℂ) (hw : w∈S) := (haV w (hj w (hSj hw))).differentiableAt
    have hpS (w : ℂ) (hw : w∈S) := hpV w (hj w (hSj hw))
    have hpKS (w : ℂ) (hw : w∈S) := hpKV w (hj w (hSj hw))
    have hbS (w : ℂ) (hw : w∈S) := hbV w (hj w (hSj hw))
    exact ⟨weighted_image_mass hS hdS (j.injOn.mono hSj) hpS hpKS hbS,
      weighted_restricted_pushforward hS hdS (j.injOn.mono hSj) hpS hpKS hbS⟩

theorem analyticMeasuredLocalEquivData_of_invariantDensity {H K : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (hz : ‖z‖=1) (hD : InvariantDensityData H K) :
    AnalyticMeasuredLocalEquivData K (ComplexJacobian.jacobian H) := by
  have hz0 : z≠0 := by intro h; simp [h] at hz
  exact analyticMeasuredLocalEquivData_of_germ ha h0 h1 hz0 hD.2.2.1 hD.2.2.2

end ABCFlow.NormalForm

