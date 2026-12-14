/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PlanarCrossing
import ABCFlow.SpernerKuhn
import ABCFlow.SectionLegData

/-!
# The planar loop theorem

The closed-chain theorem of Section 3.3.2 of the paper: every closed admissible
chain of planar covering relations carries a point whose forward images realise the
prescribed itinerary and return to their start.

Section 3.3.2 derives this from the Poincaré–Miranda theorem on the cube
`[-1,1]^{2k}`; see W. Kulpa, *The Poincaré–Miranda theorem*, Amer. Math.
Monthly **104** (1997), no. 6, 545–550. Everything the argument adds to that
theorem is proved here without hypotheses: the per-direction sign-reversal
corollary, the assignment of the `2k` functions to the `2k` coordinate
directions, all four face-sign computations, the case of negatively oriented
legs, and the case `k = 1`.

Poincaré–Miranda itself is not in Mathlib, so it is built here rather
than cited: `ABCFlow/PoincareMiranda.lean` reduces it to the cubical Sperner
lemma and `ABCFlow/SpernerKuhn.lean` proves that by door counting over the Kuhn
triangulation. The closed-chain theorem `Loop.exists_periodic` below is therefore
unconditional.
-/

set_option autoImplicit false

namespace ABCFlow.PlanarLoop

open Set

/-- A closed admissible chain of `k` planar covering relations. The index is
`Fin k`, whose addition is cyclic, so `x (j + 1)` at `j = k - 1` is `x 0`: the
closing condition `x_k = x_0` of the closed-chain theorem is built into the indexing. -/
structure Loop (k : ℕ) where
  map : Fin k → Plane → Plane
  covers : ∀ j, PlanarCrossing.Covers (map j)

namespace Loop

variable {k : ℕ} (L : Loop k)

open scoped Classical in
/-- The orientation `σ_j ∈ {+1, -1}` recorded by leg `j`'s covering relation. -/
noncomputable def orient (j : Fin k) : ℝ :=
  if ∀ x ∈ HSet.square, (x 0 = -1 → L.map j x 0 < -1) ∧ (x 0 = 1 → 1 < L.map j x 0)
    then 1 else -1

theorem orient_cases (j : Fin k) : L.orient j = 1 ∨ L.orient j = -1 := by
  unfold orient
  by_cases hc : ∀ x ∈ HSet.square, (x 0 = -1 → L.map j x 0 < -1) ∧ (x 0 = 1 → 1 < L.map j x 0)
  · exact Or.inl (if_pos hc)
  · exact Or.inr (if_neg hc)

/-- The exit-face condition of a covering relation on the lower exit face, in
signed form. -/
theorem exit_low (j : Fin k) {x : Plane} (hx : x ∈ HSet.square) (h : x 0 = -1) :
    L.orient j * L.map j x 0 < -1 := by
  unfold orient
  by_cases hc : ∀ x ∈ HSet.square, (x 0 = -1 → L.map j x 0 < -1) ∧ (x 0 = 1 → 1 < L.map j x 0)
  · rw [if_pos hc, one_mul]
    exact (hc x hx).1 h
  · rw [if_neg hc]
    rcases (L.covers j).2.2 with hpos | hneg
    · exact absurd hpos hc
    · have := (hneg x hx).1 h
      linarith

/-- The exit-face condition of a covering relation on the upper exit face, in
signed form. -/
theorem exit_high (j : Fin k) {x : Plane} (hx : x ∈ HSet.square) (h : x 0 = 1) :
    1 < L.orient j * L.map j x 0 := by
  unfold orient
  by_cases hc : ∀ x ∈ HSet.square, (x 0 = -1 → L.map j x 0 < -1) ∧ (x 0 = 1 → 1 < L.map j x 0)
  · rw [if_pos hc, one_mul]
    exact (hc x hx).2 h
  · rw [if_neg hc]
    rcases (L.covers j).2.2 with hpos | hneg
    · exact absurd hpos hc
    · have := (hneg x hx).2 h
      linarith

theorem fin_two_eq_one {m : Fin 2} (h : m ≠ 0) : m = 1 := by
  fin_cases m
  · exact absurd rfl h
  · rfl

/-- The point of `N_j` read off the `2k` cube coordinates. -/
def point (y : Fin k × Fin 2 → ℝ) (j : Fin k) : Plane := fun i => y (j, i)

