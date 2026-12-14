/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LocalSection
import ABCFlow.EventDerivative

/-!
An actual section-plane crossing in an arbitrary physical-time window.
Endpoint and speed inequalities imply existence and uniqueness; continuity
and a differentiable ambient extension are proved for the chosen crossing.
Meeting a rectangle and excluding earlier returns are separate obligations.
-/

set_option autoImplicit false

namespace ABCFlow

open Set Filter
open scoped Topology

theorem coverFlow_crossing_window (x : Space) {a b z m : ℝ}
    (hab : a ≤ b) (hm : 0 < m)
    (hlo : coverFlow a x 2 ≤ z) (hhi : z ≤ coverFlow b x 2)
    (hfield : ∀ r ∈ Icc a b, m ≤ field (coverFlow r x) 2) :
    ∃! t, t ∈ Icc a b ∧ coverFlow t x 2 = z := by
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hab
    (HasDerivAt.continuousOn (fun r _ => coverFlow_coordinate_hasDerivAt x r 2))
    (show z ∈ Icc (coverFlow a x 2) (coverFlow b x 2) from ⟨hlo, hhi⟩)
  change coverFlow t x 2 = z at he
  refine ⟨t, ⟨ht, he⟩, ?_⟩
  rintro s ⟨hs, hse⟩
  rcases le_total s t with h | h
  · have hi := coverFlow_vertical_increase x hfield hs ht h
    rw [he, hse, sub_self] at hi
    nlinarith
  · have hi := coverFlow_vertical_increase x hfield ht hs h
    rw [he, hse, sub_self] at hi
    nlinarith

structure CrossingWindow where
  domain : Set Space
  level : ℝ
  left : ℝ
  right : ℝ
  speed : ℝ
  ordered : left ≤ right
  speed_pos : 0 < speed
  left_below : ∀ x ∈ domain, coverFlow left x 2 ≤ level
  right_above : ∀ x ∈ domain, level ≤ coverFlow right x 2
  speed_le : ∀ x ∈ domain, ∀ t ∈ Icc left right, speed ≤ field (coverFlow t x) 2

namespace CrossingWindow

theorem exists_unique (W : CrossingWindow) (x : W.domain) :
    ∃! t, t ∈ Icc W.left W.right ∧ coverFlow t x 2 = W.level :=
  coverFlow_crossing_window x W.ordered W.speed_pos
    (W.left_below x x.property) (W.right_above x x.property) (W.speed_le x x.property)

noncomputable def hitTime (W : CrossingWindow) (x : W.domain) : ℝ :=
  (W.exists_unique x).choose

theorem hitTime_mem (W : CrossingWindow) (x : W.domain) :
    W.hitTime x ∈ Icc W.left W.right := (W.exists_unique x).choose_spec.1.1

theorem hitTime_eq_level (W : CrossingWindow) (x : W.domain) :
    coverFlow (W.hitTime x) x 2 = W.level := (W.exists_unique x).choose_spec.1.2

theorem hitTime_unique (W : CrossingWindow) (x : W.domain) {t : ℝ}
    (ht : t ∈ Icc W.left W.right) (hz : coverFlow t x 2 = W.level) :
    t = W.hitTime x := (W.exists_unique x).choose_spec.2 t ⟨ht, hz⟩

theorem height_strictMonoOn (W : CrossingWindow) (x : W.domain) :
    StrictMonoOn (fun t => coverFlow t x 2) (Icc W.left W.right) := by
  intro s hs t ht hst
  have h := coverFlow_vertical_increase x (W.speed_le x x.property) hs ht hst.le
  nlinarith [W.speed_pos]

theorem height_lt_before (W : CrossingWindow) (x : W.domain) {t : ℝ}
    (ht : t ∈ Icc W.left W.right) (hbefore : t < W.hitTime x) :
    coverFlow t x 2 < W.level := by
  simpa only [W.hitTime_eq_level x] using W.height_strictMonoOn x ht (W.hitTime_mem x) hbefore

theorem height_gt_after (W : CrossingWindow) (x : W.domain) {t : ℝ}
    (ht : t ∈ Icc W.left W.right) (hafter : W.hitTime x < t) :
    W.level < coverFlow t x 2 := by
  simpa only [W.hitTime_eq_level x] using W.height_strictMonoOn x (W.hitTime_mem x) ht hafter

