/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ProfileRadialGraph

/-! Quantitative dependence of the extracted graph on a regular profile.
The supremum metric controls inverse angles and radii with constant two. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalizedProfiles

variable {T : ℝ} [Fact (0 < T)] {m M : ℝ}

theorem profile_inverse_difference (p q : regular (T := T) m M) (θ : ℝ) :
    dist ((profileAngleIso p).symm θ) ((profileAngleIso q).symm θ) ≤
      2 * dist p.val q.val := by
  have hh := (profile_angle_inverse_lipschitz p).dist_le_mul θ
    (profileAngleIso p ((profileAngleIso q).symm θ))
  rw [OrderIso.symm_apply_apply] at hh
  simp only [NNReal.coe_ofNat] at hh
  have hg := (reconstruct_profile_lipschitz ((profileAngleIso q).symm θ)).dist_le_mul q.val p.val
  simp only [NNReal.coe_one, one_mul, Prod.dist_eq] at hg
  have hf := (le_max_left _ _).trans hg
  rw [← profile_angle_apply q, ← profile_angle_apply p, OrderIso.apply_symm_apply,
    dist_comm q.val p.val] at hf
  linarith

theorem profile_radius_difference (p q : regular (T := T) m M) (θ : ℝ) :
    dist (profileRadius p θ) (profileRadius q θ) ≤ 2 * dist p.val q.val := by
  have hi := profile_inverse_difference p q θ
  have hr := p.property.2.2.dist_le_mul ((profileAngleIso p).symm θ) ((profileAngleIso q).symm θ)
  simp only [NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] at hr
  have hg := (reconstruct_profile_lipschitz ((profileAngleIso q).symm θ)).dist_le_mul p.val q.val
  simp only [NNReal.coe_one, one_mul, Prod.dist_eq] at hg
  have hf := (le_max_right _ _).trans hg
  have htri := dist_triangle
    (reconstruct p.val ((profileAngleIso p).symm θ)).2
    (reconstruct p.val ((profileAngleIso q).symm θ)).2
    (reconstruct q.val ((profileAngleIso q).symm θ)).2
  change dist (reconstruct p.val ((profileAngleIso p).symm θ)).2
    (reconstruct q.val ((profileAngleIso q).symm θ)).2 ≤ 2 * dist p.val q.val
  linarith

def radialIntervalProfile (p : regular (T := T) m M) : C(Set.Icc (0 : ℝ) T, ℝ) :=
  ⟨fun θ => profileRadius p θ, (profile_radius_lipschitz p).continuous.comp continuous_subtype_val⟩

theorem radial_interval_profile_lipschitz :
    LipschitzWith 2 (radialIntervalProfile (T := T) (m := m) (M := M)) := by
  apply LipschitzWith.of_dist_le_mul
  intro p q
  simp only [NNReal.coe_ofNat, Subtype.dist_eq]
  apply (ContinuousMap.dist_le (mul_nonneg (by norm_num) dist_nonneg)).mpr
  intro θ
  exact profile_radius_difference p q θ

theorem radial_interval_profiles_compact :
    IsCompact (Set.range (radialIntervalProfile (T := T) (m := m) (M := M))) := by
  letI : CompactSpace (regular (T := T) m M) :=
    isCompact_iff_compactSpace.mp (regular_compact m M)
  exact isCompact_range radial_interval_profile_lipschitz.continuous

end ABCFlow.NormalizedProfiles