theorem point_mem {y : Fin k × Fin 2 → ℝ} (hy : y ∈ cube (Fin k × Fin 2)) (j : Fin k) :
    point y j ∈ HSet.square :=
  ⟨fun i => (mem_cube.mp hy (j, i)).1, fun i => (mem_cube.mp hy (j, i)).2⟩

theorem point_continuous (j : Fin k) : Continuous fun y : Fin k × Fin 2 → ℝ => point y j :=
  continuous_pi fun _ => continuous_apply _

theorem leg_continuousOn (j : Fin k) :
    ContinuousOn (fun y : Fin k × Fin 2 → ℝ => L.map j (point y j)) (cube (Fin k × Fin 2)) :=
  (L.covers j).1.comp (point_continuous j).continuousOn fun _ hy => point_mem hy j

/-- Reversed on every entry direction, and on the exit direction of a leg whose
orientation is `-1`: the sign pattern used in Section 3.3.2 of the paper. -/
noncomputable def loopSign (p : Fin k × Fin 2) : ℝ :=
  if p.2 = 0 then L.orient p.1 else -1

theorem loopSign_exit (j : Fin k) : L.loopSign (j, 0) = L.orient j := if_pos rfl

theorem loopSign_entry (j : Fin k) : L.loopSign (j, 1) = -1 := by simp [loopSign]

theorem loopSign_cases (p : Fin k × Fin 2) : L.loopSign p = 1 ∨ L.loopSign p = -1 := by
  unfold loopSign
  by_cases hp : p.2 = 0
  · rw [if_pos hp]; exact L.orient_cases p.1
  · rw [if_neg hp]; exact Or.inr rfl

variable [NeZero k]

/-- The `2k` functions of Section 3.3.2 of the paper. Direction `(j, 0)` — the exit
coordinate `s_j` — carries `F^{(j)} = g^s_j(s_j,t_j) - s_{j+1}`, and direction
`(j, 1)` — the entry coordinate `t_j` — carries
`G^{(j-1)} = g^t_{j-1}(s_{j-1},t_{j-1}) - t_j`. Both assignments run over all
residues, so each of the `2k` directions carries exactly one function. -/
noncomputable def loopFun (y : Fin k × Fin 2 → ℝ) (p : Fin k × Fin 2) : ℝ :=
  if p.2 = 0 then L.map p.1 (point y p.1) 0 - y (p.1 + 1, 0)
  else L.map (p.1 - 1) (point y (p.1 - 1)) 1 - y (p.1, 1)

theorem loopFun_exit (y : Fin k × Fin 2 → ℝ) (j : Fin k) :
    L.loopFun y (j, 0) = L.map j (point y j) 0 - y (j + 1, 0) := if_pos rfl

theorem loopFun_entry (y : Fin k × Fin 2 → ℝ) (j : Fin k) :
    L.loopFun y (j, 1) = L.map (j - 1) (point y (j - 1)) 1 - y (j, 1) := by
  simp [loopFun]

theorem loopFun_continuousOn : ContinuousOn L.loopFun (cube (Fin k × Fin 2)) := by
  refine continuousOn_pi.mpr fun p => ?_
  by_cases hp : p.2 = 0
  · simp only [loopFun, if_pos hp]
    exact ((continuous_apply (0 : Fin 2)).comp_continuousOn (L.leg_continuousOn p.1)).sub
      (continuous_apply (p.1 + 1, (0 : Fin 2))).continuousOn
  · simp only [loopFun, if_neg hp]
    exact ((continuous_apply (1 : Fin 2)).comp_continuousOn (L.leg_continuousOn (p.1 - 1))).sub
      (continuous_apply (p.1, (1 : Fin 2))).continuousOn

theorem loopFun_low (p : Fin k × Fin 2) (y : Fin k × Fin 2 → ℝ)
    (hy : y ∈ cube (Fin k × Fin 2)) (hlo : y p = -1) :
    L.loopSign p * L.loopFun y p ≤ 0 := by
  obtain ⟨j, m⟩ := p
  by_cases hm : m = 0
  · subst hm
    rw [loopSign_exit, loopFun_exit]
    have hex := L.exit_low j (point_mem hy j) (show point y j 0 = -1 from hlo)
    have hb1 : -1 ≤ y (j + 1, (0 : Fin 2)) := (mem_cube.mp hy (j + 1, 0)).1
    have hb2 : y (j + 1, (0 : Fin 2)) ≤ 1 := (mem_cube.mp hy (j + 1, 0)).2
    rcases L.orient_cases j with ho | ho <;> rw [ho] at hex ⊢ <;> nlinarith
  · rw [fin_two_eq_one hm] at hlo ⊢
    rw [loopSign_entry, loopFun_entry]
    have hen := ((L.covers (j - 1)).2.1 _ (point_mem hy (j - 1))).1
    nlinarith [hlo, hen]

