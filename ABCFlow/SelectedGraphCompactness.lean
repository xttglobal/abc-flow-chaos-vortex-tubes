/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ProfileGraphUniqueness
import ABCFlow.ContinuousProfileOrder

/-! Compactness of the original selected radial graph family. The selection
need not be continuous: ordered exact-frequency uniqueness identifies the
radial image of its profile/frequency closure with its original radial image. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalizedProfiles

variable {T : ℝ} [Fact (0 < T)] {m M : ℝ} {Ω : Set ℝ}

def selectedPairs (select : Ω → regular (T := T) m M) :
    Set (regular (T := T) m M × ℝ) := Set.range (fun ω => (select ω, (ω : ℝ)))

theorem selected_closure_mem (select : Ω → regular (T := T) m M)
    (F : (ℂ × ℂ) → ℂ × ℂ) (hΩ : IsCompact Ω)
    (hF : ContinuousOn F (realBand m M))
    (hdyn : ∀ ω : Ω, (select ω, (ω : ℝ)) ∈ conjugacies F)
    {z : regular (T := T) m M × ℝ} (hz : z ∈ closure (selectedPairs select)) :
    z.2 ∈ Ω ∧ z ∈ conjugacies F := by
  have hin : selectedPairs select ⊆ (Set.univ ×ˢ Ω) ∩ conjugacies F := by
    rintro _ ⟨ω, rfl⟩
    exact ⟨⟨Set.mem_univ _, ω.property⟩, hdyn ω⟩
  have hh := closure_minimal hin (compact_conjugacies F hF hΩ).isClosed hz
  exact ⟨hh.1.2, hh.2⟩

theorem selected_closure_compact (select : Ω → regular (T := T) m M)
    (F : (ℂ × ℂ) → ℂ × ℂ) (hΩ : IsCompact Ω)
    (hF : ContinuousOn F (realBand m M))
    (hdyn : ∀ ω : Ω, (select ω, (ω : ℝ)) ∈ conjugacies F) :
    IsCompact (closure (selectedPairs select)) := by
  apply (compact_conjugacies F hF hΩ).closure_of_subset
  rintro _ ⟨ω, rfl⟩
  exact ⟨⟨Set.mem_univ _, ω.property⟩, hdyn ω⟩

theorem selected_closure_comparable (select : Ω → regular (T := T) m M)
    (horder : ∀ ω η : Ω,
      (∀ θ, profileRadius (select ω) θ ≤ profileRadius (select η) θ) ∨
      (∀ θ, profileRadius (select η) θ ≤ profileRadius (select ω) θ))
    {z : regular (T := T) m M × ℝ} (hz : z ∈ closure (selectedPairs select)) (η : Ω) :
    (∀ θ, profileRadius z.1 θ ≤ profileRadius (select η) θ) ∨
      (∀ θ, profileRadius (select η) θ ≤ profileRadius z.1 θ) := by
  have hc : IsClosed {z : regular (T := T) m M × ℝ |
      (∀ θ, radialIntervalProfile z.1 θ ≤ radialIntervalProfile (select η) θ) ∨
      (∀ θ, radialIntervalProfile (select η) θ ≤ radialIntervalProfile z.1 θ)} :=
    (ProfileOrder.closed_comparable (radialIntervalProfile (select η))).preimage
      (radial_interval_profile_lipschitz.continuous.comp continuous_fst)
  apply profile_comparable_of_interval
  apply closure_minimal (t := {z : regular (T := T) m M × ℝ |
    (∀ θ, radialIntervalProfile z.1 θ ≤ radialIntervalProfile (select η) θ) ∨
    (∀ θ, radialIntervalProfile (select η) θ ≤ radialIntervalProfile z.1 θ)}) ?_ hc hz
  rintro _ ⟨ω, rfl⟩
  rcases horder ω η with hh | hh
  · exact Or.inl (fun θ => hh θ)
  · exact Or.inr (fun θ => hh θ)

