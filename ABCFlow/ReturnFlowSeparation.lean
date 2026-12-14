/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnClockMatching
import ABCFlow.TorusMetric

/-!
Symbolic disagreement forces separation for the actual time-one ABC map.
The observation horizon is determined by the physical return clock, so
symbol-dependent roof bounds can be retained in entropy word counts.
-/

set_option autoImplicit false

namespace ABCFlow.ReturnHorseshoe

open Set

theorem exists_flow_symbol_control (S : ReturnHorseshoe) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ δ : ℝ, 0 < δ ∧ ∀ x y : S.invariantSet, ∀ T : ℝ,
      (∀ t ∈ Icc 0 T, dist (torusFlow t x) (torusFlow t y) < δ) →
      ∀ n, S.returnClock x n ≤ T - ε → S.code x (n : ℤ) = S.code y (n : ℤ) := by
  obtain ⟨r, R, hr, hroof⟩ := S.returnTime_uniform_bounds
  obtain ⟨σ, hσ, hsymbol⟩ := S.exists_symbol_distance
  let ε := min (r / 4) (σ / 8)
  have hε : 0 < ε := lt_min (by positivity) (by positivity)
  have hεr : ε ≤ r / 4 := min_le_left _ _
  have hεσ : ε ≤ σ / 8 := min_le_right _ _
  obtain ⟨δ₀, hδ₀, hclock⟩ := S.exists_matching_returnClocks hε
    (fun x => (hroof x).1) (by linarith : 2 * ε < r)
  let δ := min δ₀ (σ / 2)
  have hδ : 0 < δ := lt_min hδ₀ (by positivity)
  have hδ₀' : δ ≤ δ₀ := min_le_left _ _
  have hδσ : δ ≤ σ / 2 := min_le_right _ _
  refine ⟨ε, hε, δ, hδ, ?_⟩
  intro x y T hclose n hn
  have htimes := hclock x y T (fun t ht => (hclose t ht).trans_le hδ₀') n hn
  have hclose' := hclose (S.returnClock x n)
    ⟨S.returnClock_nonneg x n, hn.trans (sub_le_self T hε.le)⟩
  have htimeDist := torusFlow_time_dist_le (y : Torus) (S.returnClock x n) (S.returnClock y n)
  have htriangle := dist_triangle (torusFlow (S.returnClock x n) x)
    (torusFlow (S.returnClock x n) y) (torusFlow (S.returnClock y n) y)
  have hdist : dist (((S.returnMap^[n]) x : S.invariantSet) : Torus)
      (((S.returnMap^[n]) y : S.invariantSet) : Torus) < σ := by
    rw [← S.returnClock_flow, ← S.returnClock_flow]
    linarith
  have hh := hsymbol ((S.returnMap^[n]) x) ((S.returnMap^[n]) y) hdist
  simpa only [S.code_return_iterate] using hh

theorem exists_discrete_symbol_control (S : ReturnHorseshoe) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ δ : ℝ, 0 < δ ∧ ∀ N : ℕ, ∀ x y : S.invariantSet,
      (∀ k < N, dist ((torusFlow 1)^[k] (x : Torus)) ((torusFlow 1)^[k] (y : Torus)) < δ) →
      ∀ n, S.returnClock x n + ε < N → S.code x (n : ℤ) = S.code y (n : ℤ) := by
  obtain ⟨ε, hε, δ₀, hδ₀, hsymbol⟩ := S.exists_flow_symbol_control
  obtain ⟨δ, hδ, hflow⟩ := exists_discrete_flow_control hδ₀
  refine ⟨ε, hε, δ, hδ, ?_⟩
  intro N x y hclose n hn
  apply hsymbol x y (S.returnClock x n + ε) _ n (by linarith)
  intro t ht
  exact hflow N x y hclose t ⟨ht.1, ht.2.trans_lt hn⟩

/-- A uniform positive spatial scale detects every symbolic disagreement
whose return time lies within the physical observation horizon. -/
theorem exists_discrete_symbol_separation (S : ReturnHorseshoe) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ δ : ℝ, 0 < δ ∧ ∀ N : ℕ, ∀ x y : S.invariantSet, ∀ n : ℕ,
      S.returnClock x n + ε < N → S.code x (n : ℤ) ≠ S.code y (n : ℤ) →
      ∃ k < N, δ ≤ dist ((torusFlow 1)^[k] (x : Torus)) ((torusFlow 1)^[k] (y : Torus)) := by
  obtain ⟨ε, hε, δ, hδ, hcontrol⟩ := S.exists_discrete_symbol_control
  refine ⟨ε, hε, δ, hδ, ?_⟩
  intro N x y n hn hne
  by_contra h
  push Not at h
  exact hne (hcontrol N x y h n hn)

end ABCFlow.ReturnHorseshoe
