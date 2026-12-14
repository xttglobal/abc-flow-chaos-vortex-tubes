/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventLegData
import ABCFlow.PlanarLoop
import ABCFlow.RotationVector
import ABCFlow.ABCGoal

/-! Actual universal-cover displacement of a certified closed leg word.
The identities are derived from the event-window coordinate inverse, rather
than assumed from the winding table. -/
set_option autoImplicit false
namespace ABCFlow
open Set Fin.NatCast

theorem SectionLegWindow.map_eq_coverFlow {e : Fin 9}
    (B : SectionLegWindow e) (u : HSet.square) :
    coverFlow (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u) =
      (Geometry.rectangles (Geometry.target e)).chart (B.map u) + deck B.offset := by
  have hz : B.point u 2 = sectionLevel (B.offset 2) :=
    (B.window.hitPoint_level (B.input u)).trans B.level_eq
  have hy : (B.point u - deck B.offset) 2 = Real.pi := by
    change B.point u 2 - (B.offset 2 : ℝ) * (2 * Real.pi) = Real.pi
    rw [hz, sectionLevel]
    ring
  rw [B.map_on_square]
  change B.point u = (Geometry.rectangles (Geometry.target e)).chart
    ((Geometry.rectangles (Geometry.target e)).coordinates (B.point u - deck B.offset)) +
      deck B.offset
  rw [(Geometry.rectangles (Geometry.target e)).chart_coordinates_of_level
    (Geometry.rectangles_nondegenerate _) _ hy, sub_add_cancel]

theorem deck_add_vectors (a b : Fin 3 → ℤ) : deck (a + b) = deck a + deck b := by
  ext i
  simp only [deck, Pi.add_apply, Int.cast_add, add_mul]

/-- Concatenate physical cover-flow segments and their actual deck shifts. -/
theorem coverFlow_sum_offsets (x : ℕ → Space) (τ : ℕ → ℝ)
    (k : ℕ → Fin 3 → ℤ)
    (hstep : ∀ i, coverFlow (τ i) (x i) = x (i + 1) + deck (k i)) (n : ℕ) :
    coverFlow (∑ i ∈ Finset.range n, τ i) (x 0) =
      x n + deck (∑ i ∈ Finset.range n, k i) := by
  induction n with
  | zero =>
    simp only [Finset.range_zero, Finset.sum_empty, Flow.map_zero]
    have hz : deck (0 : Fin 3 → ℤ) = 0 := by ext i; simp [deck]
    simp only [hz, add_zero, id_eq]
  | succ n ih =>
    rw [Finset.sum_range_succ, add_comm _ (τ n), Flow.map_add, ih,
      coverFlow_deck, hstep n, Finset.sum_range_succ, deck_add_vectors]
    abel

/-- Every nonempty closed certified word has its stated physical deck sum,
with positive closing time and each segment in its declared time bracket. -/
theorem exists_lifted_periodic_word (B : ∀ e, SectionLegWindow e)
    (hB : ∀ e, (B e).CoveringBounds) {n : ℕ} [NeZero n]
    (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))) :
    ∃ (u : Fin n → HSet.square) (τ : Fin n → ℝ),
      (∀ j, τ j = (B (w j)).time (u j)) ∧
      (∀ j, τ j ∈ Icc (Geometry.lowerTime (w j)) (Geometry.upperTime (w j))) ∧
      (∀ j, coverFlow (τ j) ((Geometry.rectangles (Geometry.source (w j))).chart (u j)) =
        (Geometry.rectangles (Geometry.source (w (j + 1)))).chart (u (j + 1)) +
          deck (B (w j)).offset) ∧
      0 < (∑ i ∈ Finset.range n, τ (i : Fin n)) ∧
      coverFlow (∑ i ∈ Finset.range n, τ (i : Fin n))
        ((Geometry.rectangles (Geometry.source (w 0))).chart (u 0)) =
        (Geometry.rectangles (Geometry.source (w 0))).chart (u 0) +
          deck (∑ i ∈ Finset.range n, (B (w (i : Fin n))).offset) := by
  let L := sectionLegDataOfWindows B hB
  obtain ⟨v, hv, hmap⟩ := L.exists_periodic_word w
  let u : Fin n → HSet.square := fun j => ⟨v j, hv j⟩
  let τ : Fin n → ℝ := fun j => (B (w j)).time (u j)
  have hstep (j : Fin n) :
      coverFlow (τ j) ((Geometry.rectangles (Geometry.source (w j))).chart (u j)) =
        (Geometry.rectangles (Geometry.source (w (j + 1)))).chart (u (j + 1)) +
          deck (B (w j)).offset := by
    have hm : (B (w j)).map (u j) = (u (j + 1) : Plane) := hmap j
    rw [SectionLegWindow.map_eq_coverFlow, hm, hw j]
  refine ⟨u, τ, (fun _ => rfl), (fun j => (B (w j)).time_bounds (u j)), hstep, ?_, ?_⟩
  · apply Finset.sum_pos
    · intro i _
      exact ((B (w (i : Fin n))).firstReturn (u (i : Fin n))).1
    · exact ⟨0, Finset.mem_range.mpr (NeZero.pos n)⟩
  · have h := coverFlow_sum_offsets
      (fun i => (Geometry.rectangles (Geometry.source (w (i : Fin n)))).chart (u (i : Fin n)))
      (fun i => τ (i : Fin n)) (fun i => (B (w (i : Fin n))).offset)
      (fun i => by simpa using hstep (i : Fin n)) n
    simpa using h