theorem hitTime_mem_interior (W : CrossingWindow) (x : W.domain)
    (hl : coverFlow W.left x 2 < W.level) (hr : W.level < coverFlow W.right x 2) :
    W.hitTime x ∈ Ioo W.left W.right := by
  have ht := W.hitTime_mem x
  have he := W.hitTime_eq_level x
  constructor
  · apply lt_of_le_of_ne ht.1
    intro h
    rw [← h] at he
    exact hl.ne he
  · apply lt_of_le_of_ne ht.2
    intro h
    rw [h] at he
    exact hr.ne' he

theorem hitTime_continuous (W : CrossingWindow) : Continuous W.hitTime := by
  let τ : W.domain → Icc W.left W.right := fun x => ⟨W.hitTime x, W.hitTime_mem x⟩
  have hτ : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : W.domain × Icc W.left W.right => coverFlow p.2 p.1 2)
      ((continuous_apply 2).comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk
          (continuous_subtype_val.comp continuous_fst))))
      W.level τ (fun x => W.hitTime_eq_level x)
    intro x t ht
    exact Subtype.ext (W.hitTime_unique x t.property ht)
  exact continuous_subtype_val.comp hτ

noncomputable def hitPoint (W : CrossingWindow) (x : W.domain) : Space :=
  coverFlow (W.hitTime x) x

theorem hitPoint_continuous (W : CrossingWindow) : Continuous W.hitPoint :=
  coverFlow.cont'.comp (W.hitTime_continuous.prodMk continuous_subtype_val)

theorem hitPoint_level (W : CrossingWindow) (x : W.domain) : W.hitPoint x 2 = W.level :=
  W.hitTime_eq_level x

theorem hitPoint_speed (W : CrossingWindow) (x : W.domain) :
    W.speed ≤ field (W.hitPoint x) 2 := W.speed_le x x.property _ (W.hitTime_mem x)

/-- A quantitative correction from any nominal time in the window. -/
theorem hitTime_distance_le (W : CrossingWindow) (x : W.domain) {s : ℝ}
    (hs : s ∈ Icc W.left W.right) :
    |W.hitTime x - s| ≤ |coverFlow s x 2 - W.level| / W.speed := by
  rw [le_div_iff₀ W.speed_pos]
  rcases le_total s (W.hitTime x) with h | h
  · have hi := coverFlow_vertical_increase x (W.speed_le x x.property)
      hs (W.hitTime_mem x) h
    rw [W.hitTime_eq_level] at hi
    rw [abs_of_nonneg (sub_nonneg.mpr h)]
    nlinarith [neg_le_abs (coverFlow s x 2 - W.level)]
  · have hi := coverFlow_vertical_increase x (W.speed_le x x.property)
      (W.hitTime_mem x) hs h
    rw [W.hitTime_eq_level] at hi
    rw [abs_of_nonpos (sub_nonpos.mpr h)]
    nlinarith [le_abs_self (coverFlow s x 2 - W.level)]

theorem hitPoint_distance_le (W : CrossingWindow) (x : W.domain) {s : ℝ}
    (hs : s ∈ Icc W.left W.right) :
    dist (W.hitPoint x) (coverFlow s x) ≤
      2 * (|coverFlow s x 2 - W.level| / W.speed) :=
  (coverFlow_time_dist_le x (W.hitTime x) s).trans
    (mul_le_mul_of_nonneg_left (W.hitTime_distance_le x hs) (by norm_num))

theorem hitTime_has_differentiable_extension (W : CrossingWindow) (x : W.domain) :
    ∃ τ : Space → ℝ,
      τ x = W.hitTime x ∧
      HasStrictFDerivAt τ (eventTimeDerivative (W.hitTime x) x) x ∧
      (∀ᶠ y : W.domain in 𝓝 x, τ y = W.hitTime y) ∧
      HasStrictFDerivAt (fun y => coverFlow (τ y) y)
        (eventPointDerivative (W.hitTime x) x) x := by
  have hs : field (coverFlow (W.hitTime x) x) 2 ≠ 0 :=
    ne_of_gt (W.speed_pos.trans_le (W.hitPoint_speed x))
  obtain ⟨τ, h0, hd, _, he⟩ := exists_differentiable_event x (W.hitTime x) hs
  refine ⟨τ, h0, hd, ?_, eventPoint_hasStrictFDerivAt hd h0⟩
  have hc : Continuous (fun y : W.domain => ((y : Space), W.hitTime y)) :=
    continuous_subtype_val.prodMk W.hitTime_continuous
  filter_upwards [hc.continuousAt.eventually he] with y hy
  exact hy.mp ((W.hitTime_eq_level y).trans (W.hitTime_eq_level x).symm)

end CrossingWindow
end ABCFlow
