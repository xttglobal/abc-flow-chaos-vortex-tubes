/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledFrameJetTables

/-! Exact finite caches of integer jet tables.
A checked finite prefix and a proved zero tail give equality of total tables.
Frame combinations and transported pairs preserve the zero-tail property.
No recurrence gate, numerical instance, or approximation is introduced here. -/
set_option autoImplicit false

namespace ABCFlow.ScaledJetTableCache
open ScaledJetChecker

def ZeroFrom (N : ℕ) (T : Table) : Prop :=
  ∀ n, N ≤ n → ∀ i, T n i = ScaledInterval.point 0

theorem arrayTable_zero (A : Array Box) {n : ℕ}
    (hn : A.size ≤ n) (i : Fin 3) :
    arrayTable A n i = ScaledInterval.point 0 := by
  simp [arrayTable, Array.getElem?_eq_none hn, ScaledInterval.point]

theorem arrayTable_zeroFrom (A : Array Box) (N : ℕ) (hN : A.size ≤ N) :
    ZeroFrom N (arrayTable A) := by
  intro n hn i
  exact arrayTable_zero A (hN.trans hn) i

theorem arrayTable_eq_of_prefix_of_zero (A : Array Box) (T : Table)
    (hhead : ∀ n : Fin A.size, ∀ i : Fin 3,
      arrayTable A n i = T n i)
    (htail : ZeroFrom A.size T) :
    arrayTable A = T := by
  funext n i
  by_cases hn : n < A.size
  · exact hhead ⟨n, hn⟩ i
  · have hle : A.size ≤ n := Nat.le_of_not_gt hn
    exact (arrayTable_zero A hle i).trans (htail n hle i).symm

theorem frameTable_zeroFrom (N : ℕ) (Z : Box) (F : Fin 3 → Table)
    (hF : ∀ j, ZeroFrom N (F j)) :
    ZeroFrom N (ScaledFrameJetTables.frameTable Z F) := by
  intro n hn i
  change (((Z 0).mul (F 0 n i)).add ((Z 1).mul (F 1 n i))).add
    ((Z 2).mul (F 2 n i)) = ScaledInterval.point 0
  rw [hF 0 n hn i, hF 1 n hn i, hF 2 n hn i]
  simp [ScaledInterval.mul, ScaledInterval.add, ScaledInterval.point]

theorem transported_zeroFrom (N q : ℕ) (P : Table)
    (Z : Box) (F : Fin 3 → Table)
    (hP : ZeroFrom N P) (hF : ∀ j, ZeroFrom N (F j)) :
    ZeroFrom N (ScaledFrameJetTables.transported q P Z F) := by
  intro n hn i
  have hf := frameTable_zeroFrom N Z F hF n hn i
  change ((P n i).rescale q).add (ScaledFrameJetTables.frameTable Z F n i) =
    ScaledInterval.point 0
  rw [hP n hn i, hf]
  simp [ScaledInterval.rescale, ScaledInterval.add, ScaledInterval.point]

end ABCFlow.ScaledJetTableCache

