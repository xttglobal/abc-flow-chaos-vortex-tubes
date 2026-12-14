/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Order.Field

/-! Compact range of a continuous separately periodic real-pair map,
and continuous-time scalar drift from a compact correction. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow

theorem doubly_periodic_compact_range {E : Type*} [TopologicalSpace E]
    (f : (ℝ × ℝ) → E) {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hx : ∀ y, Function.Periodic (fun x => f (x,y)) a)
    (hy : ∀ x, Function.Periodic (fun y => f (x,y)) b)
    (hc : Continuous f) : IsCompact (range f) := by
  have he : f '' (Icc 0 a ×ˢ Icc 0 b)=range f := by
    apply Subset.antisymm (image_subset_range _ _)
    rintro _ ⟨⟨x,y⟩,rfl⟩
    obtain ⟨u,hu,heu⟩ := (hx y).exists_mem_Ioc ha x 0
    obtain ⟨v,hv,hev⟩ := (hy u).exists_mem_Ioc hb y 0
    refine ⟨(u,v),⟨?_,?_⟩,hev.symm.trans heu.symm⟩
    · simpa only [zero_add] using Ioc_subset_Icc_self hu
    · simpa only [zero_add] using Ioc_subset_Icc_self hv
  rw [← he]
  exact (isCompact_Icc.prod isCompact_Icc).image hc

theorem compact_correction_average {X : ℝ → ℝ} {v : ℝ} {K : Set ℝ}
    (hK : IsCompact K) (hX : ∀ t : ℝ, X t-t*v ∈ K) :
    Tendsto (fun t : ℝ => X t/t) atTop (𝓝 v) := by
  obtain ⟨lo,hlo⟩ := hK.bddBelow
  obtain ⟨hi,hhi⟩ := hK.bddAbove
  have hz : Tendsto (fun t : ℝ => (X t-t*v)/t) atTop (𝓝 0) :=
    tendsto_bdd_div_atTop_nhds_zero
      (Eventually.of_forall (fun t => hlo (hX t)))
      (Eventually.of_forall (fun t => hhi (hX t))) tendsto_id
  have hlim := hz.add_const v
  simp only [zero_add] at hlim
  apply hlim.congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
  field_simp [ht.ne']
  <;> ring

end ABCFlow

