/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationVector
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Order.Field

/-!
Physical consequences of a proved deck displacement. The input identity is a
hypothesis here; for the certified closed leg words it is supplied by
`exists_certified_torus_closing_lift` in `ABCFlow/EventWordLift.lean`. This file
does not infer that identity merely from the integer table in Geometry.
-/
set_option autoImplicit false
namespace ABCFlow.CoverDrift
open Set Filter
open scoped Topology

theorem periodic_div_tendsto_zero {f : ℝ → ℝ} {T : ℝ}
    (hp : Function.Periodic f T) (hT : T ≠ 0) (hc : Continuous f) :
    Tendsto (fun t => f t / t) atTop (𝓝 0) := by
  have hcompact := hp.compact_of_continuous hT hc
  obtain ⟨b, hb⟩ := hcompact.bddBelow
  obtain ⟨B, hB⟩ := hcompact.bddAbove
  exact tendsto_bdd_div_atTop_nhds_zero
    (Eventually.of_forall fun t => hb (mem_range_self t))
    (Eventually.of_forall fun t => hB (mem_range_self t)) tendsto_id

theorem iterated_displacement {x : Space} {T : ℝ} {k : Fin 3 → ℤ}
    (h : coverFlow T x = x + deck k) (n : ℕ) :
    coverFlow ((n : ℝ) * T) x = x + (n : ℝ) • deck k := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, add_mul, one_mul, Flow.map_add, h, coverFlow_deck, ih]
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring

/-- The average velocity is displacement divided by physical closing time,
with a limit over all positive real times, not only integer multiples. -/
theorem average_velocity {x : Space} {T : ℝ} {k : Fin 3 → ℤ}
    (hT : T ≠ 0) (h : coverFlow T x = x + deck k) (i : Fin 3) :
    Tendsto (fun t : ℝ => (coverFlow t x i - x i) / t) atTop
      (𝓝 (deck k i / T)) := by
  let r : ℝ → ℝ := fun t => coverFlow t x i - x i - t * (deck k i / T)
  have hp : Function.Periodic r T := by
    intro t
    dsimp [r]
    rw [Flow.map_add, h, coverFlow_deck]
    simp only [Pi.add_apply]
    field_simp [hT] <;> ring
  have hc : Continuous r :=
    (((continuous_apply i).comp (coverFlow.cont'.comp
      (continuous_id.prodMk continuous_const))).sub continuous_const).sub
      (continuous_id.mul continuous_const)
  have hz := periodic_div_tendsto_zero hp hT hc
  have hlim := hz.add_const (deck k i / T)
  simp only [zero_add] at hlim
  apply hlim.congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
  dsimp [r]
  field_simp [hT, ne_of_gt ht] <;> ring

/-- Nonzero deck drift rules out every nonzero period in the universal cover.
It does not merely exclude return at the specified torus closing time. -/
theorem no_cover_period {x : Space} {T : ℝ} {k : Fin 3 → ℤ}
    (hT : T ≠ 0) (h : coverFlow T x = x + deck k) (hk : k ≠ 0)
    {U : ℝ} (hU : U ≠ 0) : coverFlow U x ≠ x := by
  intro hperiod
  apply Geometry.deck_ne_zero hk
  funext i
  have hp : Function.Periodic (fun t : ℝ => coverFlow t x i - x i) U := by
    intro t
    change coverFlow (t + U) x i - x i = coverFlow t x i - x i
    rw [Flow.map_add, hperiod]
  have hc : Continuous (fun t : ℝ => coverFlow t x i - x i) :=
    ((continuous_apply i).comp (coverFlow.cont'.comp
      (continuous_id.prodMk continuous_const))).sub continuous_const
  have hz := periodic_div_tendsto_zero hp hU hc
  have he : deck k i / T = 0 := tendsto_nhds_unique (average_velocity hT h i) hz
  exact ((div_eq_zero_iff).mp he).resolve_right hT


/-- Real return times of a point under the actual torus flow. -/
noncomputable def periodGroup (x : Torus) : AddSubgroup ℝ where
  carrier := {t | torusFlow t x = x}
  zero_mem' := by simp
  add_mem' := by
    intro s t hs ht
    change torusFlow (s + t) x = x
    rw [Flow.map_add, ht, hs]
  neg_mem' := by
    intro t ht
    change torusFlow (-t) x = x
    calc
      torusFlow (-t) x = torusFlow (-t) (torusFlow t x) := by rw [ht]
      _ = x := by rw [← Flow.map_add]; simp

theorem periodGroup_closed (x : Torus) : IsClosed (periodGroup x : Set ℝ) := by
  apply isClosed_eq _ continuous_const
  exact torusFlow.cont'.comp (continuous_id.prodMk continuous_const)

