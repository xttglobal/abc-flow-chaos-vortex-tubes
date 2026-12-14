/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicReturnSystem

/-! The exact compact flow tube over the full eight-rectangle return system,
with all-real-time invariance. This also localizes the counted periodic
streamlines to the set specified in the manuscript. -/
set_option autoImplicit false
namespace ABCFlow.FullSectionFactor
open Set

theorem returnTime_uniform_lower (L : SectionLegData) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, r ≤ returnTime L x := by
  letI : CompactSpace (invariantSet L) := isCompact_iff_compactSpace.mp (invariantSet_compact L)
  obtain ⟨r, hr, hmin⟩ := isCompact_univ.exists_forall_le'
    (returnTime_continuous L).continuousOn (fun x _ => (return_firstReturn L x).1)
  exact ⟨r, hr, fun x => hmin x (mem_univ x)⟩

noncomputable def returnClock (L : SectionLegData) (x : (invariantSet L)) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, (returnTime L) (((returnMap L)^[i]) x)

@[simp] theorem returnClock_zero (L : SectionLegData) (x : (invariantSet L)) :
    (returnClock L) x 0 = 0 := by simp [returnClock]

theorem returnClock_succ (L : SectionLegData) (x : (invariantSet L)) (n : ℕ) :
    (returnClock L) x (n + 1) = (returnClock L) x n + (returnTime L) (((returnMap L)^[n]) x) := by
  simp only [returnClock, Finset.sum_range_succ]

theorem returnClock_continuous (L : SectionLegData) (n : ℕ) :
    Continuous (fun x => (returnClock L) x n) := by
  apply continuous_finsetSum
  intro i _
  exact (returnTime_continuous L).comp ((returnMap L).continuous.iterate i)

