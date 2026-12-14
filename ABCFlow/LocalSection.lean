/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoverFlow
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Topology.Maps.Proper.Basic

/-!
# A unique local projection onto a section plane

The inputs are inequalities on a full spatial neighbourhood, not just
on sampled trajectories. The global speed bound keeps both forward and
backward trajectories in that neighbourhood. Positive vertical speed then
gives a unique crossing, and compactness of the time interval proves that
the crossing time and projected point depend continuously on the input.

These lemmas do not identify a crossing as a first return: that requires
the separate corridor exclusion.
-/

namespace ABCFlow

open Set

theorem coverFlow_coordinate_hasDerivAt (x : Space) (t : ℝ) (i : Fin 3) :
    HasDerivAt (fun s => coverFlow s x i) (field (coverFlow t x) i) t :=
  (hasFDerivAt_apply i (coverFlow t x)).comp_hasDerivAt (f := fun s => coverFlow s x)
    t (coverFlow_hasDerivAt x t)

/-- Integrating a vertical-speed lower bound, for either sign of time. -/
theorem coverFlow_vertical_increase (x : Space) {a b m s t : ℝ}
    (hfield : ∀ r ∈ Icc a b, m ≤ field (coverFlow r x) 2)
    (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) (hst : s ≤ t) :
    m * (t - s) ≤ coverFlow t x 2 - coverFlow s x 2 := by
  apply (convex_Icc a b).mul_sub_le_image_sub_of_le_deriv
    (f := fun r => coverFlow r x 2)
    (HasDerivAt.continuousOn (fun r _ => coverFlow_coordinate_hasDerivAt x r 2))
    (fun r _ => (coverFlow_coordinate_hasDerivAt x r 2).differentiableAt.differentiableWithinAt)
    (fun r hr => ?_) s hs t ht hst
  rw [(coverFlow_coordinate_hasDerivAt x r 2).deriv]
  exact hfield r (interior_subset hr)

theorem coverFlow_local_crossing (x : Space) {z δ m : ℝ}
    (hδ : 0 ≤ δ) (hm : 0 < m) (hz : |x 2 - z| ≤ m * δ)
    (hfield : ∀ r ∈ Icc (-δ) δ, m ≤ field (coverFlow r x) 2) :
    ∃! t, t ∈ Icc (-δ) δ ∧ coverFlow t x 2 = z := by
  have h0 : (0 : ℝ) ∈ Icc (-δ) δ := ⟨by linarith, hδ⟩
  have hends : -δ ≤ δ := by linarith
  have hlo := coverFlow_vertical_increase x hfield (left_mem_Icc.mpr hends) h0
    (show -δ ≤ 0 by linarith)
  have hhi := coverFlow_vertical_increase x hfield h0 (right_mem_Icc.mpr hends) hδ
  have hheight := abs_le.mp hz
  simp only [Flow.map_zero, id_eq] at hlo hhi
  have hbracket : z ∈ Icc (coverFlow (-δ) x 2) (coverFlow δ x 2) := by
    constructor <;> linarith
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hends
    (HasDerivAt.continuousOn (fun r _ => coverFlow_coordinate_hasDerivAt x r 2)) hbracket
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

/-- A continuous equation with a unique solution in a fixed compact space
has a continuous solution map. No regularity of that map is assumed. -/
theorem continuous_of_unique_compact_root {S T : Type*}
    [TopologicalSpace S] [TopologicalSpace T] [CompactSpace T]
    (F : S × T → ℝ) (hF : Continuous F) (z : ℝ) (τ : S → T)
    (hτ : ∀ x, F (x, τ x) = z)
    (hunique : ∀ x t, F (x, t) = z → t = τ x) : Continuous τ := by
  rw [continuous_iff_isClosed]
  intro C hC
  have hc : IsClosed {p : S × T | F p = z ∧ p.2 ∈ C} :=
    (isClosed_eq hF continuous_const).inter (hC.preimage continuous_snd)
  have hi := isClosedMap_fst_of_compactSpace _ hc
  convert hi using 1
  ext x
  constructor
  · intro hx
    exact ⟨(x, τ x), ⟨hτ x, hx⟩, rfl⟩
  · rintro ⟨⟨y, t⟩, ⟨hr, ht⟩, rfl⟩
    change τ y ∈ C
    simpa only [hunique y t hr] using ht

/-- Checkable conditions on the entire domain and its spatial thickening.
They apply in particular to the convex hull used by the event projection
mean-value estimate. The domain need not itself consist of trajectories. -/
structure LocalSection where
  domain : Set Space
  level : ℝ
  radius : ℝ
  speed : ℝ
  radius_nonneg : 0 ≤ radius
  speed_pos : 0 < speed
  height_le : ∀ x ∈ domain, |x 2 - level| ≤ speed * radius
  speed_le : ∀ x ∈ domain, ∀ y : Space, dist y x ≤ 2 * radius → speed ≤ field y 2

namespace LocalSection

theorem flow_speed_le (P : LocalSection) (x : P.domain) {r : ℝ}
    (hr : r ∈ Icc (-P.radius) P.radius) : P.speed ≤ field (coverFlow r x) 2 := by
  apply P.speed_le x x.property (coverFlow r x)
  have h := coverFlow_time_dist_le x r 0
  simp only [Flow.map_zero, id_eq, sub_zero] at h
  exact h.trans (mul_le_mul_of_nonneg_left (abs_le.mpr hr) (by norm_num))

