/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ProfileConjugacyClosure
import ABCFlow.ProfileRadialContinuity
import ABCFlow.RotationOrder

/-! Ordered reconstructed graphs at the same exact real frequency are equal
under either strict radial twist sign for the same original complex map. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalizedProfiles

variable {T : ℝ} [Fact (0 < T)] {m M : ℝ}

theorem periodic_le_of_interval_le {f g : ℝ → ℝ}
    (hf : Function.Periodic f T) (hg : Function.Periodic g T)
    (hle : ∀ θ : Set.Icc (0 : ℝ) T, f θ ≤ g θ) : ∀ θ : ℝ, f θ ≤ g θ := by
  intro θ
  obtain ⟨v, hv, he⟩ := AddCircle.eq_coe_Ico (θ : AddCircle T)
  have hfv : f v = f θ := by
    simpa only [Function.Periodic.lift_coe] using congrArg hf.lift he
  have hgv : g v = g θ := by
    simpa only [Function.Periodic.lift_coe] using congrArg hg.lift he
  simpa only [hfv, hgv] using hle ⟨v, hv.1, hv.2.le⟩

theorem profile_comparable_of_interval (p q : regular (T := T) m M)
    (horder : (∀ θ, radialIntervalProfile p θ ≤ radialIntervalProfile q θ) ∨
      (∀ θ, radialIntervalProfile q θ ≤ radialIntervalProfile p θ)) :
    (∀ θ, profileRadius p θ ≤ profileRadius q θ) ∨
      (∀ θ, profileRadius q θ ≤ profileRadius p θ) := by
  rcases horder with hh | hh
  · exact Or.inl (periodic_le_of_interval_le (profile_radius_periodic p)
      (profile_radius_periodic q) hh)
  · exact Or.inr (periodic_le_of_interval_le (profile_radius_periodic q)
      (profile_radius_periodic p) hh)

def angularMap (F : (ℂ × ℂ) → ℂ × ℂ) (θ r : ℝ) : ℝ :=
  (F ((θ : ℂ), (r : ℂ))).1.re

theorem profile_angular_conjugacy (F : (ℂ × ℂ) → ℂ × ℂ)
    (p : regular (T := T) m M) {ω : ℝ} (hp : (p, ω) ∈ conjugacies F) (u : ℝ) :
    angularMap F (profileAngleIso p u) (profileRadius p (profileAngleIso p u)) =
      profileAngleIso p (u + ω) := by
  have hh := congrArg (fun z : ℂ × ℂ => z.1.re) (hp u)
  change (F (((reconstruct p.val u).1 : ℂ), ((reconstruct p.val u).2 : ℂ))).1.re =
    (reconstruct p.val (u + ω)).1 at hh
  change (F (((profileAngleIso p u : ℝ) : ℂ),
    (((reconstruct p.val ((profileAngleIso p).symm (profileAngleIso p u))).2 : ℝ) : ℂ))).1.re = _
  rw [OrderIso.symm_apply_apply, profile_angle_apply, profile_angle_apply]
  exact hh

theorem ordered_twist_radius_eq (F : (ℂ × ℂ) → ℂ × ℂ)
    (p q : regular (T := T) m M) {ω : ℝ}
    (hp : (p, ω) ∈ conjugacies F) (hq : (q, ω) ∈ conjugacies F)
    (horder : ∀ θ, profileRadius p θ ≤ profileRadius q θ)
    (htwist : ∀ θ, StrictMonoOn (angularMap F θ) (Set.Icc m M)) :
    profileRadius p = profileRadius q :=
  RotationAverage.ordered_twist_graph_unique (profileAngleIso p) (profileAngleIso q)
    (Fact.out : 0 < T) (profile_angle_deck p) (profile_angle_deck q)
    (profile_angular_conjugacy F p hp) (profile_angular_conjugacy F q hq)
    horder (profile_radius_bounds p) (profile_radius_bounds q) htwist

theorem ordered_antitwist_radius_eq (F : (ℂ × ℂ) → ℂ × ℂ)
    (p q : regular (T := T) m M) {ω : ℝ}
    (hp : (p, ω) ∈ conjugacies F) (hq : (q, ω) ∈ conjugacies F)
    (horder : ∀ θ, profileRadius p θ ≤ profileRadius q θ)
    (htwist : ∀ θ, StrictAntiOn (angularMap F θ) (Set.Icc m M)) :
    profileRadius p = profileRadius q :=
  RotationAverage.ordered_antitwist_graph_unique (profileAngleIso p) (profileAngleIso q)
    (Fact.out : 0 < T) (profile_angle_deck p) (profile_angle_deck q)
    (profile_angular_conjugacy F p hp) (profile_angular_conjugacy F q hq)
    horder (profile_radius_bounds p) (profile_radius_bounds q) htwist

theorem comparable_same_frequency_radius_eq (F : (ℂ × ℂ) → ℂ × ℂ)
    (p q : regular (T := T) m M) {ω : ℝ}
    (hp : (p, ω) ∈ conjugacies F) (hq : (q, ω) ∈ conjugacies F)
    (horder : (∀ θ, profileRadius p θ ≤ profileRadius q θ) ∨
      (∀ θ, profileRadius q θ ≤ profileRadius p θ))
    (htwist : (∀ θ, StrictMonoOn (angularMap F θ) (Set.Icc m M)) ∨
      (∀ θ, StrictAntiOn (angularMap F θ) (Set.Icc m M))) :
    profileRadius p = profileRadius q := by
  rcases horder with ho | ho
  · rcases htwist with ht | ht
    · exact ordered_twist_radius_eq F p q hp hq ho ht
    · exact ordered_antitwist_radius_eq F p q hp hq ho ht
  · rcases htwist with ht | ht
    · exact (ordered_twist_radius_eq F q p hq hp ho ht).symm
    · exact (ordered_antitwist_radius_eq F q p hq hp ho ht).symm

end ABCFlow.NormalizedProfiles

