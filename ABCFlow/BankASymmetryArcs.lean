/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankASymmetryGroup
import Mathlib.GroupTheory.GroupAction.Quotient

set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankA

def symmetryArcIndex : Fin 24 → Fin 12 :=
  ![7, 4, 9, 0, 3, 11, 6, 5, 8, 10, 2, 5, 1, 2, 10, 3, 11, 1, 6, 9, 8, 0, 4, 7]

def symmetryArcDeck : Fin 24 → Fin 3 → ℤ :=
  ![![0, 0, 0],
    ![0, 0, 0],
    ![0, 1, -1],
    ![0, 0, 0],
    ![0, 1, -1],
    ![-1, 0, 1],
    ![0, 1, -1],
    ![0, 1, -1],
    ![-1, 0, 1],
    ![0, 1, -1],
    ![1, -1, 0],
    ![-1, 0, 1],
    ![-1, 0, 1],
    ![0, 1, -1],
    ![1, -1, 0],
    ![-1, 0, 1],
    ![0, 0, -1],
    ![1, -1, 0],
    ![1, -1, 0],
    ![-1, 0, 1],
    ![1, -1, 0],
    ![-1, 1, -1],
    ![0, 0, -2],
    ![0, 0, -2]]

def arcTransporter : Fin 12 → Fin 24 :=
  ![3, 12, 10, 4, 1, 7, 6, 0, 8, 2, 9, 5]

theorem coefficientEval_arc (c : WordCoefficients) (s : ℝ) (i : Fin 3) :
    coefficientEval c (arc s) i = Real.pi / 4 * (coefficientsTest c ![3,3,3] i : ℝ) +
      s * ((c i 1 - c i 3 : ℤ) : ℝ) := by
  simp [coefficientEval, coefficientsTest, arc]
  ring

theorem symmetryRepresentative_arc (j : Fin 24) (s : ℝ) :
    word (symmetryWords j) (arc s) = line (symmetryArcIndex j) s + deck (symmetryArcDeck j) := by
  have hc : ∀ (j : Fin 24) (i : Fin 3),
      coefficientsTest (wordCoefficients (symmetryWords j)) ![3,3,3] i =
        bases (symmetryArcIndex j) i + 8 * symmetryArcDeck j i ∧
      wordCoefficients (symmetryWords j) i 1 - wordCoefficients (symmetryWords j) i 3 =
        directions (symmetryArcIndex j) i := by decide +kernel
  rw [word_coefficientEval]
  ext i
  rw [coefficientEval_arc, (hc j i).1, (hc j i).2]
  simp [line, deck]
  ring

theorem arcTransporter_index (j : Fin 12) : symmetryArcIndex (arcTransporter j) = j := by
  have h : ∀ j, symmetryArcIndex (arcTransporter j) = j := by decide
  exact h j

theorem line_seven (s : ℝ) : line 7 s = arc s := by
  ext i
  fin_cases i <;> simp [line, bases, directions, arc] <;> ring

theorem symmetryRepresentative_orbit (j : Fin 24) (b : Bool) (t : ℝ) :
    symmetryRepresentative j (orbit 7 b t) = orbit (symmetryArcIndex j) b t := by
  change wordEquiv (symmetryWords j) (project (line 7 (parameter (arcSign b) t))) = _
  rw [line_seven, wordEquiv_project, symmetryRepresentative_arc, project_deck]
  rfl

theorem symmetryRepresentative_range (j : Fin 24) (b : Bool) :
    symmetryRepresentative j '' range (orbit 7 b) = range (orbit (symmetryArcIndex j) b) := by
  rw [← range_comp]
  congr 1
  funext t
  exact symmetryRepresentative_orbit j b t

/-- The action is literally image under the actual torus bijection. -/
local instance symmetrySetAction : MulAction symmetryGroup (Set Torus) where
  smul g S := g.val '' S
  one_smul S := by
    change (fun x : Torus => x) '' S = S
    exact image_id S
  mul_smul g h S := by
    change (fun x => g.val (h.val x)) '' S = g.val '' (h.val '' S)
    exact (image_image g.val h.val S).symm

theorem symmetry_action_is_image (g : symmetryGroup) (S : Set Torus) : g • S = g.val '' S := rfl

theorem symmetry_short_long_orbits (b : Bool) :
    MulAction.orbit symmetryGroup (range (orbit 7 b)) = range (fun j : Fin 12 => range (orbit j b)) := by
  ext S
  constructor
  · rintro ⟨g, rfl⟩
    obtain ⟨j, rfl⟩ := symmetryEnumeration.surjective g
    change symmetryRepresentative j '' range (orbit 7 b) ∈ _
    rw [symmetryRepresentative_range]
    exact mem_range_self _
  · rintro ⟨j, rfl⟩
    refine ⟨symmetryEnumeration (arcTransporter j), ?_⟩
    change symmetryRepresentative (arcTransporter j) '' range (orbit 7 b) = _
    rw [symmetryRepresentative_range, arcTransporter_index]

theorem arc_range_injective (b : Bool) :
    Function.Injective (fun j : Fin 12 => range (orbit j b)) := by
  intro j k h
  have he : (j,b) = (k,b) := all_twenty_four_distinct h
  exact congrArg Prod.fst he

def symmetryOrbitEnumeration (b : Bool) : Fin 12 ≃ MulAction.orbit symmetryGroup (range (orbit 7 b)) :=
  Equiv.ofBijective (fun j => ⟨range (orbit j b), by
    rw [symmetry_short_long_orbits]; exact mem_range_self j⟩)
    ⟨fun j k h => arc_range_injective b (congrArg Subtype.val h), by
      rintro ⟨S, hS⟩
      rw [symmetry_short_long_orbits] at hS
      obtain ⟨j, rfl⟩ := hS
      exact ⟨j, rfl⟩⟩

theorem symmetry_orbit_card (j : Fin 12) (b : Bool) :
    Nat.card (MulAction.orbit symmetryGroup (range (orbit j b))) = 12 := by
  have hj : range (orbit j b) ∈ MulAction.orbit symmetryGroup (range (orbit 7 b)) := by
    rw [symmetry_short_long_orbits]
    exact mem_range_self j
  rw [MulAction.orbit_eq_iff.mpr hj, ← Nat.card_congr (symmetryOrbitEnumeration b)]
  simp

theorem symmetry_stabilizer_card (j : Fin 12) (b : Bool) :
    Nat.card (MulAction.stabilizer symmetryGroup (range (orbit j b))) = 2 := by
  have h := Nat.card_congr (MulAction.orbitProdStabilizerEquivGroup symmetryGroup (range (orbit j b)))
  rw [Nat.card_prod, symmetry_orbit_card, symmetryGroup_order] at h
  omega

end ABCFlow.BankA
