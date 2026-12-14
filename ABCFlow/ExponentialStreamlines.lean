/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicWordCounting
import ABCFlow.RenewalLoopWords
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-! Actual unmarked periodic streamlines at the manuscript's explicit rate.
For every time bound the conclusion produces a finite set of distinct
nonstationary physical flow orbits. No finiteness assumption on the set of
all periodic orbits, injective symbolic factor, or cone premise is used. -/
set_option autoImplicit false
namespace ABCFlow.ExponentialStreamlines
open Set Finset Fin.NatCast
open PeriodicWordCounting RenewalLoopWords EntropyConstants

noncomputable def words (n : ℕ) [NeZero n] : Finset (Word n) := by
  classical
  exact (walks n).attach.image (fun w =>
    ⟨edgeWord n w.val (mem_walks w.property).1,
      edgeWord_closed (mem_walks w.property).1 (mem_walks w.property).2⟩)

theorem card_words (n : ℕ) [NeZero n] : (words n).card = (walks n).card := by
  classical
  rw [words, Finset.card_image_of_injective]
  · exact Finset.card_attach
  · intro u v he
    apply Subtype.ext
    exact edgeWord_injective (mem_walks u.property).1 (mem_walks v.property).1
      (congrArg Subtype.val he)

noncomputable def orbits (n : ℕ) [NeZero n] : Finset (Set Torus) := by
  classical
  exact (words n).image streamline

theorem orbits_periodic (n : ℕ) [NeZero n] {o : Set Torus} (ho : o ∈ orbits n) :
    IsPeriodicStreamline (n * tauPlus) o := by
  classical
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp ho
  exact streamline_periodic w

theorem card_orbits_lower_mul (n : ℕ) [NeZero n] :
    root ^ n ≤ (orbits n).card * (n : ℝ) * root ^ 7 := by
  have hc := card_words_le_streamlines_mul (words n)
  rw [card_words] at hc
  have hreal : ((walks n).card : ℝ) ≤ (orbits n).card * (n : ℝ) := by exact_mod_cast hc
  exact (card_walks_lower n).trans
    (mul_le_mul_of_nonneg_right hreal (pow_nonneg (le_of_lt (lt_trans (by norm_num) root_gt_one)) _))

/-- The exact section-count lower bound, with a family of actual unmarked
streamlines and positive periods bounded by n times the declared tauPlus. -/
theorem card_orbits_lower (n : ℕ) [NeZero n] :
    root ^ ((n : ℝ) - 7) / n ≤ (orbits n).card := by
  have hn : (0 : ℝ) < n := by exact_mod_cast NeZero.pos n
  have hr : 0 < root := lt_trans (by norm_num) root_gt_one
  rw [Real.rpow_sub hr, Real.rpow_natCast, Real.rpow_ofNat]
  apply (div_le_iff₀ hn).mpr
  apply (div_le_iff₀ (pow_pos hr 7)).mpr
  simpa only [mul_assoc] using card_orbits_lower_mul n

theorem IsPeriodicStreamline.mono {T U : ℝ} {o : Set Torus}
    (h : IsPeriodicStreamline T o) (hTU : T ≤ U) : IsPeriodicStreamline U o := by
  obtain ⟨x, t, ht, hT, hp, hnonstat, he⟩ := h
  exact ⟨x, t, ht, hT.trans hTU, hp, hnonstat, he⟩

/-- The manuscript's explicit flow-time bound. Distinct elements of O are
sets of points on distinct nonstationary physical torus streamlines. -/
theorem exists_many_periodic_streamlines (T : ℝ) (hT : tauPlus ≤ T) :
    ∃ O : Finset (Set Torus),
      (∀ o ∈ O, IsPeriodicStreamline T o) ∧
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
    exact IsPeriodicStreamline.mono (orbits_periodic n ho) ((le_div_iff₀ ht).mp hnle)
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
theorem eventually_exponential_streamlines (r : ℝ) (hrate : r < Real.log root / tauPlus) :
    ∀ᶠ T : ℝ in Filter.atTop, ∃ O : Finset (Set Torus),
      (∀ o ∈ O, IsPeriodicStreamline T o) ∧ Real.exp (r * T) ≤ O.card := by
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
  obtain ⟨O, hO, hcount⟩ := exists_many_periodic_streamlines T hT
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
theorem eventually_rate_00887226 :
    ∀ᶠ T : ℝ in Filter.atTop, ∃ O : Finset (Set Torus),
      (∀ o ∈ O, IsPeriodicStreamline T o) ∧
        Real.exp (((887226 : ℝ) / 100000000) * T) ≤ O.card :=
  eventually_exponential_streamlines _ rate_secondary_gt

end ABCFlow.ExponentialStreamlines

