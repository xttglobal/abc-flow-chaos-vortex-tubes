/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledJetChecker
import ABCFlow.FrameCubicForcing

/-! Exact common-scale lower tables for nonzero incoming framed source jets.
Coordinate boxes may be intervals, not merely point directions. Pure pairs are
lifted exactly before adding first(incoming H); no inherited table is rounded. -/
set_option autoImplicit false
namespace ABCFlow.ScaledFrameJetTables
open ScaledJetChecker

def lift (q : ℕ) (T : Table) : Table := fun n i => (T n i).rescale q

theorem lift_toRational (T : Table) (d : ℕ) {q : ℕ} (hq : 0 < q) :
    rationalTable (q*d) (lift q T) = rationalTable d T := by
  funext n i
  change ((T n i).rescale q).toRational (q*d) = (T n i).toRational d
  rw [Nat.mul_comm q d, ScaledInterval.toRational_rescale _ d hq]

def frameTable (Z : Box) (F : Fin 3 → Table) : Table := fun n i =>
  (((Z 0).mul (F 0 n i)).add ((Z 1).mul (F 1 n i))).add ((Z 2).mul (F 2 n i))

theorem frameTable_eq (Z : Box) (F : Fin 3 → Table) (n : ℕ) (i : Fin 3) :
    frameTable Z F n i = ScaledInterval.sum Finset.univ (fun j => (Z j).mul (F j n i)) := by
  simp [frameTable, ScaledInterval.sum, ScaledInterval.add, Fin.sum_univ_three, add_assoc]

theorem frameTable_toRational (Z : Box) (F : Fin 3 → Table)
    {q d : ℕ} (hq : 0 < q) (hd : 0 < d) :
    rationalTable (q*d) (frameTable Z F) =
      FrameJetLinearCarry.frameTable (fun j => (Z j).toRational q)
        (fun j => rationalTable d (F j)) := by
  funext n i
  change (frameTable Z F n i).toRational (q*d) =
    RationalInterval.sum Finset.univ (fun j =>
      ((Z j).toRational q).mul ((F j n i).toRational d))
  rw [frameTable_eq, ScaledInterval.toRational_sum]
  congr 1
  funext j
  exact ScaledInterval.toRational_mul _ _ hq hd

def transported (q : ℕ) (P : Table) (Z : Box) (F : Fin 3 → Table) : Table :=
  fun n i => (lift q P n i).add (frameTable Z F n i)

theorem transported_toRational (P : Table) (Z : Box) (F : Fin 3 → Table)
    {q d : ℕ} (hq : 0 < q) (hd : 0 < d) :
    rationalTable (q*d) (transported q P Z F) = fun n i =>
      (rationalTable d P n i).add
        (FrameJetLinearCarry.frameTable (fun j => (Z j).toRational q)
          (fun j => rationalTable d (F j)) n i) := by
  have hp := lift_toRational P d hq
  have hf := frameTable_toRational Z F hq hd
  funext n i
  change ((lift q P n i).add (frameTable Z F n i)).toRational (q*d) = _
  rw [ScaledInterval.toRational_add]
  exact congrArg₂ RationalInterval.add (congrFun (congrFun hp n) i)
    (congrFun (congrFun hf n) i)

end ABCFlow.ScaledFrameJetTables

