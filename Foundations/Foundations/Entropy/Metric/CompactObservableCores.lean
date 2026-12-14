/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalSameLaw
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-! Compact fiber cores with one positive separation scale, chosen before any
orbit length. Empty fibers and empty cores are allowed. -/
noncomputable section
open MeasureTheory Set
open scoped BigOperators
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MetricSpace X] [CompactSpace X]
variable [MeasurableSpace X] [BorelSpace X]
variable [Fintype J] [Nonempty J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- A finite measurable observable admits compact cores whose total omitted
mass is smaller than any prescribed positive tolerance. -/
theorem exists_compact_observable_cores (μ : Measure X) [IsFiniteMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (δ : ℝ) (hδ : 0 < δ) :
    ∃ K : J → Set X, (∀ j, K j ⊆ ξ ⁻¹' {j}) ∧ (∀ j, IsCompact (K j)) ∧
      μ (⋃ j, K j)ᶜ < ENNReal.ofReal δ := by
  classical
  let ε : ℝ := δ / (Fintype.card J + 1)
  have hε : 0 < ε := div_pos hδ (by positivity)
  have hc : ∀ j : J, ∃ K : Set X, K ⊆ ξ ⁻¹' {j} ∧ IsCompact K ∧
      μ ((ξ ⁻¹' {j}) \ K) < ENNReal.ofReal ε := by
    intro j
    exact (hξ (measurableSet_singleton j)).exists_isCompact_sdiff_lt
      (measure_ne_top _ _) (ne_of_gt (ENNReal.ofReal_pos.mpr hε))
  choose K hK hcompact hmass using hc
  refine ⟨K,hK,hcompact,?_⟩
  have hsub : (⋃ j, K j)ᶜ ⊆ ⋃ j, (ξ ⁻¹' {j}) \ K j := by
    intro x hx
    exact mem_iUnion.mpr ⟨ξ x, rfl,fun hk => hx (mem_iUnion.mpr ⟨ξ x,hk⟩)⟩
  calc
    μ (⋃ j, K j)ᶜ ≤ μ (⋃ j, (ξ ⁻¹' {j}) \ K j) := measure_mono hsub
    _ ≤ ∑ j, μ ((ξ ⁻¹' {j}) \ K j) := measure_iUnion_fintype_le μ _
    _ ≤ ∑ _j : J, ENNReal.ofReal ε := Finset.sum_le_sum (fun j _ => (hmass j).le)
    _ = ENNReal.ofReal ((Fintype.card J : ℝ) * ε) := by
      rw [← ENNReal.ofReal_sum_of_nonneg (fun _ _ => hε.le)]
      simp
    _ < ENNReal.ofReal δ := by
      apply (ENNReal.ofReal_lt_ofReal_iff hδ).mpr
      dsimp [ε]
      rw [← mul_div_assoc]
      apply (div_lt_iff₀ (by positivity : (0 : ℝ) < Fintype.card J + 1)).mpr
      nlinarith

omit [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    [MeasurableSpace J] [DiscreteMeasurableSpace J] in
/-- Different compact fiber cores admit a common strictly positive separation
scale. No nonemptiness of an individual core is assumed. -/
theorem exists_compact_observable_core_separation (ξ : X → J) (K : J → Set X)
    (hK : ∀ j, K j ⊆ ξ ⁻¹' {j}) (hcompact : ∀ j, IsCompact (K j)) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ i j, i ≠ j → ∀ x ∈ K i, ∀ y ∈ K j,
      2 * ρ < dist x y := by
  classical
  have hpair : ∀ p : J × J, ∃ r : ℝ, 0 < r ∧
      (p.1 ≠ p.2 → ∀ x ∈ K p.1, ∀ y ∈ K p.2, r < dist x y) := by
    intro p
    by_cases hp : p.1 = p.2
    · exact ⟨1,by norm_num,fun hn => (hn hp).elim⟩
    have hd : Disjoint (K p.1) (K p.2) := by
      apply disjoint_left.mpr
      intro x hx hy
      exact hp ((hK p.1 hx).symm.trans (hK p.2 hy))
    obtain ⟨r,hr,hsep⟩ := _root_.Metric.exists_pos_forall_lt_edist
      (hcompact p.1) (hcompact p.2).isClosed hd
    refine ⟨r,by exact_mod_cast hr,fun _ x hx y hy => ?_⟩
    have hh := (ENNReal.toReal_lt_toReal (by simp) (edist_ne_top x y)).mpr (hsep x hx y hy)
    simpa only [ENNReal.coe_toReal, edist_dist, ENNReal.toReal_ofReal dist_nonneg] using hh
  choose r hr hsep using hpair
  let m : ℝ := Finset.univ.inf' Finset.univ_nonempty r
  have hm : 0 < m := (Finset.lt_inf'_iff _).mpr (fun p _ => hr p)
  refine ⟨m/2,by positivity,?_⟩
  intro i j hij x hx y hy
  have hmr : m ≤ r (i,j) := Finset.inf'_le r (Finset.mem_univ _)
  have hh := hsep (i,j) hij x hx y hy
  linarith

/-- The compact cores, exceptional mass and spatial scale are selected together. -/
theorem exists_separated_compact_observable_cores (μ : Measure X) [IsFiniteMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (δ : ℝ) (hδ : 0 < δ) :
    ∃ (K : J → Set X) (ρ : ℝ), (∀ j, K j ⊆ ξ ⁻¹' {j}) ∧
      (∀ j, IsCompact (K j)) ∧ μ (⋃ j, K j)ᶜ < ENNReal.ofReal δ ∧
      0 < ρ ∧ ∀ i j, i ≠ j → ∀ x ∈ K i, ∀ y ∈ K j, 2 * ρ < dist x y := by
  obtain ⟨K,hK,hcompact,hmass⟩ := exists_compact_observable_cores μ ξ hξ δ hδ
  obtain ⟨ρ,hρ,hsep⟩ := exists_compact_observable_core_separation ξ K hK hcompact
  exact ⟨K,ρ,hK,hcompact,hmass,hρ,hsep⟩

end Foundations.Entropy.Metric
