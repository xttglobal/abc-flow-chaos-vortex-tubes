/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ProfileGlobalClosure
import ABCFlow.RealAngleGraph

/-! Compact profiles with global half-Lipschitz displacement and radial
bounds have genuine degree-one angular inverses and periodic radial graphs. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NormalizedProfiles

variable {T : ℝ} [Fact (0 < T)]

def regular (m M : ℝ) : Set (Profile T) :=
  {p | p ∈ envelope (Fact.out : 0 < T).le m M ∧
    LipschitzWith (1/2) (fun u => (reconstruct p u).1 - u) ∧
    LipschitzWith (1/2) (fun u => (reconstruct p u).2)}

theorem regular_closed (m M : ℝ) : IsClosed (regular (T := T) m M) :=
  (envelope_closed (Fact.out : 0 < T).le m M).inter
    ((closed_global_angular_lipschitz (1/2)).inter (closed_global_radial_lipschitz (1/2)))

theorem regular_compact (m M : ℝ) : IsCompact (regular (T := T) m M) :=
  (envelope_compact (Fact.out : 0 < T).le m M).of_isClosed_subset
    (regular_closed m M) (fun _ hp => hp.1)

theorem closure_subset_regular {m M : ℝ} {A : Set (Profile T)}
    (hA : A ⊆ regular m M) : closure A ⊆ regular m M :=
  closure_minimal hA (regular_closed m M)

variable {m M : ℝ}

def profileAngleIso (p : regular (T := T) m M) : ℝ ≃o ℝ :=
  RealAngleGraph.angleEquiv p.property.2.1 (by norm_num)
    (fun u => (reconstruct_bounds p.property.1 u).2.2)

theorem profile_angle_apply (p : regular (T := T) m M) (u : ℝ) :
    profileAngleIso p u = (reconstruct p.val u).1 := by
  change u + ((reconstruct p.val u).1 - u) = (reconstruct p.val u).1
  ring

theorem profile_angle_inverse_lipschitz (p : regular (T := T) m M) :
    LipschitzWith 2 (profileAngleIso p).symm := by
  have hsep (u v : ℝ) : |u - v| ≤ 2 * |(reconstruct p.val u).1 - (reconstruct p.val v).1| := by
    have hh := lipschitzWith_iff_norm_sub_le.mp p.property.2.1 u v
    simp only [Real.norm_eq_abs, NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] at hh
    have htri := norm_sub_le ((reconstruct p.val u).1 - (reconstruct p.val v).1)
      (((reconstruct p.val u).1 - u) - ((reconstruct p.val v).1 - v))
    have he : ((reconstruct p.val u).1 - (reconstruct p.val v).1) -
        (((reconstruct p.val u).1 - u) - ((reconstruct p.val v).1 - v)) = u - v := by ring
    rw [he] at htri
    simp only [Real.norm_eq_abs] at htri
    linarith
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  have hh := hsep ((profileAngleIso p).symm u) ((profileAngleIso p).symm v)
  rw [← profile_angle_apply, ← profile_angle_apply,
    OrderIso.apply_symm_apply, OrderIso.apply_symm_apply] at hh
  simpa only [Real.norm_eq_abs, NNReal.coe_ofNat] using hh

theorem profile_angle_deck (p : regular (T := T) m M) (u : ℝ) :
    profileAngleIso p (u + T) = profileAngleIso p u + T := by
  simp only [profile_angle_apply, reconstruct_deck, Prod.fst_add]

def profileRadius (p : regular (T := T) m M) (θ : ℝ) : ℝ :=
  (reconstruct p.val ((profileAngleIso p).symm θ)).2

theorem profile_radius_lipschitz (p : regular (T := T) m M) :
    LipschitzWith 1 (profileRadius p) := by
  have hh := p.property.2.2.comp (profile_angle_inverse_lipschitz p)
  norm_num at hh
  exact hh

theorem profile_radius_periodic (p : regular (T := T) m M) :
    Function.Periodic (profileRadius p) T := by
  have hinv (θ : ℝ) : (profileAngleIso p).symm (θ + T) =
      (profileAngleIso p).symm θ + T := by
    apply (profileAngleIso p).injective
    rw [OrderIso.apply_symm_apply, profile_angle_deck, OrderIso.apply_symm_apply]
  intro θ
  simp only [profileRadius, hinv, reconstruct_deck, Prod.snd_add, add_zero]

theorem profile_radius_bounds (p : regular (T := T) m M) (θ : ℝ) :
    m ≤ profileRadius p θ ∧ profileRadius p θ ≤ M :=
  ⟨(reconstruct_bounds p.property.1 _).1, (reconstruct_bounds p.property.1 _).2.1⟩

theorem profile_pair_range (p : regular (T := T) m M) :
    Set.range (reconstruct p.val) = Set.range (fun θ => (θ, profileRadius p θ)) := by
  ext z
  constructor
  · rintro ⟨u, rfl⟩
    refine ⟨profileAngleIso p u, ?_⟩
    change (profileAngleIso p u,
      (reconstruct p.val ((profileAngleIso p).symm (profileAngleIso p u))).2) = reconstruct p.val u
    rw [OrderIso.symm_apply_apply, profile_angle_apply]
  · rintro ⟨θ, rfl⟩
    refine ⟨(profileAngleIso p).symm θ, ?_⟩
    apply Prod.ext
    · rw [← profile_angle_apply, OrderIso.apply_symm_apply]
    · rfl

end ABCFlow.NormalizedProfiles

