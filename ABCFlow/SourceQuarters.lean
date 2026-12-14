/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleSources

/-! Cell indices of a source grid with a single exit column, used by the long-leg
traces that split their source rectangle into closed entry cells. -/

set_option autoImplicit false

namespace ABCFlow.SourceGrid

/-- The cell index of a grid whose exit direction has a single column. -/
def quarterIndex (N : ℕ) (b : Fin N) : Index ![1, N]
  | ⟨0, _⟩ => ⟨0, Nat.one_pos⟩
  | ⟨1, _⟩ => b

theorem exists_quarterIndex {N : ℕ} (k : Index ![1, N]) : ∃ b : Fin N, k = quarterIndex N b := by
  refine ⟨k 1, ?_⟩
  funext j
  match j with
  | ⟨0, h⟩ =>
    refine Fin.ext ?_
    have hk := (k ⟨0, h⟩).isLt
    change (k ⟨0, h⟩).val < 1 at hk
    change (k ⟨0, h⟩).val = 0
    omega
  | ⟨1, _⟩ => rfl

end ABCFlow.SourceGrid