/-- The lattice table is the offset of each actual frozen event map. This
identifies numerical geometry with the flow identity, not just with a second
copy of the integer table. -/
theorem legWindows_offset (e : Fin 9) :
    (legWindows e).offset = Geometry.deckOffset e := by
  fin_cases e <;> rfl

/-- Unconditional realization by the actual ABC flow of every nonempty
closed admissible word. The time is the sum of the certified physical flight
times, and the lift displacement is the recorded lattice sum. -/
theorem exists_certified_lifted_periodic_word {n : ℕ} [NeZero n]
    (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))) :
    ∃ (u : Fin n → HSet.square) (τ : Fin n → ℝ),
      (∀ j, τ j = (legWindows (w j)).time (u j)) ∧
      (∀ j, τ j ∈ Icc (Geometry.lowerTime (w j)) (Geometry.upperTime (w j))) ∧
      (∀ j, coverFlow (τ j) ((Geometry.rectangles (Geometry.source (w j))).chart (u j)) =
        (Geometry.rectangles (Geometry.source (w (j + 1)))).chart (u (j + 1)) +
          deck (Geometry.deckOffset (w j))) ∧
      0 < (∑ i ∈ Finset.range n, τ (i : Fin n)) ∧
      coverFlow (∑ i ∈ Finset.range n, τ (i : Fin n))
        ((Geometry.rectangles (Geometry.source (w 0))).chart (u 0)) =
        (Geometry.rectangles (Geometry.source (w 0))).chart (u 0) +
          deck (∑ i ∈ Finset.range n, Geometry.deckOffset (w (i : Fin n))) := by
  simpa only [legWindows_offset] using
    exists_lifted_periodic_word legWindows legWindows_coveringBounds w hw

theorem word_offset_vertical {n : ℕ} [NeZero n] (w : Fin n → Fin 9) :
    (∑ i ∈ Finset.range n, Geometry.deckOffset (w (i : Fin n))) 2 = (n : ℤ) := by
  have hv (e : Fin 9) : Geometry.deckOffset e 2 = 1 := by
    fin_cases e <;> rfl
  simp only [Finset.sum_apply, hv, Finset.sum_const, Finset.card_range,
    nsmul_eq_mul, mul_one]

/-- A physical torus closing time with its actual nonzero lifted displacement.
This corollary excludes closure at this time only; the stronger exclusion of
every nonzero cover period is the separate `CoverDrift.no_cover_period`
consumer. No minimal-period or injective-word assertion is made here. -/
theorem exists_certified_torus_closing_lift {n : ℕ} [NeZero n]
    (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))) :
    ∃ (x : Space) (T : ℝ),
      project x ∈ (Geometry.rectangles (Geometry.source (w 0))).carrier ∧
      0 < T ∧
      (∑ i ∈ Finset.range n, Geometry.lowerTime (w (i : Fin n))) ≤ T ∧
      T ≤ (∑ i ∈ Finset.range n, Geometry.upperTime (w (i : Fin n))) ∧
      coverFlow T x = x +
        deck (∑ i ∈ Finset.range n, Geometry.deckOffset (w (i : Fin n))) ∧
      torusFlow T (project x) = project x ∧ coverFlow T x ≠ x := by
  obtain ⟨u, τ, _, hbounds, _, hpos, hclose⟩ :=
    exists_certified_lifted_periodic_word w hw
  let x := (Geometry.rectangles (Geometry.source (w 0))).chart (u 0)
  let T := ∑ i ∈ Finset.range n, τ (i : Fin n)
  have hk : (∑ i ∈ Finset.range n, Geometry.deckOffset (w (i : Fin n))) ≠ 0 := by
    intro hz
    have h := congrFun hz 2
    rw [word_offset_vertical] at h
    have : (n : ℤ) = 0 := h
    exact NeZero.ne n (by exact_mod_cast this)
  refine ⟨x, T, rectanglePoint_mem _ (u 0).property, hpos, ?_, ?_, hclose, ?_, ?_⟩
  · exact Finset.sum_le_sum fun i _ => (hbounds (i : Fin n)).1
  · exact Finset.sum_le_sum fun i _ => (hbounds (i : Fin n)).2
  · rw [torusFlow_project, hclose, project_deck]
  · exact Geometry.cover_not_periodic hclose hk

end ABCFlow

