/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoordinateShooting

/-! Linear-functional shooting for actual cover-flow events. This supports
oblique sections and correlated scalar observables without a new integrator. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Set

theorem coverFlow_functional_hasDerivAt (x : Space) (ℓ : Space →L[ℝ] ℝ) (t : ℝ) :
    HasDerivAt (fun s => ℓ (coverFlow s x)) (ℓ (field (coverFlow t x))) t :=
  ℓ.hasFDerivAt.comp_hasDerivAt t (coverFlow_hasDerivAt x t)

theorem coverFlow_functional_increase (x : Space) (ℓ : Space →L[ℝ] ℝ) {a b m s t : ℝ}
    (hfield : ∀ r ∈ Icc a b, m ≤ ℓ (field (coverFlow r x)))
    (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) (hst : s ≤ t) :
    m*(t-s) ≤ ℓ (coverFlow t x)-ℓ (coverFlow s x) := by
  apply (convex_Icc a b).mul_sub_le_image_sub_of_le_deriv
    (f := fun r => ℓ (coverFlow r x))
    (HasDerivAt.continuousOn (fun r _ => coverFlow_functional_hasDerivAt x ℓ r))
    (fun r _ => (coverFlow_functional_hasDerivAt x ℓ r).differentiableAt.differentiableWithinAt)
    (fun r hr => ?_) s hs t ht hst
  rw [(coverFlow_functional_hasDerivAt x ℓ r).deriv]
  exact hfield r (interior_subset hr)

theorem coverFlow_functional_crossing (x : Space) (ℓ : Space →L[ℝ] ℝ) {a b z m : ℝ}
    (hab : a ≤ b) (hm : 0 < m)
    (hlo : ℓ (coverFlow a x) ≤ z) (hhi : z ≤ ℓ (coverFlow b x))
    (hfield : ∀ r ∈ Icc a b, m ≤ ℓ (field (coverFlow r x))) :
    ∃! t, t ∈ Icc a b ∧ ℓ (coverFlow t x) = z := by
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hab
    (HasDerivAt.continuousOn (fun r _ => coverFlow_functional_hasDerivAt x ℓ r))
    (show z ∈ Icc (ℓ (coverFlow a x)) (ℓ (coverFlow b x)) from ⟨hlo,hhi⟩)
  change ℓ (coverFlow t x) = z at he
  refine ⟨t, ⟨ht,he⟩, ?_⟩
  rintro s ⟨hs,hse⟩
  rcases le_total s t with h | h
  · have hi := coverFlow_functional_increase x ℓ hfield hs ht h
    rw [he,hse,sub_self] at hi
    nlinarith
  · have hi := coverFlow_functional_increase x ℓ hfield ht hs h
    rw [he,hse,sub_self] at hi
    nlinarith

theorem exists_continuous_functional_hit {S : Type*} [TopologicalSpace S]
    (start : S → Space) (hstart : Continuous start) (ℓ : Space →L[ℝ] ℝ) {a b z m : ℝ}
    (hab : a ≤ b) (hm : 0 < m)
    (hlo : ∀ s, ℓ (coverFlow a (start s)) ≤ z)
    (hhi : ∀ s, z ≤ ℓ (coverFlow b (start s)))
    (hfield : ∀ s, ∀ t ∈ Icc a b, m ≤ ℓ (field (coverFlow t (start s)))) :
    ∃ τ : S → ℝ, Continuous τ ∧ ∀ s, τ s ∈ Icc a b ∧ ℓ (coverFlow (τ s) (start s)) = z := by
  have hex (s : S) := coverFlow_functional_crossing (start s) ℓ hab hm (hlo s) (hhi s) (hfield s)
  let τ : S → Icc a b := fun s => ⟨(hex s).choose, (hex s).choose_spec.1.1⟩
  have hτ : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : S × Icc a b => ℓ (coverFlow p.2 (start p.1)))
      (ℓ.continuous.comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk (hstart.comp continuous_fst))))
      z τ (fun s => (hex s).choose_spec.1.2)
    intro s t ht
    exact Subtype.ext ((hex s).choose_spec.2 t ⟨t.property,ht⟩)
  exact ⟨fun s => τ s, continuous_subtype_val.comp hτ,
    fun s => ⟨(τ s).property,(hex s).choose_spec.1.2⟩⟩

theorem coverFlow_functional_event_delta_mem (x : Space) (ℓ : Space →L[ℝ] ℝ) {a b z t₀ t : ℝ}
    (ht₀ : t₀ ∈ Icc a b) (ht : t ∈ Icc a b) (hhit : ℓ (coverFlow t x) = z)
    {X F : RationalInterval} (hX : ℓ (coverFlow t₀ x)-z ∈ X)
    (hF : ∀ r ∈ Icc a b, ℓ (field (coverFlow r x)) ∈ F) (hpos : 0 < F.lo) :
    t-t₀ ∈ X.neg.dividePositive F := by
  obtain ⟨r,hr,he⟩ := scalar_meanValue_eq (convex_Icc a b)
    (fun r _ => coverFlow_functional_hasDerivAt x ℓ r) ht₀ ht
  have hp : (0 : ℝ) < ℓ (field (coverFlow r x)) :=
    (Rat.cast_pos.mpr hpos).trans_le (hF r hr).1
  have hd : t-t₀ = -(ℓ (coverFlow t₀ x)-z) / ℓ (field (coverFlow r x)) := by
    apply (eq_div_iff hp.ne').mpr
    rw [hhit] at he
    nlinarith only [he]
  rw [hd]
  exact RationalInterval.dividePositive_mem hpos (RationalInterval.neg_mem hX) (hF r hr)

theorem coverFlow_functional_event_observable_mem (x : Space) (ℓ ψ : Space →L[ℝ] ℝ)
    {a b z t₀ t c : ℝ}
    (ht₀ : t₀ ∈ Icc a b) (ht : t ∈ Icc a b) (hhit : ℓ (coverFlow t x) = z)
    {X Z F G : RationalInterval} (hX : ℓ (coverFlow t₀ x)-z ∈ X)
    (hZ : ψ (coverFlow t₀ x)-c ∈ Z)
    (hF : ∀ r ∈ Icc a b, ℓ (field (coverFlow r x)) ∈ F)
    (hG : ∀ r ∈ Icc a b, ψ (field (coverFlow r x)) ∈ G) (hpos : 0 < F.lo) :
    ψ (coverFlow t x)-c ∈ Z.add (G.mul (X.neg.dividePositive F)) := by
  exact RationalInterval.scalar_meanValue_mem (convex_Icc a b)
    (fun r _ => ((coverFlow_functional_hasDerivAt x ψ r).sub_const c).hasDerivWithinAt)
    ht₀ ht hZ hG (coverFlow_functional_event_delta_mem x ℓ ht₀ ht hhit hX hF hpos)

end ABCFlow
