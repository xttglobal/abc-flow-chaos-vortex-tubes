/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnFlowSeparation

/-!
Finite symbolic word families give dynamical nets for the actual time-one
ABC map. Their physical horizon uses the sum of the individual symbol
roof bounds, retaining the distinction between the short and long loops.
-/

set_option autoImplicit false

namespace ABCFlow.ReturnHorseshoe

open Set Dynamics
open scoped Uniformity

noncomputable def pointOfWord (S : ReturnHorseshoe) {L : ℕ} (a : Fin L → Fin 2) : S.invariantSet :=
  (S.onto_code (ShiftEntropy.extendWord a)).choose

theorem pointOfWord_code (S : ReturnHorseshoe) {L : ℕ} (a : Fin L → Fin 2) :
    S.code (S.pointOfWord a) = ShiftEntropy.extendWord a :=
  (S.onto_code (ShiftEntropy.extendWord a)).choose_spec

theorem pointOfWord_code_apply (S : ReturnHorseshoe) {L : ℕ}
    (a : Fin L → Fin 2) (i : Fin L) : S.code (S.pointOfWord a) (i : ℤ) = a i := by
  rw [S.pointOfWord_code, ShiftEntropy.extendWord_apply]

theorem pointOfWord_injective (S : ReturnHorseshoe) (L : ℕ) :
    Function.Injective (fun a : Fin L → Fin 2 => (S.pointOfWord a : Torus)) := by
  intro a b h
  apply ShiftEntropy.extendWord_injective L
  rw [← S.pointOfWord_code a, ← S.pointOfWord_code b]
  exact congrArg S.code (Subtype.ext h)

noncomputable def wordCost (upper : Fin 2 → ℝ) {L : ℕ} (a : Fin L → Fin 2) : ℝ :=
  ∑ i : Fin L, upper (a i)

theorem pointOfWord_clock_le (S : ReturnHorseshoe) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ} (a : Fin L → Fin 2) :
    S.returnClock (S.pointOfWord a) L ≤ wordCost upper a := by
  have h := S.returnClock_le_symbol_sum upper hupper (S.pointOfWord a) L
  rw [← Fin.sum_univ_eq_sum_range (fun i => upper (S.code (S.pointOfWord a) (i : ℤ))) L] at h
  simpa only [wordCost, S.pointOfWord_code_apply] using! h

noncomputable def wordNet (S : ReturnHorseshoe) {L : ℕ} (W : Finset (Fin L → Fin 2)) : Finset Torus := by
  classical
  exact W.image (fun a => (S.pointOfWord a : Torus))

theorem wordNet_card (S : ReturnHorseshoe) {L : ℕ} (W : Finset (Fin L → Fin 2)) :
    (S.wordNet W).card = W.card := by
  classical
  exact Finset.card_image_of_injective _ (S.pointOfWord_injective L)

def metricEntourage (δ : ℝ) : Set (Torus × Torus) := {p | dist p.1 p.2 < δ / 2}

theorem metricEntourage_mem {δ : ℝ} (hδ : 0 < δ) : metricEntourage δ ∈ 𝓤 Torus :=
  Metric.mem_uniformity_dist.mpr ⟨δ / 2, half_pos hδ, fun _ _ h => h⟩

theorem wordNet_isDynNetIn (S : ReturnHorseshoe) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {ε δ : ℝ}
    (hcontrol : ∀ N : ℕ, ∀ x y : S.invariantSet,
      (∀ k < N, dist ((torusFlow 1)^[k] (x : Torus)) ((torusFlow 1)^[k] (y : Torus)) < δ) →
      ∀ n, S.returnClock x n + ε < N → S.code x (n : ℤ) = S.code y (n : ℤ))
    {L N : ℕ} (W : Finset (Fin L → Fin 2))
    (hcost : ∀ a ∈ W, wordCost upper a + ε < N) :
    IsDynNetIn (torusFlow 1) univ (metricEntourage δ) N (S.wordNet W) := by
  classical
  refine ⟨subset_univ _, ?_⟩
  intro x hx y hy hxy
  simp only [wordNet, Finset.mem_coe] at hx hy
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hy
  simp only [Function.onFun]
  rw [Set.disjoint_left]
  intro z hza hzb
  have hclose : ∀ k < N,
      dist ((torusFlow 1)^[k] (S.pointOfWord a : Torus))
        ((torusFlow 1)^[k] (S.pointOfWord b : Torus)) < δ := by
    intro k hk
    have hA := (mem_ball_dynEntourage.mp hza) k hk
    have hB := (mem_ball_dynEntourage.mp hzb) k hk
    change dist ((torusFlow 1)^[k] (S.pointOfWord a : Torus)) ((torusFlow 1)^[k] z) < δ / 2 at hA
    change dist ((torusFlow 1)^[k] (S.pointOfWord b : Torus)) ((torusFlow 1)^[k] z) < δ / 2 at hB
    rw [dist_comm] at hB
    have ht := dist_triangle ((torusFlow 1)^[k] (S.pointOfWord a : Torus))
      ((torusFlow 1)^[k] z) ((torusFlow 1)^[k] (S.pointOfWord b : Torus))
    linarith
  apply hxy
  apply congrArg (fun c : Fin L → Fin 2 => (S.pointOfWord c : Torus))
  funext i
  have ht : S.returnClock (S.pointOfWord a) i.val + ε < N := by
    have hh := ((S.returnClock_strictMono (S.pointOfWord a)).monotone i.isLt.le).trans
      (S.pointOfWord_clock_le upper hupper a)
    exact (add_le_add hh le_rfl).trans_lt (hcost a ha)
  have hh := hcontrol N (S.pointOfWord a) (S.pointOfWord b) hclose i.val ht
  simpa only [S.pointOfWord_code_apply] using hh

/-- A single entourage works for all finite word families and all physical
observation horizons satisfying their weighted roof bound. -/
theorem exists_weighted_word_bound (S : ReturnHorseshoe) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ U : Set (Torus × Torus), U ∈ 𝓤 Torus ∧
      ∀ L N : ℕ, ∀ W : Finset (Fin L → Fin 2),
        (∀ a ∈ W, wordCost upper a + ε < N) →
        (W.card : ℕ∞) ≤ netMaxcard (torusFlow 1) univ U N := by
  obtain ⟨ε, hε, δ, hδ, hcontrol⟩ := S.exists_discrete_symbol_control
  refine ⟨ε, hε, metricEntourage δ, metricEntourage_mem hδ, ?_⟩
  intro L N W hcost
  simpa only [S.wordNet_card] using
    (S.wordNet_isDynNetIn upper hupper hcontrol W hcost).card_le_netMaxcard

end ABCFlow.ReturnHorseshoe
