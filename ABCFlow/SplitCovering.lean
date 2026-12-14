/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TiltedEventCell

/-!
# Split covering families

`EventImage.coveringBounds` needs one certificate for every cell of a single
uniform grid. That is wasteful: the entry inequality of
`SectionLegWindow.CoveringBounds` constrains every point of the source square,
but its exit inequalities only constrain the two closed exit faces `u 0 = ±1`.

This module separates the two obligations. A coarse grid `n` carries the entry
bound on all of its cells, and the two boundary columns of an independent, much
finer grid `m` carry the exit bounds. Only `2 * m 1` extra cells are needed
instead of `m 0 * m 1`, so the exit column may be made as thin as required
without any cost in the number of certificates.

No new numerical content is introduced: per-cell soundness is the existing
`EventImage.Certificate.sound`, and both families enclose the same actual
event map of the same `SectionLegWindow`.
-/

set_option autoImplicit false

namespace ABCFlow.EventImage

open Set

/-- The first cell index of a nonempty finite direction. -/
def firstIndex {N : ℕ} (h : 0 < N) : Fin N := ⟨0, h⟩

/-- The last cell index of a nonempty finite direction. -/
def lastIndex {N : ℕ} (h : 0 < N) : Fin N := ⟨N - 1, Nat.sub_lt h one_pos⟩

/-- The two-dimensional cell index with the given exit and entry components. -/
def faceIndex {m : Fin 2 → ℕ} (a : Fin (m 0)) (b : Fin (m 1)) : SourceGrid.Index m := fun j =>
  Fin.cases (motive := fun j : Fin 2 => Fin (m j)) a
    (fun i => Fin.cases (motive := fun i : Fin 1 => Fin (m i.succ)) b (fun i => i.elim0) i) j

theorem faceIndex_self {m : Fin 2 → ℕ} (k : SourceGrid.Index m) : faceIndex (k 0) (k 1) = k := by
  funext j
  fin_cases j <;> rfl

/-- A grid with a single exit column is indexed by its entry component alone. -/
theorem exists_face_of_single {m : Fin 2 → ℕ} (h1 : m 0 = 1) (k : SourceGrid.Index m) :
    ∃ b : Fin (m 1), k = faceIndex (firstIndex (by omega : 0 < m 0)) b := by
  refine ⟨k 1, ?_⟩
  conv_lhs => rw [← faceIndex_self k]
  congr 1
  refine Fin.ext ?_
  have hk := (k 0).isLt
  simp only [firstIndex]
  omega

/-- The entry obligation of `CoveringBounds`, on every cell of the coarse grid. -/
def EntryValid (n : Fin 2 → ℕ) (c : SourceGrid.Index n → Certificate) : Prop :=
  ∀ k, -1 < ((c k).image 1).lo ∧ ((c k).image 1).hi < 1

instance (n : Fin 2 → ℕ) (c : SourceGrid.Index n → Certificate) : Decidable (EntryValid n c) := by
  unfold EntryValid
  infer_instance

def entryCheck (n : Fin 2 → ℕ) (c : SourceGrid.Index n → Certificate) : Bool :=
  decide (EntryValid n c)

/-- The exit obligations of `CoveringBounds`, on the two boundary columns of the fine grid. -/
def ExitValid (e : Fin 9) (m : Fin 2 → ℕ) (dl dr : Fin (m 1) → Certificate) : Prop :=
  ∀ b, (signedImage e (dl b)).hi < -1 ∧ 1 < (signedImage e (dr b)).lo

instance (e : Fin 9) (m : Fin 2 → ℕ) (dl dr : Fin (m 1) → Certificate) :
    Decidable (ExitValid e m dl dr) := by
  unfold ExitValid
  infer_instance

def exitCheck (e : Fin 9) (m : Fin 2 → ℕ) (dl dr : Fin (m 1) → Certificate) : Bool :=
  decide (ExitValid e m dl dr)

