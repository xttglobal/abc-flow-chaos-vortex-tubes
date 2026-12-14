/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledFrameJetTables
import ABCFlow.ScaledIntervalFastMul

/-! Exact evaluation adapters for the existing lower jet tables.
The identities preserve every interval, including unordered inputs, and the
original order of addition. They do not assert any trajectory membership. -/
set_option autoImplicit false

namespace ABCFlow.ScaledFrameJetTablesFast
open ScaledJetChecker

def frameTable (Z : Box) (F : Fin 3 → Table) : Table := fun n i =>
  ((ScaledIntervalFastMul.mul (Z 0) (F 0 n i)).add
    (ScaledIntervalFastMul.mul (Z 1) (F 1 n i))).add
    (ScaledIntervalFastMul.mul (Z 2) (F 2 n i))

theorem frameTable_eq (Z : Box) (F : Fin 3 → Table) :
    frameTable Z F = ScaledFrameJetTables.frameTable Z F := by
  funext n i
  simp only [frameTable, ScaledFrameJetTables.frameTable, ScaledIntervalFastMul.mul_eq]

def transported (q : ℕ) (P : Table) (Z : Box) (F : Fin 3 → Table) : Table :=
  fun n i => (ScaledFrameJetTables.lift q P n i).add (frameTable Z F n i)

theorem transported_eq (q : ℕ) (P : Table) (Z : Box) (F : Fin 3 → Table) :
    transported q P Z F = ScaledFrameJetTables.transported q P Z F := by
  funext n i
  change (ScaledFrameJetTables.lift q P n i).add
      (ABCFlow.ScaledFrameJetTablesFast.frameTable Z F n i) =
    (ScaledFrameJetTables.lift q P n i).add
      (ScaledFrameJetTables.frameTable Z F n i)
  exact congrArg ((ScaledFrameJetTables.lift q P n i).add)
    (congrFun (congrFun (ABCFlow.ScaledFrameJetTablesFast.frameTable_eq Z F) n) i)

end ABCFlow.ScaledFrameJetTablesFast