theorem exists_unique (P : LocalSection) (x : P.domain) :
    ∃! t, t ∈ Icc (-P.radius) P.radius ∧ coverFlow t x 2 = P.level :=
  coverFlow_local_crossing x P.radius_nonneg P.speed_pos (P.height_le x x.property)
    (fun _ hr => P.flow_speed_le x hr)

noncomputable def hitTime (P : LocalSection) (x : P.domain) : ℝ :=
  (P.exists_unique x).choose

theorem hitTime_mem (P : LocalSection) (x : P.domain) :
    P.hitTime x ∈ Icc (-P.radius) P.radius := (P.exists_unique x).choose_spec.1.1

theorem hitTime_eq_level (P : LocalSection) (x : P.domain) :
    coverFlow (P.hitTime x) x 2 = P.level := (P.exists_unique x).choose_spec.1.2

theorem hitTime_unique (P : LocalSection) (x : P.domain) {t : ℝ}
    (ht : t ∈ Icc (-P.radius) P.radius) (hz : coverFlow t x 2 = P.level) :
    t = P.hitTime x := (P.exists_unique x).choose_spec.2 t ⟨ht, hz⟩

theorem hitTime_continuous (P : LocalSection) : Continuous P.hitTime := by
  let τ : P.domain → Icc (-P.radius) P.radius := fun x => ⟨P.hitTime x, P.hitTime_mem x⟩
  have hτ : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : P.domain × Icc (-P.radius) P.radius => coverFlow p.2 p.1 2)
      ((continuous_apply 2).comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk
          (continuous_subtype_val.comp continuous_fst))))
      P.level τ (fun x => P.hitTime_eq_level x)
    intro x t ht
    exact Subtype.ext (P.hitTime_unique x t.property ht)
  exact continuous_subtype_val.comp hτ

noncomputable def hitPoint (P : LocalSection) (x : P.domain) : Space :=
  coverFlow (P.hitTime x) x

theorem hitPoint_continuous (P : LocalSection) : Continuous P.hitPoint :=
  coverFlow.cont'.comp (P.hitTime_continuous.prodMk continuous_subtype_val)

theorem hitPoint_level (P : LocalSection) (x : P.domain) : P.hitPoint x 2 = P.level :=
  P.hitTime_eq_level x

theorem hitPoint_speed (P : LocalSection) (x : P.domain) : P.speed ≤ field (P.hitPoint x) 2 :=
  P.flow_speed_le x (P.hitTime_mem x)

/-- The crossing is no farther in time than the initial height divided
by the certified positive lower speed. -/
theorem hitTime_bound (P : LocalSection) (x : P.domain) :
    |P.hitTime x| ≤ |x.val 2 - P.level| / P.speed := by
  rw [le_div_iff₀ P.speed_pos]
  have h0 : (0 : ℝ) ∈ Icc (-P.radius) P.radius :=
    ⟨by linarith [P.radius_nonneg], P.radius_nonneg⟩
  rcases le_total 0 (P.hitTime x) with h | h
  · have hi := coverFlow_vertical_increase x (fun _ hr => P.flow_speed_le x hr)
      h0 (P.hitTime_mem x) h
    rw [P.hitTime_eq_level, Flow.map_zero, id_eq, sub_zero] at hi
    rw [abs_of_nonneg h]
    nlinarith [neg_le_abs (x.val 2 - P.level)]
  · have hi := coverFlow_vertical_increase x (fun _ hr => P.flow_speed_le x hr)
      (P.hitTime_mem x) h0 h
    rw [P.hitTime_eq_level, Flow.map_zero, id_eq, zero_sub] at hi
    rw [abs_of_nonpos h]
    nlinarith [le_abs_self (x.val 2 - P.level)]

theorem hitTime_of_on_section (P : LocalSection) (x : P.domain) (hx : x.val 2 = P.level) :
    P.hitTime x = 0 := by
  symm
  apply P.hitTime_unique x ⟨by linarith [P.radius_nonneg], P.radius_nonneg⟩
  simpa only [Flow.map_zero, id_eq] using hx

theorem hitPoint_of_on_section (P : LocalSection) (x : P.domain) (hx : x.val 2 = P.level) :
    P.hitPoint x = x := by
  simp [hitPoint, P.hitTime_of_on_section x hx]

/-- Any independently certified return in this time window agrees with
the local branch, including a first return established by a corridor. -/
theorem hitPoint_eq_shifted_flow (P : LocalSection) (x : Space) (a T : ℝ)
    (hx : coverFlow a x ∈ P.domain) (hT : T - a ∈ Icc (-P.radius) P.radius)
    (hz : coverFlow T x 2 = P.level) :
    P.hitPoint ⟨coverFlow a x, hx⟩ = coverFlow T x := by
  have he : coverFlow (T - a) (coverFlow a x) = coverFlow T x := by
    rw [← Flow.map_add]
    congr 1
    ring
  have ht := P.hitTime_unique ⟨coverFlow a x, hx⟩ hT (by simpa only [he] using hz)
  unfold hitPoint
  rw [← ht]
  exact he

end LocalSection

end ABCFlow