theorem coveringBounds_split {e : Fin 9} (B : SectionLegWindow e)
    {n m : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (hm : ∀ j, 0 < m j)
    (c : SourceGrid.Index n → Certificate) (dl dr : Fin (m 1) → Certificate)
    (hcheck : ∀ k, (c k).check n = true) (hE : ∀ k, (c k).Encloses B n k)
    (hentry : entryCheck n c = true)
    (hlcheck : ∀ b, (dl b).check m = true)
    (hlE : ∀ b, (dl b).Encloses B m (faceIndex (firstIndex (hm 0)) b))
    (hrcheck : ∀ b, (dr b).check m = true)
    (hrE : ∀ b, (dr b).Encloses B m (faceIndex (lastIndex (hm 0)) b))
    (hexit : exitCheck e m dl dr = true) : B.CoveringBounds := by
  have hev : EntryValid n c := of_decide_eq_true hentry
  have hxv : ExitValid e m dl dr := of_decide_eq_true hexit
  constructor
  · intro u
    obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn u.property
    have hh := (c k).sound hn (hcheck k) B k (hE k) hk 1
    rw [B.map_on_square] at hh
    have hl : (-1 : ℝ) < ((c k).image 1).lo := by exact_mod_cast (hev k).1
    have hr : (((c k).image 1).hi : ℝ) < 1 := by exact_mod_cast (hev k).2
    exact ⟨hl.trans_le hh.1, hh.2.trans_lt hr⟩
  · intro u
    constructor
    · intro hu
      obtain ⟨k, hk⟩ := SourceGrid.exists_cell hm u.property
      have hk0 : k 0 = firstIndex (hm 0) :=
        Fin.ext (SourceGrid.left_index_of_mem (hm 0) (hu ▸ hk 0))
      have hk' : (u : Plane) ∈ SourceGrid.cell m (faceIndex (firstIndex (hm 0)) (k 1)) := by
        rw [← hk0, faceIndex_self]
        exact hk
      have hh := (dl (k 1)).sound hm (hlcheck (k 1)) B _ (hlE (k 1)) hk' 0
      rw [B.map_on_square] at hh
      have hsigned : (Geometry.orientation e : ℝ) * B.rawMap u 0 ∈ signedImage e (dl (k 1)) := by
        simpa only [signedImage, Rat.cast_intCast] using!
          RationalInterval.mul_mem (RationalInterval.mem_point (Geometry.orientation e : ℚ)) hh
      have hhi : ((signedImage e (dl (k 1))).hi : ℝ) < -1 := by exact_mod_cast (hxv (k 1)).1
      exact hsigned.2.trans_lt hhi
    · intro hu
      obtain ⟨k, hk⟩ := SourceGrid.exists_cell hm u.property
      have hk0 : k 0 = lastIndex (hm 0) := by
        refine Fin.ext ?_
        have h := SourceGrid.right_index_of_mem (hm 0) (hu ▸ hk 0)
        change (k 0).val = m 0 - 1
        omega
      have hk' : (u : Plane) ∈ SourceGrid.cell m (faceIndex (lastIndex (hm 0)) (k 1)) := by
        rw [← hk0, faceIndex_self]
        exact hk
      have hh := (dr (k 1)).sound hm (hrcheck (k 1)) B _ (hrE (k 1)) hk' 0
      rw [B.map_on_square] at hh
      have hsigned : (Geometry.orientation e : ℝ) * B.rawMap u 0 ∈ signedImage e (dr (k 1)) := by
        simpa only [signedImage, Rat.cast_intCast] using!
          RationalInterval.mul_mem (RationalInterval.mem_point (Geometry.orientation e : ℚ)) hh
      have hlo : (1 : ℝ) < (signedImage e (dr (k 1))).lo := by exact_mod_cast (hxv (k 1)).2
      exact hlo.trans_le hsigned.1

end ABCFlow.EventImage

namespace ABCFlow.TiltedEventCell

theorem coveringBounds_split {e : Fin 9} (B : SectionLegWindow e)
    {n m : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (hm : ∀ j, 0 < m j)
    (c : SourceGrid.Index n → Certificate) (dl dr : Fin (m 1) → Certificate)
    (hcheck : ∀ k, (c k).data.check n = true) (hE : ∀ k, (c k).Encloses B n k)
    (hentry : EventImage.entryCheck n (fun k => (c k).data.result) = true)
    (hlcheck : ∀ b, (dl b).data.check m = true)
    (hlE : ∀ b, (dl b).Encloses B m
      (EventImage.faceIndex (EventImage.firstIndex (hm 0)) b))
    (hrcheck : ∀ b, (dr b).data.check m = true)
    (hrE : ∀ b, (dr b).Encloses B m
      (EventImage.faceIndex (EventImage.lastIndex (hm 0)) b))
    (hexit : EventImage.exitCheck e m (fun b => (dl b).data.result)
      (fun b => (dr b).data.result) = true) : B.CoveringBounds :=
  EventImage.coveringBounds_split B hn hm (fun k => (c k).data.result)
    (fun b => (dl b).data.result) (fun b => (dr b).data.result)
    (fun k => (c k).data.result_check (hcheck k))
    (fun k => (c k).result_encloses hn (hcheck k) B k (hE k)) hentry
    (fun b => (dl b).data.result_check (hlcheck b))
    (fun b => (dl b).result_encloses hm (hlcheck b) B _ (hlE b))
    (fun b => (dr b).data.result_check (hrcheck b))
    (fun b => (dr b).result_encloses hm (hrcheck b) B _ (hrE b)) hexit

end ABCFlow.TiltedEventCell
