/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExponentialStreamlines

/-! The counted periodic words belong to the manuscript's full physical
section invariant set, and its actual return homeomorphism closes after n
returns. This connects the flow-count family to the specified section map. -/
set_option autoImplicit false
namespace ABCFlow.PeriodicWordCounting
open Set Fin.NatCast
variable {n : ℕ} [NeZero n]

theorem Realization.point_mem_full_invariantSet {w : Word n}
    (r : Realization w) (j : Fin n) :
    r.point j ∈ FullSectionFactor.invariantSet certifiedLegData := by
  apply (FullSectionFactor.mem_invariantSet_iff _ _).mpr
  refine ⟨fun k : ℤ => r.point ((k • (1 : Fin n)) + j), by simp, ?_⟩
  intro k
  refine ⟨w.val ((k • (1 : Fin n)) + j), r.mem _, ?_, r.time ((k • (1 : Fin n)) + j), r.first _, ?_⟩
  · have h := r.mem (((k • (1 : Fin n)) + j) + 1)
    rw [w.property] at ⊢
    simpa only [add_zsmul, one_zsmul, add_assoc, add_comm, add_left_comm] using h
  · simpa only [add_zsmul, one_zsmul, add_assoc, add_comm, add_left_comm] using
      r.next ((k • (1 : Fin n)) + j)

noncomputable def Realization.fullPoint {w : Word n} (r : Realization w) (j : Fin n) :
    FullSectionFactor.invariantSet certifiedLegData :=
  ⟨r.point j, r.point_mem_full_invariantSet j⟩

theorem Realization.return_fullPoint {w : Word n} (r : Realization w) (j : Fin n) :
    FullSectionFactor.returnMap certifiedLegData (r.fullPoint j) = r.fullPoint (j + 1) := by
  apply Subtype.ext
  rw [← FullSectionFactor.returnMap_eq_flow]
  have ht := (FullSectionFactor.return_firstReturn certifiedLegData (r.fullPoint j)).time_unique
    (r.first j)
  rw [ht]
  exact r.next j

theorem Realization.iterate_return_fullPoint {w : Word n} (r : Realization w) (k : ℕ)
    (j : Fin n) :
    (FullSectionFactor.returnMap certifiedLegData)^[k] (r.fullPoint j) =
      r.fullPoint (j + (k : Fin n)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, r.return_fullPoint]
    congr 1
    push_cast
    abel

theorem Realization.return_periodic {w : Word n} (r : Realization w) :
    (FullSectionFactor.returnMap certifiedLegData)^[n] (r.fullPoint 0) = r.fullPoint 0 := by
  simpa using r.iterate_return_fullPoint n 0

/-- Each counted physical orbit contains a periodic point of the exact
full-section map specified in the paper. -/
theorem streamline_has_full_return_period (w : Word n) :
    ∃ x : FullSectionFactor.invariantSet certifiedLegData,
      (FullSectionFactor.returnMap certifiedLegData)^[n] x = x ∧
      streamline w = physicalOrbit x :=
  ⟨(realize w).fullPoint 0, (realize w).return_periodic, rfl⟩

end ABCFlow.PeriodicWordCounting
