/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftPlanarFamily
import ABCFlow.InvariantLiftGraphComparison
import ABCFlow.ScalarLabelMeasure
import Mathlib.Logic.Equiv.Set

/-! Exact frequency is Lipschitz in the original invariant-circle area label.
Positive frequency measure therefore gives positive area of the original union,
under the displayed positive radial band and angular comparison bound. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory
open scoped ENNReal NNReal

namespace ABCFlow.Moser.InvariantLiftFamily

variable {K : ℂ → ℂ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ} (S : InvariantLiftFamily K F Ω)

theorem radius_mem_band (ω : Ω) (θ : ℝ) :
    (S.data ω).graphRadiusReal θ ∈ Set.Icc S.lowerRadius S.upperRadius :=
  ⟨(S.lower ω).trans ((S.data ω).graph_radius_bounds θ).1,
    ((S.data ω).graph_radius_bounds θ).2.trans (S.upper ω)⟩

theorem area_label_range_compact : IsCompact (Set.range S.areaLabel) := by
  have hh := S.area_labels_compact
  rw [graphs,← Set.range_comp] at hh
  exact hh

variable {B : ℝ} (hm : 0 < S.lowerRadius) (hB : 0 ≤ B)
variable (hbound : ∀ θ r s : ℝ, r ∈ Set.Icc S.lowerRadius S.upperRadius →
  s ∈ Set.Icc S.lowerRadius S.upperRadius →
  |NormalizedProfiles.angularMap F θ r-NormalizedProfiles.angularMap F θ s| ≤ B*|r-s|)
include hm hB hbound

theorem frequency_area_bound (ω η : Ω) :
    |(η : ℝ)-(ω : ℝ)| ≤ ((4*B/(2*Real.pi))/S.lowerRadius)*
      |S.areaLabel η-S.areaLabel ω| := by
  rw [S.area_label_eq,S.area_label_eq]
  exact (S.data ω).graph_frequency_area_abs (S.data η) (S.irrational ω)
    (fun _ => rfl) (fun _ => rfl) hB hm (S.lower ω) (S.lower η)
    (fun θ => hbound θ _ _ (S.radius_mem_band η θ) (S.radius_mem_band ω θ))

theorem areaLabel_injective : Function.Injective S.areaLabel := by
  intro ω η he
  have hh := S.frequency_area_bound hm hB hbound ω η
  rw [he,sub_self,abs_zero,mul_zero] at hh
  exact Subtype.ext (sub_eq_zero.mp (abs_nonpos_iff.mp hh)).symm

def frequencyAtLabel (a : Set.range S.areaLabel) : ℝ :=
  ((Equiv.ofInjective S.areaLabel (S.areaLabel_injective hm hB hbound)).symm a : Ω)

theorem frequency_at_label_apply (ω : Ω) :
    S.frequencyAtLabel hm hB hbound ⟨S.areaLabel ω,⟨ω,rfl⟩⟩=(ω : ℝ) := by
  unfold frequencyAtLabel
  rw [Equiv.ofInjective_symm_apply]

theorem frequency_at_label_lipschitz :
    LipschitzWith ⟨(4*B/(2*Real.pi))/S.lowerRadius,
      div_nonneg (div_nonneg (mul_nonneg (by norm_num) hB)
        (mul_pos (by norm_num) Real.pi_pos).le) hm.le⟩
      (S.frequencyAtLabel hm hB hbound) := by
  apply LipschitzWith.of_dist_le_mul
  intro a b
  let e := Equiv.ofInjective S.areaLabel (S.areaLabel_injective hm hB hbound)
  have hh := S.frequency_area_bound hm hB hbound (e.symm b) (e.symm a)
  have he (c : Set.range S.areaLabel) : S.areaLabel (e.symm c)=(c : ℝ) :=
    Equiv.apply_ofInjective_symm (S.areaLabel_injective hm hB hbound) c
  rw [he a,he b] at hh
  change |((e.symm a : Ω) : ℝ)-((e.symm b : Ω) : ℝ)| ≤
    ((4*B/(2*Real.pi))/S.lowerRadius)*dist a b
  simpa only [Subtype.dist_eq,Real.dist_eq] using hh

theorem frequency_at_label_range : Set.range (S.frequencyAtLabel hm hB hbound)=Ω := by
  ext ω
  constructor
  · rintro ⟨a,rfl⟩
    exact ((Equiv.ofInjective S.areaLabel (S.areaLabel_injective hm hB hbound)).symm a).property
  · intro hω
    exact ⟨⟨S.areaLabel ⟨ω,hω⟩,⟨⟨ω,hω⟩,rfl⟩⟩,
      S.frequency_at_label_apply hm hB hbound ⟨ω,hω⟩⟩

theorem frequency_volume_le_labels :
    volume Ω ≤ ENNReal.ofReal ((4*B/(2*Real.pi))/S.lowerRadius)*volume (Set.range S.areaLabel) := by
  have hh := ScalarLabelMeasure.volume_range_le (S.frequency_at_label_lipschitz hm hB hbound)
  rw [S.frequency_at_label_range hm hB hbound] at hh
  let J : ℝ≥0 := ⟨(4*B/(2*Real.pi))/S.lowerRadius,
    div_nonneg (div_nonneg (mul_nonneg (by norm_num) hB)
      (mul_pos (by norm_num) Real.pi_pos).le) hm.le⟩
  change volume Ω ≤ (J : ℝ≥0∞)*volume (Set.range S.areaLabel) at hh
  change volume Ω ≤ ENNReal.ofReal (J : ℝ)*volume (Set.range S.areaLabel)
  rw [ENNReal.ofReal_coe_nnreal]
  exact hh

theorem area_labels_positive_volume (hΩ : 0 < volume Ω) :
    0 < volume (Set.range S.areaLabel) := by
  apply ScalarLabelMeasure.positive_volume_of_positive_range (S.frequency_at_label_lipschitz hm hB hbound)
  rwa [S.frequency_at_label_range hm hB hbound]

theorem frequency_volume_le_planar :
    volume Ω ≤ ENNReal.ofReal ((4*B/(2*Real.pi))/S.lowerRadius)*volume S.planarUnion := by
  rw [S.planar_union_volume]
  exact S.frequency_volume_le_labels hm hB hbound

theorem planar_union_positive_volume (hΩ : 0 < volume Ω) : 0 < volume S.planarUnion := by
  rw [S.planar_union_volume]
  exact S.area_labels_positive_volume hm hB hbound hΩ

end ABCFlow.Moser.InvariantLiftFamily

