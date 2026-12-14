/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LocalSection
import ABCFlow.IntervalMeanValue
import ABCFlow.EventInterval

/-! Compact coordinate shooting for the actual cover flow. The selected hit
is constructed from endpoint and speed inequalities. Signed event localization
uses scalar mean-value points, never a vector mean-value equality. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Set

theorem coverFlow_coordinate_increase (x : Space) (i : Fin 3) {a b m s t : ℝ}
    (hfield : ∀ r ∈ Icc a b, m ≤ field (coverFlow r x) i)
    (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) (hst : s ≤ t) :
    m * (t-s) ≤ coverFlow t x i - coverFlow s x i := by
  apply (convex_Icc a b).mul_sub_le_image_sub_of_le_deriv
    (f := fun r => coverFlow r x i)
    (HasDerivAt.continuousOn (fun r _ => coverFlow_coordinate_hasDerivAt x r i))
    (fun r _ => (coverFlow_coordinate_hasDerivAt x r i).differentiableAt.differentiableWithinAt)
    (fun r hr => ?_) s hs t ht hst
  rw [(coverFlow_coordinate_hasDerivAt x r i).deriv]
  exact hfield r (interior_subset hr)

theorem coverFlow_coordinate_crossing (x : Space) (i : Fin 3) {a b z m : ℝ}
    (hab : a ≤ b) (hm : 0 < m)
    (hlo : coverFlow a x i ≤ z) (hhi : z ≤ coverFlow b x i)
    (hfield : ∀ r ∈ Icc a b, m ≤ field (coverFlow r x) i) :
    ∃! t, t ∈ Icc a b ∧ coverFlow t x i = z := by
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hab
    (HasDerivAt.continuousOn (fun r _ => coverFlow_coordinate_hasDerivAt x r i))
    (show z ∈ Icc (coverFlow a x i) (coverFlow b x i) from ⟨hlo, hhi⟩)
  change coverFlow t x i = z at he
  refine ⟨t, ⟨ht, he⟩, ?_⟩
  rintro s ⟨hs, hse⟩
  rcases le_total s t with h | h
  · have hi := coverFlow_coordinate_increase x i hfield hs ht h
    rw [he, hse, sub_self] at hi
    nlinarith
  · have hi := coverFlow_coordinate_increase x i hfield ht hs h
    rw [he, hse, sub_self] at hi
    nlinarith

theorem exists_continuous_coordinate_hit {S : Type*} [TopologicalSpace S]
    (start : S → Space) (hstart : Continuous start) (i : Fin 3) {a b z m : ℝ}
    (hab : a ≤ b) (hm : 0 < m)
    (hlo : ∀ s, coverFlow a (start s) i ≤ z)
    (hhi : ∀ s, z ≤ coverFlow b (start s) i)
    (hfield : ∀ s, ∀ t ∈ Icc a b, m ≤ field (coverFlow t (start s)) i) :
    ∃ τ : S → ℝ, Continuous τ ∧ ∀ s, τ s ∈ Icc a b ∧ coverFlow (τ s) (start s) i = z := by
  have hex (s : S) := coverFlow_coordinate_crossing (start s) i hab hm (hlo s) (hhi s) (hfield s)
  let τ : S → Icc a b := fun s => ⟨(hex s).choose, (hex s).choose_spec.1.1⟩
  have hτ : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : S × Icc a b => coverFlow p.2 (start p.1) i)
      ((continuous_apply i).comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk (hstart.comp continuous_fst))))
      z τ (fun s => (hex s).choose_spec.1.2)
    intro s t ht
    exact Subtype.ext ((hex s).choose_spec.2 t ⟨t.property, ht⟩)
  exact ⟨fun s => τ s, continuous_subtype_val.comp hτ,
    fun s => ⟨(τ s).property, (hex s).choose_spec.1.2⟩⟩