theorem loopFun_high (p : Fin k × Fin 2) (y : Fin k × Fin 2 → ℝ)
    (hy : y ∈ cube (Fin k × Fin 2)) (hhi : y p = 1) :
    0 ≤ L.loopSign p * L.loopFun y p := by
  obtain ⟨j, m⟩ := p
  by_cases hm : m = 0
  · subst hm
    rw [loopSign_exit, loopFun_exit]
    have hex := L.exit_high j (point_mem hy j) (show point y j 0 = 1 from hhi)
    have hb1 : -1 ≤ y (j + 1, (0 : Fin 2)) := (mem_cube.mp hy (j + 1, 0)).1
    have hb2 : y (j + 1, (0 : Fin 2)) ≤ 1 := (mem_cube.mp hy (j + 1, 0)).2
    rcases L.orient_cases j with ho | ho <;> rw [ho] at hex ⊢ <;> nlinarith
  · rw [fin_two_eq_one hm] at hhi ⊢
    rw [loopSign_entry, loopFun_entry]
    have hen := ((L.covers (j - 1)).2.1 _ (point_mem hy (j - 1))).2
    nlinarith [hhi, hen]

/-- **The closed-chain theorem** (Section 3.3.2 of the paper). Every closed admissible
chain of planar covering relations carries a point whose forward images realise
the prescribed itinerary and close up: `x_k = x_0` is the cyclic wrap of `Fin k`.
Unconditional: the Poincaré–Miranda input is `poincareMiranda_prod`, proved here
from Sperner's lemma. -/
theorem exists_periodic :
    ∃ x : Fin k → Plane, (∀ j, x j ∈ HSet.square) ∧ ∀ j, L.map j (x j) = x (j + 1) := by
  obtain ⟨y, hy, hzero⟩ := exists_zero_of_signs (poincareMiranda_prod k) L.loopSign
    L.loopSign_cases L.loopFun
    L.loopFun_continuousOn (fun p y hy hlo => L.loopFun_low p y hy hlo)
    (fun p y hy hhi => L.loopFun_high p y hy hhi)
  refine ⟨point y, fun j => point_mem hy j, fun j => ?_⟩
  have hs := hzero (j, 0)
  have ht := hzero (j + 1, 1)
  rw [loopFun_exit] at hs
  rw [loopFun_entry, add_sub_cancel_right] at ht
  funext i
  by_cases hi : i = 0
  · subst hi
    show L.map j (point y j) 0 = point y (j + 1) 0
    simp only [point]
    linarith
  · rw [fin_two_eq_one hi]
    show L.map j (point y j) 1 = point y (j + 1) 1
    simp only [point]
    linarith

/-- **The case k = 1**: the self-loop case is a fixed point. -/
theorem exists_fixed (f : Plane → Plane) (hf : PlanarCrossing.Covers f) :
    ∃ x ∈ HSet.square, f x = x := by
  obtain ⟨x, hmem, hstep⟩ := Loop.exists_periodic (⟨fun _ => f, fun _ => hf⟩ : Loop 1)
  exact ⟨x 0, hmem 0, by simpa using hstep 0⟩

end Loop
end ABCFlow.PlanarLoop

namespace ABCFlow

/-- Every closed word in the frozen nine-leg transition graph carries a planar
periodic point of the composed leg maps, with the prescribed itinerary. This is
the closed-chain theorem applied to the certified legs; it is used in place of
[ZG04, Thm 9] (Zgliczyński–Gidea, *Covering relations for multidimensional
dynamical systems I*, J. Differential Equations 202 (2004), 32–58). -/
theorem SectionLegData.exists_periodic_word {k : ℕ} [NeZero k] (L : SectionLegData)
    (w : Fin k → Fin 9) :
    ∃ x : Fin k → Plane, (∀ j, x j ∈ HSet.square) ∧ ∀ j, L.map (w j) (x j) = x (j + 1) :=
  PlanarLoop.Loop.exists_periodic ⟨fun j => L.map (w j), fun j => L.covers (w j)⟩

end ABCFlow