theorem returnClock_flow (L : SectionLegData) (x : (invariantSet L)) (n : ℕ) :
    torusFlow ((returnClock L) x n) x = (((returnMap L)^[n]) x : Torus) := by
  have h := FirstReturnChain.flow_sum n
    (fun i => (((returnMap L)^[i]) x : Torus))
    (fun i => (returnTime L) (((returnMap L)^[i]) x)) (fun i _ => by
      rw [Function.iterate_succ_apply', ← (returnMap_eq_flow L)])
  simpa only [returnClock, Function.iterate_zero, id_eq] using h

theorem returnClock_strictMono (L : SectionLegData) (x : (invariantSet L)) :
    StrictMono ((returnClock L) x) := by
  apply strictMono_nat_of_lt_succ
  intro n
  rw [(returnClock_succ L)]
  exact lt_add_of_pos_right _ ((return_firstReturn L) _).1

theorem returnClock_lower (L : SectionLegData) {r : ℝ}
    (hr : ∀ x, r ≤ (returnTime L) x) (x : (invariantSet L)) (n : ℕ) :
    n * r ≤ (returnClock L) x n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [(returnClock_succ L), Nat.cast_add, Nat.cast_one, add_mul, one_mul]
    exact add_le_add ih (hr _)

theorem returnClock_gap (L : SectionLegData) {r : ℝ}
    (hr : ∀ x, r ≤ (returnTime L) x) (x : (invariantSet L)) {n m : ℕ} (hnm : n < m) :
    r ≤ (returnClock L) x m - (returnClock L) x n := by
  have hm := ((returnClock_strictMono L) x).monotone (Nat.succ_le_iff.mpr hnm)
  rw [(returnClock_succ L)] at hm
  linarith [hr (((returnMap L)^[n]) x)]

/-- Every nonnegative physical time belongs to one unique interval between
consecutive actual returns. There is no finite accumulation of returns. -/
theorem exists_returnClock_interval (L : SectionLegData) (x : (invariantSet L))
    {t : ℝ} (ht : 0 ≤ t) :
    ∃ n : ℕ, (returnClock L) x n ≤ t ∧ t < (returnClock L) x (n + 1) := by
  obtain ⟨r, hr, hbound⟩ := returnTime_uniform_lower L
  obtain ⟨N, hN⟩ := exists_nat_gt (t / r)
  have hlarge : ∃ k : ℕ, t < (returnClock L) x k :=
    ⟨N, ((div_lt_iff₀ hr).mp hN).trans_le ((returnClock_lower L) hbound x N)⟩
  have hpos : 0 < Nat.find hlarge := by
    by_contra h
    have he : Nat.find hlarge = 0 := by omega
    have hh := Nat.find_spec hlarge
    rw [he, (returnClock_zero L)] at hh
    linarith
  refine ⟨Nat.find hlarge - 1, ?_, ?_⟩
  · exact le_of_not_gt (Nat.find_min hlarge (by omega))
  · simpa only [Nat.sub_add_cancel (show 1 ≤ Nat.find hlarge by omega)] using Nat.find_spec hlarge

theorem returnClock_interval_unique (L : SectionLegData) (x : (invariantSet L))
    {t : ℝ} {n m : ℕ}
    (hn : (returnClock L) x n ≤ t ∧ t < (returnClock L) x (n + 1))
    (hm : (returnClock L) x m ≤ t ∧ t < (returnClock L) x (m + 1)) : n = m := by
  have hs := ((returnClock_strictMono L) x).monotone
  rcases lt_trichotomy n m with h | h | h
  · have hh := hs (Nat.succ_le_iff.mpr h)
    linarith [hn.2, hm.1]
  · exact h
  · have hh := hs (Nat.succ_le_iff.mpr h)
    linarith [hm.2, hn.1]

theorem flow_returnClock_phase (L : SectionLegData) (x : (invariantSet L)) (n : ℕ) (t : ℝ) :
    torusFlow t x = torusFlow (t - (returnClock L) x n) (((returnMap L)^[n]) x : Torus) := by
  rw [← (returnClock_flow L), ← Flow.map_add, sub_add_cancel]

noncomputable def flowTube (L : SectionLegData) : Set Torus :=
  Set.range (fun p : (invariantSet L) × Icc (0 : ℝ) 1 =>
    torusFlow (p.2.val * (returnTime L) p.1) p.1)

theorem flowTube_compact (L : SectionLegData) : IsCompact (flowTube L) := by
  letI : CompactSpace (invariantSet L) := isCompact_iff_compactSpace.mp (invariantSet_compact L)
  letI : CompactSpace (Icc (0 : ℝ) 1) := isCompact_iff_compactSpace.mp isCompact_Icc
  apply isCompact_range
  exact torusFlow.cont'.comp
    (((continuous_subtype_val.comp continuous_snd).mul
      ((returnTime_continuous L).comp continuous_fst)).prodMk
      (continuous_subtype_val.comp continuous_fst))

theorem mem_flowTube_of_segment (L : SectionLegData) (x : (invariantSet L))
    {t : ℝ} (ht : t ∈ Icc 0 ((returnTime L) x)) : torusFlow t x ∈ (flowTube L) := by
  have hpos := ((return_firstReturn L) x).1
  refine ⟨(x, ⟨t / (returnTime L) x,
    ⟨div_nonneg ht.1 hpos.le, (div_le_one hpos).mpr ht.2⟩⟩), ?_⟩
  change torusFlow ((t / (returnTime L) x) * (returnTime L) x) x = torusFlow t x
  rw [div_mul_cancel₀ _ (ne_of_gt hpos)]

theorem subset_flowTube (L : SectionLegData) : (invariantSet L) ⊆ (flowTube L) := by
  intro x hx
  simpa using (mem_flowTube_of_segment L) ⟨x, hx⟩
    (show (0 : ℝ) ∈ Icc 0 ((returnTime L) ⟨x, hx⟩) from
      ⟨le_rfl, ((return_firstReturn L) ⟨x, hx⟩).1.le⟩)

theorem mem_flowTube_of_nonneg_time (L : SectionLegData) (x : (invariantSet L))
    {t : ℝ} (ht : 0 ≤ t) : torusFlow t x ∈ (flowTube L) := by
  obtain ⟨n, hn, hn'⟩ := (exists_returnClock_interval L) x ht
  rw [(flow_returnClock_phase L) x n t]
  apply (mem_flowTube_of_segment L)
  rw [(returnClock_succ L)] at hn'
  constructor <;> linarith

theorem mem_flowTube_of_time (L : SectionLegData) (x : (invariantSet L))
    (t : ℝ) : torusFlow t x ∈ (flowTube L) := by
  obtain ⟨r, hr, hbound⟩ := returnTime_uniform_lower L
  obtain ⟨N, hN⟩ := exists_nat_gt (-t / r)
  obtain ⟨y, hy⟩ := (returnMap L).surjective.iterate N x
  have hlarge := (div_lt_iff₀ hr).mp hN
  have hclock := (returnClock_lower L) hbound y N
  have ht : 0 ≤ t + (returnClock L) y N := by linarith
  have h := (mem_flowTube_of_nonneg_time L) y ht
  rw [Flow.map_add, (returnClock_flow L), hy] at h
  exact h

theorem flowTube_mapsTo (L : SectionLegData) (t : ℝ) :
    MapsTo (torusFlow t) (flowTube L) (flowTube L) := by
  rintro y ⟨⟨x, s⟩, rfl⟩
  rw [← Flow.map_add]
  exact (mem_flowTube_of_time L) x _

theorem flowTube_image_eq (L : SectionLegData) (t : ℝ) :
    torusFlow t '' (flowTube L) = (flowTube L) := by
  refine Set.Subset.antisymm ?_ ?_
  · exact Set.image_subset_iff.mpr ((flowTube_mapsTo L) t)
  intro x hx
  refine ⟨torusFlow (-t) x, (flowTube_mapsTo L) (-t) hx, ?_⟩
  rw [← Flow.map_add, add_neg_cancel]
  simp

theorem mem_flowTube_iff (L : SectionLegData) (y : Torus) :
    y ∈ (flowTube L) ↔ ∃ x : (invariantSet L), ∃ t ∈ Icc 0 ((returnTime L) x),
      torusFlow t x = y := by
  constructor
  · rintro ⟨⟨x, s⟩, rfl⟩
    refine ⟨x, s.val * (returnTime L) x, ?_, rfl⟩
    constructor
    · exact mul_nonneg s.property.1 ((return_firstReturn L) x).1.le
    · simpa using mul_le_mul_of_nonneg_right s.property.2 ((return_firstReturn L) x).1.le
  · rintro ⟨x, t, ht, rfl⟩
    exact (mem_flowTube_of_segment L) x ht

end ABCFlow.FullSectionFactor
namespace ABCFlow.PeriodicWordCounting
open Set
variable {n : ℕ} [NeZero n]

theorem streamline_subset_fullSectionTube (w : Word n) :
    streamline w ⊆ FullSectionFactor.flowTube certifiedLegData := by
  rintro y ⟨t, rfl⟩
  exact FullSectionFactor.mem_flowTube_of_time certifiedLegData ((realize w).fullPoint 0) t

end ABCFlow.PeriodicWordCounting

namespace ABCFlow.ExponentialStreamlines
open Set Finset Fin.NatCast
open PeriodicWordCounting RenewalLoopWords EntropyConstants

theorem orbits_subset_fullSectionTube (n : ℕ) [NeZero n] {o : Set Torus}
    (ho : o ∈ orbits n) : o ⊆ FullSectionFactor.flowTube certifiedLegData := by
  classical
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp ho
  exact streamline_subset_fullSectionTube w

/-- The manuscript's explicit flow-time bound. Distinct elements of O are
sets of points on distinct nonstationary physical torus streamlines. -/
theorem exists_many_periodic_streamlines_in_fullSectionTube (T : ℝ) (hT : tauPlus ≤ T) :
    ∃ O : Finset (Set Torus),
      (∀ o ∈ O, IsPeriodicStreamline T o ∧ o ⊆ FullSectionFactor.flowTube certifiedLegData) ∧
      tauPlus * root ^ (-8 : ℝ) * root ^ (T / tauPlus) / T ≤ O.card := by
  have ht := tauPlus_pos
  have hT0 : 0 < T := ht.trans_le hT
  have hratio : 1 ≤ T / tauPlus := (le_div_iff₀ ht).mpr (by simpa using hT)
  let n : ℕ := ⌊T / tauPlus⌋₊
  have hn : 0 < n := Nat.zero_lt_of_lt (Nat.one_le_floor_iff _ |>.mpr hratio)
  letI : NeZero n := ⟨Nat.ne_of_gt hn⟩
  have hnle : (n : ℝ) ≤ T / tauPlus := Nat.floor_le (by linarith)
  have hnlow : T / tauPlus - 1 ≤ (n : ℝ) := by
    have h := Nat.lt_floor_add_one (T / tauPlus)
    dsimp [n]
    linarith
  refine ⟨orbits n, ?_, ?_⟩
  · intro o ho
    exact ⟨IsPeriodicStreamline.mono (orbits_periodic n ho) ((le_div_iff₀ ht).mp hnle),
      orbits_subset_fullSectionTube n ho⟩
  · have hr : 0 < root := lt_trans (by norm_num) root_gt_one
    have hpow : root ^ (T / tauPlus - 1) ≤ root ^ n := by
      simpa only [Real.rpow_natCast] using
        Real.rpow_le_rpow_of_exponent_le root_gt_one.le hnlow
    have hbound := hpow.trans (card_orbits_lower_mul n)
    have hcount : (0 : ℝ) ≤ (orbits n).card := by positivity
    have hstep : root ^ (T / tauPlus - 1) ≤
        (orbits n).card * (T / tauPlus) * root ^ 7 := by
      apply hbound.trans
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hnle hcount)
        (by positivity)
    have hscale := mul_le_mul_of_nonneg_left hstep ht.le
    have he : tauPlus * ((orbits n).card * (T / tauPlus) * root ^ 7) =
        ((orbits n).card * T) * root ^ 7 := by field_simp
    rw [he] at hscale
    have hexp : root ^ (T / tauPlus - 1) =
        (root ^ (-8 : ℝ) * root ^ (T / tauPlus)) * root ^ 7 := by
      rw [← Real.rpow_add hr, ← Real.rpow_natCast root 7, ← Real.rpow_add hr]
      congr 1
      norm_num
      ring
    rw [hexp, ← mul_assoc] at hscale
    have hc := (mul_le_mul_iff_left₀ (pow_pos hr 7)).mp hscale
    exact (div_le_iff₀ hT0).mpr (by simpa only [mul_assoc] using hc)

/-- Every rate below log(root)/tauPlus is eventually attained by finite
families of distinct actual physical streamlines. -/
theorem eventually_exponential_streamlines_in_fullSectionTube (r : ℝ) (hrate : r < Real.log root / tauPlus) :
    ∀ᶠ T : ℝ in Filter.atTop, ∃ O : Finset (Set Torus),
      (∀ o ∈ O, IsPeriodicStreamline T o ∧ o ⊆ FullSectionFactor.flowTube certifiedLegData) ∧ Real.exp (r * T) ≤ O.card := by
  have hr : 0 < root := lt_trans (by norm_num) root_gt_one
  let C : ℝ := tauPlus * root ^ (-8 : ℝ)
  have hC : 0 < C := mul_pos tauPlus_pos (Real.rpow_pos_of_pos hr _)
  have hdiv : Filter.Tendsto
      (fun T : ℝ => C * (Real.exp ((Real.log root / tauPlus - r) * T) / T))
      Filter.atTop Filter.atTop := by
    simpa using (tendsto_exp_mul_div_rpow_atTop 1
      (Real.log root / tauPlus - r) (sub_pos.mpr hrate)).const_mul_atTop hC
  have hlarge := hdiv.eventually (Filter.eventually_ge_atTop (1 : ℝ))
  filter_upwards [hlarge, Filter.eventually_ge_atTop tauPlus] with T hlarge hT
  obtain ⟨O, hO, hcount⟩ := exists_many_periodic_streamlines_in_fullSectionTube T hT
  refine ⟨O, hO, le_trans ?_ hcount⟩
  have hm := mul_le_mul_of_nonneg_left hlarge (Real.exp_pos (r * T)).le
  rw [mul_one] at hm
  have he : Real.exp (r * T) *
      (C * (Real.exp ((Real.log root / tauPlus - r) * T) / T)) =
      tauPlus * root ^ (-8 : ℝ) * root ^ (T / tauPlus) / T := by
    calc
      _ = C * (Real.exp (r * T) * Real.exp ((Real.log root / tauPlus - r) * T)) / T := by ring
      _ = C * Real.exp ((Real.log root / tauPlus) * T) / T := by
        rw [← Real.exp_add]
        congr 2
        ring
      _ = _ := by
        change C * Real.exp ((Real.log root / tauPlus) * T) / T =
          C * root ^ (T / tauPlus) / T
        congr 2
        rw [Real.rpow_def_of_pos hr]
        congr 1
        ring
  rwa [he] at hm

/-- A certified explicit exponential growth rate for physical periodic streamlines. -/
theorem eventually_rate_00887226_in_fullSectionTube :
    ∀ᶠ T : ℝ in Filter.atTop, ∃ O : Finset (Set Torus),
      (∀ o ∈ O, IsPeriodicStreamline T o ∧ o ⊆ FullSectionFactor.flowTube certifiedLegData) ∧
        Real.exp (((887226 : ℝ) / 100000000) * T) ≤ O.card :=
  eventually_exponential_streamlines_in_fullSectionTube _ rate_secondary_gt

end ABCFlow.ExponentialStreamlines