/-- A positive period and nonstationarity force the real period subgroup to
have a positive cyclic generator. No least-period hypothesis is assumed. -/
theorem periodGroup_positive_generator {x : Torus} {T : ℝ}
    (hT : 0 < T) (hp : torusFlow T x = x)
    (hnonstat : ∃ t, torusFlow t x ≠ x) :
    ∃ r : ℝ, 0 < r ∧ periodGroup x = AddSubgroup.closure {r} := by
  have hnotdense : ¬Dense (periodGroup x : Set ℝ) := by
    intro hdense
    have hall : (periodGroup x : Set ℝ) = Set.univ := by
      rw [← (periodGroup_closed x).closure_eq, hdense.closure_eq]
    obtain ⟨t, ht⟩ := hnonstat
    apply ht
    have hm : t ∈ (periodGroup x : Set ℝ) := by rw [hall]; trivial
    exact hm
  obtain ⟨r, hr⟩ := (periodGroup x).dense_or_cyclic.resolve_left hnotdense
  have hTmem : T ∈ AddSubgroup.closure ({r} : Set ℝ) := by rw [← hr]; exact hp
  obtain ⟨n, hn⟩ := AddSubgroup.mem_closure_singleton.mp hTmem
  have hr0 : r ≠ 0 := by
    intro hz
    simp only [hz, zsmul_zero] at hn
    linarith
  rcases lt_or_gt_of_ne hr0 with hneg | hpos
  · refine ⟨-r, neg_pos.mpr hneg, ?_⟩
    rw [AddSubgroup.closure_singleton_neg]
    exact hr
  · exact ⟨r, hpos, hr⟩

theorem positive_period_nat_multiple {x : Torus} {r U : ℝ}
    (hr : 0 < r) (hgroup : periodGroup x = AddSubgroup.closure {r})
    (hU : 0 < U) (hp : torusFlow U x = x) :
    ∃ n : ℕ, 0 < n ∧ U = (n : ℝ) * r := by
  have hm : U ∈ AddSubgroup.closure ({r} : Set ℝ) := by rw [← hgroup]; exact hp
  obtain ⟨n, hn⟩ := AddSubgroup.mem_closure_singleton.mp hm
  rw [zsmul_eq_mul] at hn
  have hnp : (0 : ℝ) < (n : ℝ) := by
    apply (mul_pos_iff_of_pos_right hr).mp
    rw [hn]
    exact hU
  have hni : (0 : ℤ) < n := by exact_mod_cast hnp
  lift n to ℕ using hni.le with m hm
  refine ⟨m, ?_, ?_⟩
  · exact_mod_cast hni
  · simpa only [Int.cast_natCast] using hn.symm

/-- A unit deck coordinate excludes multiple traversal of a shorter orbit.
This applies to the three recorded winding vectors. The hypotheses refer to
the actual cover and torus flows, not to a proposed integer label alone. -/
theorem least_period_of_unit_deck_coordinate {x : Space} {T : ℝ}
    {k : Fin 3 → ℤ} (hT : 0 < T)
    (hclose : coverFlow T x = x + deck k)
    (hnonstat : ∃ t, torusFlow t (project x) ≠ project x)
    (i : Fin 3) (hunit : (k i).natAbs = 1) :
    IsLeast {t : ℝ | 0 < t ∧ torusFlow t (project x) = project x} T := by
  have hp : torusFlow T (project x) = project x := by
    rw [torusFlow_project, hclose, project_deck]
  obtain ⟨r, hr, hgroup⟩ := periodGroup_positive_generator hT hp hnonstat
  have hpr : torusFlow r (project x) = project x := by
    have hm : r ∈ periodGroup (project x) := by
      rw [hgroup]
      exact AddSubgroup.mem_closure_singleton_self r
    exact hm
  have hproj : project x = project (coverFlow r x) := by
    rw [← torusFlow_project, hpr]
  obtain ⟨l, hl⟩ := (project_eq_iff x (coverFlow r x)).mp hproj
  obtain ⟨n, hnpos, hmultiple⟩ := positive_period_nat_multiple hr hgroup hT hp
  have hiter := iterated_displacement hl n
  rw [← hmultiple, hclose] at hiter
  have hcoord := congrFun hiter i
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, deck] at hcoord
  have hpi : (2 : ℝ) * Real.pi ≠ 0 := by positivity
  have hreal : (k i : ℝ) = (n : ℝ) * (l i : ℝ) := by
    apply mul_right_cancel₀ hpi
    nlinarith only [hcoord]
  have hint : k i = (n : ℤ) * l i := by exact_mod_cast hreal
  have hdiv : (n : ℤ) ∣ k i := ⟨l i, hint⟩
  have hn1 : n = 1 := Nat.dvd_one.mp (by simpa only [hunit] using Int.natCast_dvd.mp hdiv)
  have hTr : T = r := by simpa only [hn1, Nat.cast_one, one_mul] using hmultiple
  refine ⟨⟨hT, hp⟩, ?_⟩
  intro U hU
  obtain ⟨m, hmpos, hm⟩ := positive_period_nat_multiple hr hgroup hU.1 hU.2
  rw [hTr, hm]
  have hm1 : (1 : ℝ) ≤ (m : ℝ) := by exact_mod_cast (Nat.succ_le_of_lt hmpos)
  nlinarith

end ABCFlow.CoverDrift