theorem scalar_meanValue_eq {s : Set ℝ} (hs : Convex ℝ s)
    {f f' : ℝ → ℝ} (hf : ∀ t ∈ s, HasDerivAt f (f' t) t)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ s) :
    ∃ t ∈ s, f' t * (b-a) = f b - f a := by
  let g := (AffineMap.lineMap a b : ℝ → ℝ)
  have hg : MapsTo g (Icc 0 1) s := hs.mapsTo_lineMap ha hb
  have hd : ∀ t ∈ Icc (0 : ℝ) 1,
      HasDerivWithinAt (f ∘ g) (f' (g t) * (b-a)) (Icc 0 1) t := by
    intro t ht
    exact (hf (g t) (hg ht)).hasDerivWithinAt.comp t
      AffineMap.hasDerivWithinAt_lineMap hg
  obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_slope (f ∘ g)
    (fun t => f' (g t) * (b-a)) (by norm_num : (0 : ℝ) < 1)
    (fun t ht => (hd t ht).continuousWithinAt)
    (fun t ht => (hd t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2))
  exact ⟨g t, hg (Ioo_subset_Icc_self ht), by simpa [g] using he⟩

theorem coverFlow_event_delta_mem (x : Space) (i : Fin 3) {a b t₀ t : ℝ}
    (ht₀ : t₀ ∈ Icc a b) (ht : t ∈ Icc a b) (hhit : coverFlow t x i = 0)
    {X F : RationalInterval} (hX : coverFlow t₀ x i ∈ X)
    (hF : ∀ r ∈ Icc a b, field (coverFlow r x) i ∈ F) (hpos : 0 < F.lo) :
    t-t₀ ∈ X.neg.dividePositive F := by
  obtain ⟨r, hr, he⟩ := scalar_meanValue_eq (convex_Icc a b)
    (fun r _ => coverFlow_coordinate_hasDerivAt x r i) ht₀ ht
  have hp : (0 : ℝ) < field (coverFlow r x) i :=
    (Rat.cast_pos.mpr hpos).trans_le (hF r hr).1
  have hd : t-t₀ = -(coverFlow t₀ x i) / field (coverFlow r x) i := by
    apply (eq_div_iff hp.ne').mpr
    rw [hhit] at he
    nlinarith [he]
  rw [hd]
  exact RationalInterval.dividePositive_mem hpos (RationalInterval.neg_mem hX) (hF r hr)

theorem coverFlow_event_coordinate_mem (x : Space) (i j : Fin 3) {a b t₀ t : ℝ}
    (ht₀ : t₀ ∈ Icc a b) (ht : t ∈ Icc a b) (hhit : coverFlow t x i = 0)
    {X Z Fx Fz : RationalInterval} (hX : coverFlow t₀ x i ∈ X) (hZ : coverFlow t₀ x j ∈ Z)
    (hFx : ∀ r ∈ Icc a b, field (coverFlow r x) i ∈ Fx)
    (hFz : ∀ r ∈ Icc a b, field (coverFlow r x) j ∈ Fz) (hpos : 0 < Fx.lo) :
    coverFlow t x j ∈ Z.add (Fz.mul (X.neg.dividePositive Fx)) := by
  exact RationalInterval.scalar_meanValue_mem (convex_Icc a b)
    (fun r _ => (coverFlow_coordinate_hasDerivAt x r j).hasDerivWithinAt)
    ht₀ ht hZ hFz (coverFlow_event_delta_mem x i ht₀ ht hhit hX hFx hpos)

theorem coverFlow_time_pad_mem (x : Space) (i : Fin 3) {s t : ℝ} {δ : ℚ}
    (ht : |t-s| ≤ (δ : ℝ)) {X : RationalInterval} (hX : coverFlow s x i ∈ X) :
    coverFlow t x i ∈ X.pad (2*δ) := by
  apply RationalInterval.pad_mem hX
  have h := (dist_le_pi_dist (coverFlow t x) (coverFlow s x) i).trans
    (coverFlow_time_dist_le x t s)
  rw [Real.dist_eq] at h
  exact h.trans (by exact_mod_cast (mul_le_mul_of_nonneg_left ht (by norm_num : (0 : ℝ) ≤ 2)))

end ABCFlow