theorem selected_closure_radius_eq (select : Ω → regular (T := T) m M)
    (F : (ℂ × ℂ) → ℂ × ℂ) (hΩ : IsCompact Ω)
    (hF : ContinuousOn F (realBand m M))
    (hdyn : ∀ ω : Ω, (select ω, (ω : ℝ)) ∈ conjugacies F)
    (horder : ∀ ω η : Ω,
      (∀ θ, profileRadius (select ω) θ ≤ profileRadius (select η) θ) ∨
      (∀ θ, profileRadius (select η) θ ≤ profileRadius (select ω) θ))
    (htwist : (∀ θ, StrictMonoOn (angularMap F θ) (Set.Icc m M)) ∨
      (∀ θ, StrictAntiOn (angularMap F θ) (Set.Icc m M)))
    {z : regular (T := T) m M × ℝ} (hz : z ∈ closure (selectedPairs select)) :
    ∃ η : Ω, (η : ℝ) = z.2 ∧ profileRadius z.1 = profileRadius (select η) := by
  have hm := selected_closure_mem select F hΩ hF hdyn hz
  let η : Ω := ⟨z.2, hm.1⟩
  refine ⟨η, rfl, ?_⟩
  exact comparable_same_frequency_radius_eq F z.1 (select η) hm.2 (hdyn η)
    (selected_closure_comparable select horder hz η) htwist

theorem selected_radial_image_eq (select : Ω → regular (T := T) m M)
    (F : (ℂ × ℂ) → ℂ × ℂ) (hΩ : IsCompact Ω)
    (hF : ContinuousOn F (realBand m M))
    (hdyn : ∀ ω : Ω, (select ω, (ω : ℝ)) ∈ conjugacies F)
    (horder : ∀ ω η : Ω,
      (∀ θ, profileRadius (select ω) θ ≤ profileRadius (select η) θ) ∨
      (∀ θ, profileRadius (select η) θ ≤ profileRadius (select ω) θ))
    (htwist : (∀ θ, StrictMonoOn (angularMap F θ) (Set.Icc m M)) ∨
      (∀ θ, StrictAntiOn (angularMap F θ) (Set.Icc m M))) :
    (fun z : regular (T := T) m M × ℝ => radialIntervalProfile z.1) ''
      closure (selectedPairs select) =
      Set.range (fun ω : Ω => radialIntervalProfile (select ω)) := by
  ext f
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨η, _, he⟩ := selected_closure_radius_eq select F hΩ hF hdyn horder htwist hz
    refine ⟨η, ?_⟩
    apply ContinuousMap.ext
    intro θ
    exact (congrFun he θ).symm
  · rintro ⟨ω, rfl⟩
    exact ⟨(select ω, (ω : ℝ)), subset_closure ⟨ω, rfl⟩, rfl⟩

theorem selected_radial_profiles_compact (select : Ω → regular (T := T) m M)
    (F : (ℂ × ℂ) → ℂ × ℂ) (hΩ : IsCompact Ω)
    (hF : ContinuousOn F (realBand m M))
    (hdyn : ∀ ω : Ω, (select ω, (ω : ℝ)) ∈ conjugacies F)
    (horder : ∀ ω η : Ω,
      (∀ θ, profileRadius (select ω) θ ≤ profileRadius (select η) θ) ∨
      (∀ θ, profileRadius (select η) θ ≤ profileRadius (select ω) θ))
    (htwist : (∀ θ, StrictMonoOn (angularMap F θ) (Set.Icc m M)) ∨
      (∀ θ, StrictAntiOn (angularMap F θ) (Set.Icc m M))) :
    IsCompact (Set.range (fun ω : Ω => radialIntervalProfile (select ω))) := by
  rw [← selected_radial_image_eq select F hΩ hF hdyn horder htwist]
  exact (selected_closure_compact select F hΩ hF hdyn).image
    (radial_interval_profile_lipschitz.continuous.comp continuous_fst)

end ABCFlow.NormalizedProfiles

