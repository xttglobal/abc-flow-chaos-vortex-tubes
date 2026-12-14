/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.IntervalAreaTopology
import ABCFlow.ContinuousProfileOrder

/-! The scalar area label is strictly increasing on distinct ordered
nonnegative continuous profiles. A compact ordered set embeds into the
real area axis; actual analytic-family compactness is not assumed proved. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RotationAverage

theorem interval_area_strict {T : ℝ} (hT : 0 < T) {f g : IntervalProfile T}
    (hf : ∀ x, 0≤f x) (hfg : ∀ x, f x≤g x) (hne : f≠g) :
    intervalArea hT.le f < intervalArea hT.le g := by
  have hw : ∃ x, f x<g x := by
    by_contra hn
    push Not at hn
    apply hne
    ext x
    exact le_antisymm (hfg x) (hn x)
  obtain ⟨x,hx⟩ := hw
  have hs (y : Set.Icc (0 : ℝ) T) : (f y)^2≤(g y)^2 := by
    have hp := mul_nonneg (sub_nonneg.mpr (hfg y))
      (add_nonneg ((hf y).trans (hfg y)) (hf y))
    nlinarith
  have hstrict : (f x)^2<(g x)^2 := by
    have hp := mul_pos (sub_pos.mpr hx) (show 0<g x+f x by linarith [hf x])
    nlinarith
  have hfc : Continuous (fun θ => (Set.IccExtend hT.le f θ)^2) :=
    f.continuous.Icc_extend'.pow 2
  have hgc : Continuous (fun θ => (Set.IccExtend hT.le g θ)^2) :=
    g.continuous.Icc_extend'.pow 2
  have hh := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    hT hfc.continuousOn hgc.continuousOn
    (fun θ _ => hs (Set.projIcc 0 T hT.le θ))
    (show ∃ θ∈Set.Icc (0 : ℝ) T,
        (Set.IccExtend hT.le f θ)^2<(Set.IccExtend hT.le g θ)^2 from by
      refine ⟨(x : ℝ),x.property,?_⟩
      rw [Set.IccExtend_of_mem hT.le f x.property,Set.IccExtend_of_mem hT.le g x.property]
      exact hstrict)
  exact mul_lt_mul_of_pos_left hh (by norm_num : (0 : ℝ)<1/2)

theorem interval_area_injOn {T : ℝ} (hT : 0 < T) {A : Set (IntervalProfile T)}
    (hp : ∀ f∈A, ∀ x, 0≤f x)
    (ho : ∀ f∈A, ∀ g∈A, (∀ x, f x≤g x) ∨ (∀ x, g x≤f x)) :
    Set.InjOn (intervalArea hT.le) A := by
  intro f hf g hg he
  by_contra hn
  rcases ho f hf g hg with hl | hr
  · exact (interval_area_strict hT (hp f hf) hl hn).ne he
  · exact (interval_area_strict hT (hp g hg) hr (fun hh => hn hh.symm)).ne he.symm

theorem interval_area_closure_injOn {T : ℝ} (hT : 0 < T) {A : Set (IntervalProfile T)}
    (hp : ∀ f∈A, ∀ x, 0≤f x)
    (ho : ∀ f∈A, ∀ g∈A, (∀ x, f x≤g x) ∨ (∀ x, g x≤f x)) :
    Set.InjOn (intervalArea hT.le) (closure A) :=
  interval_area_injOn hT (ProfileOrder.closure_nonnegative A hp)
    (ProfileOrder.closure_totally_ordered A ho)

theorem interval_area_compact_image {T : ℝ} (hT : 0 ≤ T) {A : Set (IntervalProfile T)}
    (hA : IsCompact A) : IsCompact (intervalArea hT '' A) :=
  hA.image (interval_area_continuous hT)

theorem interval_area_closedEmbedding {T : ℝ} (hT : 0 < T) {A : Set (IntervalProfile T)}
    (hA : IsCompact A) (hp : ∀ f∈A, ∀ x, 0≤f x)
    (ho : ∀ f∈A, ∀ g∈A, (∀ x, f x≤g x) ∨ (∀ x, g x≤f x)) :
    Topology.IsClosedEmbedding (fun f : A => intervalArea hT.le f.val) := by
  letI : CompactSpace A := isCompact_iff_compactSpace.mp hA
  apply ((interval_area_continuous hT.le).comp continuous_subtype_val).isClosedEmbedding
  intro f g he
  exact Subtype.ext (interval_area_injOn hT hp ho f.property g.property he)

end ABCFlow.RotationAverage

