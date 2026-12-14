/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedConsequences

/-! Infinitely many distinct physical streamlines by distinct drift directions.
This argument uses actual torus-flow orbit equality, not merely different
marked words. Exponential counting and primitive cyclic itineraries are
treated in `ABCFlow/ExponentialStreamlines.lean` and
`ABCFlow/PrimitiveStreamlines.lean`. -/
set_option autoImplicit false
namespace ABCFlow.DistinctStreamlines
open Set Filter Fin.NatCast
open scoped Topology

/-- p copies of the self-loop followed by the complete eight-edge loop. -/
def word (p : ℕ) (i : Fin (p + 8)) : Fin 9 :=
  if h : i.val < p then 0 else ⟨i.val - p + 1, by omega⟩

theorem word_closed (p : ℕ) : ClosedLegWord (word p) := by
  intro i
  have hs (e : Fin 9) : (Geometry.source e).val = if e.val = 0 then 0 else e.val - 1 := by
    fin_cases e <;> decide
  have ht (e : Fin 9) : (Geometry.target e).val = if e.val = 8 then 0 else e.val := by
    fin_cases e <;> decide
  have hw (j : Fin (p + 8)) : (word p j).val =
      if j.val < p then 0 else j.val - p + 1 := by
    unfold word
    split <;> rfl
  apply Fin.ext
  rw [ht, hs, hw, hw]
  have hi := i.isLt
  have hnext : (i + 1).val = (i.val + 1) % (p + 8) := by
    simp [Fin.add_def]
  by_cases hlast : i.val + 1 = p + 8
  · have hv : (i + 1).val = 0 := by rw [hnext, hlast, Nat.mod_self]
    simp only [hv]
    split_ifs <;> omega
  · have hv : (i + 1).val = i.val + 1 := by
      rw [hnext, Nat.mod_eq_of_lt (by omega)]
    simp only [hv]
    split_ifs <;> omega

theorem word_as_addCases (p : ℕ) : word p =
    Fin.addCases (fun _ : Fin p => (0 : Fin 9)) (fun j : Fin 8 => j.succ) := by
  funext i
  refine Fin.addCases ?_ ?_ i
  · intro j
    simp [word, j.isLt]
  · intro j
    simp [word]
    rfl

theorem word_sum (p : ℕ) :
    (∑ i ∈ Finset.range (p + 8), Geometry.deckOffset (word p (i : Fin (p + 8)))) =
      fun j => (p : ℤ) * Geometry.loopA j + Geometry.loopB j := by
  rw [← Fin.sum_univ_eq_sum_range]
  simp only [Fin.natCast_self, word_as_addCases]
  funext j
  simp [Finset.sum_apply, Fin.sum_univ_add, Geometry.loopA, Geometry.loopB]

def winding (p : ℕ) : Fin 3 → ℤ :=
  fun j => (p : ℤ) * Geometry.loopA j + Geometry.loopB j

theorem exists_periodic (p : ℕ) : ∃ x : Space, ∃ T : ℝ,
    0 < T ∧ coverFlow T x = x + deck (winding p) ∧ torusFlow T (project x) = project x ∧
      ∃ t : ℝ, torusFlow t (project x) ≠ project x := by
  obtain ⟨x, T, hx, hT, _, _, hc, ht, _⟩ :=
    exists_certified_torus_closing_lift (word p) (word_closed p)
  rw [word_sum] at hc
  have hsection := (Geometry.rectangles (Geometry.source (word p 0))).carrier_section hx
  obtain ⟨u, hu, he⟩ := hx
  let z : HSet.square := ⟨u, hu⟩
  have hfirst := (legWindows (word p 0)).firstReturn z
  change IsFirstReturn sectionPlane (rectanglePoint (Geometry.source (word p 0)) u)
    ((legWindows (word p 0)).time z) at hfirst
  rw [show rectanglePoint (Geometry.source (word p 0)) u = project x from he] at hfirst
  let t := (legWindows (word p 0)).time z / 2
  have hsmall : t ∈ Ioo 0 ((legWindows (word p 0)).time z) := by
    dsimp [t]
    constructor <;> linarith [hfirst.1]
  refine ⟨x, T, hT, hc, ht, t, ?_⟩
  intro hfix
  exact hfirst.2.2 t hsmall (hfix.symm ▸ hsection)

/-- Deck displacement of a period is constant along its entire physical orbit. -/
theorem displacement_along_orbit {x y : Space} {T s : ℝ} {k : Fin 3 → ℤ}
    (hc : coverFlow T x = x + deck k) (hs : torusFlow s (project x) = project y) :
    coverFlow T y = y + deck k := by
  rw [torusFlow_project] at hs
  obtain ⟨l, hl⟩ := (project_eq_iff (coverFlow s x) y).mp hs
  rw [hl, coverFlow_deck, ← Flow.map_add, add_comm T s, Flow.map_add, hc, coverFlow_deck]
  abel

/-- Different word-family indices give different unmarked streamlines,
even when their physical closing times differ. -/
theorem distinct_orbits {p q : ℕ} {x y : Space} {T U : ℝ}
    (hT : 0 < T) (hU : 0 < U)
    (hx : coverFlow T x = x + deck (winding p))
    (hy : coverFlow U y = y + deck (winding q))
    (hs : ∃ s : ℝ, torusFlow s (project x) = project y) : p = q := by
  obtain ⟨s, hs⟩ := hs
  have hxy := displacement_along_orbit hx hs
  have hratio (i : Fin 3) : deck (winding p) i / T = deck (winding q) i / U :=
    tendsto_nhds_unique (CoverDrift.average_velocity (ne_of_gt hT) hxy i)
      (CoverDrift.average_velocity (ne_of_gt hU) hy i)
  have h0 := (div_eq_div_iff (ne_of_gt hT) (ne_of_gt hU)).mp (hratio 0)
  have h2 := (div_eq_div_iff (ne_of_gt hT) (ne_of_gt hU)).mp (hratio 2)
  simp only [deck, winding] at h0 h2
  have ha : Geometry.loopA (2 : Fin 3) = 1 := by decide
  have hb : Geometry.loopB (2 : Fin 3) = 8 := by decide
  rw [ha, hb] at h2
  simp only [Geometry.loopA_eq, Geometry.loopB_eq, Matrix.cons_val_zero] at h0
  norm_num at h0 h2
  have he0 : (-(p : ℝ) - 6) * U = (-(q : ℝ) - 6) * T := by
    nlinarith [Real.pi_pos]
  have he2 : ((p : ℝ) + 8) * U = ((q : ℝ) + 8) * T := by
    nlinarith [Real.pi_pos]
  have hTU : T = U := by linarith
  rw [hTU] at he2
  have hpq : (p : ℝ) = q := by nlinarith
  exact_mod_cast hpq

/-- A countable family with pairwise disjoint physical flow orbits. -/
theorem exists_infinite_periodic_family :
    ∃ (x : ℕ → Torus) (T : ℕ → ℝ),
      (∀ p, 0 < T p ∧ torusFlow (T p) (x p) = x p ∧
        ∃ t : ℝ, torusFlow t (x p) ≠ x p) ∧
      (∀ p q, (∃ s : ℝ, torusFlow s (x p) = x q) → p = q) := by
  choose x T hT hc ht hnonstat using exists_periodic
  exact ⟨fun p => project (x p), T, fun p => ⟨hT p, ht p, hnonstat p⟩,
    fun p q hs => distinct_orbits (hT p) (hT q) (hc p) (hc q) hs⟩

end ABCFlow.DistinctStreamlines
