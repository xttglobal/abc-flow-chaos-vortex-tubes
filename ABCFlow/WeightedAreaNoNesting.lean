/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NormalFormMeasureNeighborhood

/-! The finite-measure obstruction to nesting with an open gap.
No planar separation theorem or curve intersection theorem is asserted. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Set MeasureTheory

theorem weightedArea_compact_finite {ρ : ℂ → ℝ} (hρ : Continuous ρ)
    {S : Set ℂ} (hS : IsCompact S) : weightedArea ρ S ≠ ⊤ := by
  letI : IsLocallyFiniteMeasure (weightedArea ρ) :=
    IsLocallyFiniteMeasure.withDensity_ofReal hρ
  exact hS.measure_ne_top

theorem weightedArea_open_pos {ρ : ℂ → ℝ} (hρ : Continuous ρ)
    {O : Set ℂ} (hO : IsOpen O) (hne : O.Nonempty) (hp : ∀ w∈O, 0<ρ w) :
    0<weightedArea ρ O := by
  apply pos_iff_ne_zero.mpr
  intro hz
  have hs : {w : ℂ | ENNReal.ofReal (ρ w)≠0} ∩ O=O := by
    ext w
    exact ⟨fun hw => hw.2,fun hw => ⟨ne_of_gt (ENNReal.ofReal_pos.mpr (hp w hw)),hw⟩⟩
  have hv := (withDensity_apply_eq_zero (ENNReal.continuous_ofReal.comp hρ).measurable).mp hz
  change volume ({w : ℂ | ENNReal.ofReal (ρ w)≠0} ∩ O)=0 at hv
  rw [hs] at hv
  exact (hO.measure_ne_zero volume hne) hv

theorem equal_finite_mass_no_positive_gap {μ : Measure ℂ} {S T O : Set ℂ}
    (hS : MeasurableSet S) (hfin : μ S≠⊤) (heq : μ T=μ S)
    (hST : S⊆T) (hO : O⊆T\S) (hp : 0<μ O) : False := by
  have hzero : μ (T\S)=0 := by
    rw [measure_sdiff hST hS.nullMeasurableSet hfin,heq,tsub_self]
  have hle : μ O≤μ (T\S) := measure_mono hO
  rw [hzero] at hle
  exact (not_lt_of_ge hle) hp

theorem weightedArea_no_open_gap {ρ : ℂ → ℝ} (hρ : Continuous ρ)
    {S T O : Set ℂ} (hS : IsCompact S) (heq : weightedArea ρ T=weightedArea ρ S)
    (hST : S⊆T) (hO : IsOpen O) (hne : O.Nonempty) (hgap : O⊆T\S)
    (hp : ∀ w∈O, 0<ρ w) : False :=
  equal_finite_mass_no_positive_gap hS.measurableSet (weightedArea_compact_finite hρ hS)
    heq hST hgap (weightedArea_open_pos hρ hO hne hp)

theorem localWeightedArea_no_nesting {K : ℂ → ℂ} {ρ : ℂ → ℝ}
    (hρ : Continuous ρ) (hD : LocalWeightedAreaData K ρ) :
    ∃ U : Set ℂ, IsOpen U ∧ 0∈U ∧ ∀ S : Set ℂ, IsCompact S → S⊆U →
      (∀ O : Set ℂ, IsOpen O → O.Nonempty → S⊆K '' S → O⊆(K '' S)\S → False) ∧
      (∀ O : Set ℂ, IsOpen O → O.Nonempty → K '' S⊆S → O⊆S\(K '' S) → False) := by
  obtain ⟨U,hU,hU0,_,ha,hp,hpk,hm⟩ := hD
  refine ⟨U,hU,hU0,?_⟩
  intro S hS hSU
  have heq := (hm S hS.measurableSet hSU).1
  have hcont : ContinuousOn K S := fun w hw =>
    (ha w (hSU hw)).continuousAt.continuousWithinAt
  constructor
  · intro O hO hne hST hgap
    apply weightedArea_no_open_gap hρ hS heq hST hO hne hgap
    intro w hw
    exact hpk w (image_mono hSU (hgap hw).1)
  · intro O hO hne hST hgap
    apply weightedArea_no_open_gap hρ (hS.image_of_continuousOn hcont) heq.symm hST hO hne hgap
    intro w hw
    exact hp w (hSU (hgap hw).1)

theorem coordinate_density_continuous (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) :
    Continuous (ComplexJacobian.jacobian (coordinateChange z Q D)) := by
  apply continuous_iff_continuousAt.mpr
  intro w
  exact (jacobian_analytic (polynomialMap_analytic _ _ _ w)).continuousAt

end ABCFlow.NormalForm

