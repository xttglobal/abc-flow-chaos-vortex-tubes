/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.WeightedLocalArea
import ABCFlow.AnalyticNearIdentityInverse

/-! An actual injective source neighborhood and its weighted measure identity.
The image has positive density, but the source need not be invariant. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Set Filter MeasureTheory
open scoped Topology

theorem analytic_density_neighborhood {K : ℂ → ℂ} {ρ : ℂ → ℝ} {z : ℂ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (hz : z≠0) (hp : ∀ᶠ w in 𝓝 (0 : ℂ), 0<ρ w)
    (hb : ∀ᶠ w in 𝓝 (0 : ℂ), ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w) :
    ∃ U : Set ℂ, IsOpen U ∧ 0∈U ∧ InjOn K U ∧
      (∀ w∈U, AnalyticAt ℝ K w) ∧ (∀ w∈U, 0<ρ w) ∧
      (∀ w∈U, 0<ρ (K w)) ∧
      (∀ w∈U, ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w) := by
  let e : ℂ ≃L[ℝ] ℂ := ContinuousLinearEquiv.smulLeft (Units.mk0 z hz)
  have he : fderiv ℝ K 0=(e : ℂ →L[ℝ] ℂ) := by
    ext w
    simpa [e,Units.smul_def,smul_eq_mul] using h1 w
  have hd : HasStrictFDerivAt K (e : ℂ →L[ℝ] ℂ) 0 := by
    rw [← he]
    exact ha.hasStrictFDerivAt
  let g := hd.toOpenPartialHomeomorph K
  have ht : Tendsto K (𝓝 (0 : ℂ)) (𝓝 (0 : ℂ)) := by
    simpa only [ContinuousAt,h0] using ha.continuousAt
  have hn : ∀ᶠ w in 𝓝 (0 : ℂ), w∈g.source ∧ AnalyticAt ℝ K w ∧
      0<ρ w ∧ 0<ρ (K w) ∧ ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w := by
    filter_upwards [g.open_source.mem_nhds hd.mem_toOpenPartialHomeomorph_source,
      ha.eventually_analyticAt,hp,ht.eventually hp,hb] with w hw hwa hwp hwkp hwb
    exact ⟨hw,hwa,hwp,hwkp,hwb⟩
  obtain ⟨U,hU,hUo,hU0⟩ := eventually_nhds_iff.mp hn
  refine ⟨U,hUo,hU0,?_,fun w hw => (hU w hw).2.1,
    fun w hw => (hU w hw).2.2.1,fun w hw => (hU w hw).2.2.2.1,
    fun w hw => (hU w hw).2.2.2.2⟩
  exact g.injOn.mono (fun w hw => (hU w hw).1)

def LocalWeightedAreaData (K : ℂ → ℂ) (ρ : ℂ → ℝ) : Prop :=
  ∃ U : Set ℂ, IsOpen U ∧ 0∈U ∧ InjOn K U ∧
    (∀ w∈U, AnalyticAt ℝ K w) ∧ (∀ w∈U, 0<ρ w) ∧
    (∀ y∈K '' U, 0<ρ y) ∧
    ∀ S : Set ℂ, MeasurableSet S → S⊆U →
      weightedArea ρ (K '' S)=weightedArea ρ S ∧
      Measure.map K ((weightedArea ρ).restrict S)=(weightedArea ρ).restrict (K '' S)

theorem localWeightedAreaData_of_germ {K : ℂ → ℂ} {ρ : ℂ → ℝ} {z : ℂ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (hz : z≠0) (hp : ∀ᶠ w in 𝓝 (0 : ℂ), 0<ρ w)
    (hb : ∀ᶠ w in 𝓝 (0 : ℂ), ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w) :
    LocalWeightedAreaData K ρ := by
  obtain ⟨U,hU,hU0,hi,haU,hpU,hpK,hbU⟩ := analytic_density_neighborhood ha h0 h1 hz hp hb
  refine ⟨U,hU,hU0,hi,haU,hpU,?_,?_⟩
  · rintro y ⟨w,hw,rfl⟩
    exact hpK w hw
  · intro S hS hSU
    have hdS (w : ℂ) (hw : w∈S) := (haU w (hSU hw)).differentiableAt
    have hpS (w : ℂ) (hw : w∈S) := hpU w (hSU hw)
    have hpKS (w : ℂ) (hw : w∈S) := hpK w (hSU hw)
    have hbS (w : ℂ) (hw : w∈S) := hbU w (hSU hw)
    exact ⟨weighted_image_mass hS hdS (hi.mono hSU) hpS hpKS hbS,
      weighted_restricted_pushforward hS hdS (hi.mono hSU) hpS hpKS hbS⟩

theorem localWeightedAreaData_of_invariantDensity {H K : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (hz : ‖z‖=1) (hD : InvariantDensityData H K) :
    LocalWeightedAreaData K (ComplexJacobian.jacobian H) := by
  have hz0 : z≠0 := by intro h; simp [h] at hz
  exact localWeightedAreaData_of_germ ha h0 h1 hz0 hD.2.2.1 hD.2.2.2

end ABCFlow.NormalForm

