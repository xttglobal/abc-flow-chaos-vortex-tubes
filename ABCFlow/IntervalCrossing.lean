/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic

/-!
A continuous scalar path crossing an interval has a subpath contained in
that interval and joining its endpoints. This supplies the one-dimensional
selection needed for finite rectangular covering itineraries.
-/

set_option autoImplicit false

namespace ABCFlow.IntervalCrossing

open Set

theorem exists_subinterval {f : ℝ → ℝ} {a b l r : ℝ}
    (hab : a ≤ b) (hlr : l < r) (hf : ContinuousOn f (Icc a b))
    (ha : f a ≤ l) (hb : r ≤ f b) :
    ∃ u v : ℝ, a ≤ u ∧ u < v ∧ v ≤ b ∧ f u = l ∧ f v = r ∧
      ∀ t ∈ Icc u v, f t ∈ Icc l r := by
  let R : Set ℝ := Icc a b ∩ f ⁻¹' {r}
  have hRclosed : IsClosed R := hf.preimage_isClosed_of_isClosed isClosed_Icc isClosed_singleton
  have hRcompact : IsCompact R := isCompact_Icc.of_isClosed_subset hRclosed inter_subset_left
  have hRne : R.Nonempty := by
    obtain ⟨t, ht, hft⟩ := intermediate_value_Icc hab hf ⟨ha.trans hlr.le, hb⟩
    exact ⟨t, ht, hft⟩
  obtain ⟨v, hv, hvmin⟩ := hRcompact.exists_isLeast hRne
  have hvab : v ∈ Icc a b := hv.1
  have hfv : f v = r := hv.2
  have hfav : ContinuousOn f (Icc a v) := hf.mono (Icc_subset_Icc_right hvab.2)
  let L : Set ℝ := Icc a v ∩ f ⁻¹' {l}
  have hLclosed : IsClosed L := hfav.preimage_isClosed_of_isClosed isClosed_Icc isClosed_singleton
  have hLcompact : IsCompact L := isCompact_Icc.of_isClosed_subset hLclosed inter_subset_left
  have hLne : L.Nonempty := by
    obtain ⟨t, ht, hft⟩ := intermediate_value_Icc hvab.1 hfav ⟨ha, by simpa [hfv] using hlr.le⟩
    exact ⟨t, ht, hft⟩
  obtain ⟨u, hu, humax⟩ := hLcompact.exists_isGreatest hLne
  have huav : u ∈ Icc a v := hu.1
  have hfu : f u = l := hu.2
  have huv : u < v := lt_of_le_of_ne huav.2 (by intro h; rw [h, hfv] at hfu; linarith)
  refine ⟨u, v, huav.1, huv, hvab.2, hfu, hfv, ?_⟩
  intro t ht
  have htab : t ∈ Icc a b := ⟨huav.1.trans ht.1, ht.2.trans hvab.2⟩
  constructor
  · by_contra h
    have hft : f t < l := lt_of_not_ge h
    obtain ⟨w, hw, hfw⟩ := intermediate_value_Icc ht.2
      (hf.mono (Icc_subset_Icc htab.1 hvab.2)) ⟨hft.le, by simpa [hfv] using hlr.le⟩
    have hwu : w ≤ u := humax ⟨⟨htab.1.trans hw.1, hw.2⟩, hfw⟩
    have htu : t ≤ u := hw.1.trans hwu
    have htu' : t = u := le_antisymm htu ht.1
    rw [htu', hfu] at hft
    exact (lt_irrefl l) hft
  · by_contra h
    have hft : r < f t := lt_of_not_ge h
    obtain ⟨w, hw, hfw⟩ := intermediate_value_Icc htab.1
      (hf.mono (Icc_subset_Icc_right htab.2)) ⟨ha.trans hlr.le, hft.le⟩
    have hvw : v ≤ w := hvmin ⟨⟨hw.1, hw.2.trans htab.2⟩, hfw⟩
    have hvt : v ≤ t := hvw.trans hw.2
    have htv : t = v := le_antisymm ht.2 hvt
    rw [htv, hfv] at hft
    exact (lt_irrefl r) hft

theorem exists_reparametrization {f : ℝ → ℝ} {l r : ℝ}
    (hlr : l < r) (hf : ContinuousOn f (Icc 0 1))
    (h0 : f 0 ≤ l) (h1 : r ≤ f 1) :
    ∃ ρ : ℝ → ℝ, Continuous ρ ∧ MapsTo ρ (Icc 0 1) (Icc 0 1) ∧
      f (ρ 0) = l ∧ f (ρ 1) = r ∧ ∀ t ∈ Icc 0 1, f (ρ t) ∈ Icc l r := by
  obtain ⟨u, v, hu, huv, hv, hfu, hfv, hbetween⟩ :=
    exists_subinterval (by norm_num) hlr hf h0 h1
  let ρ : ℝ → ℝ := fun t => u + t * (v - u)
  have hρ : ∀ t ∈ Icc (0 : ℝ) 1, ρ t ∈ Icc u v := by
    intro t ht
    dsimp [ρ]
    constructor <;> nlinarith [ht.1, ht.2]
  refine ⟨ρ, by dsimp [ρ]; fun_prop, ?_, ?_, ?_, ?_⟩
  · intro t ht
    exact ⟨hu.trans (hρ t ht).1, (hρ t ht).2.trans hv⟩
  · simpa [ρ] using hfu
  · simpa [ρ] using hfv
  · exact fun t ht => hbetween _ (hρ t ht)

theorem reverse_mapsTo : MapsTo (fun t : ℝ => 1 - t) (Icc 0 1) (Icc 0 1) := by
  intro t ht
  constructor <;> linarith [ht.1, ht.2]

end ABCFlow.IntervalCrossing
