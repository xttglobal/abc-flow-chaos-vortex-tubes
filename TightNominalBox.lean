/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ConeTraceBounds

/-! Exact square hulls for nominal evaluation on translated parameter cells.
Transport predicates and core checks are unchanged.
-/

set_option autoImplicit false
namespace ABCFlow.TightNominalBox
open QuadraticDoubleton

def square (I : RationalInterval) : RationalInterval :=
  ⟨if 0 ≤ I.lo then I.lo ^ 2 else if I.hi ≤ 0 then I.hi ^ 2 else 0,
    TrigInterval.magnitude I ^ 2⟩

theorem square_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I) : x ^ 2 ∈ square I := by
  constructor
  · change (((if 0 ≤ I.lo then I.lo ^ 2 else if I.hi ≤ 0 then I.hi ^ 2 else 0) : ℚ) : ℝ) ≤ x ^ 2
    split_ifs with hl hh
    · have hl' : (0 : ℝ) ≤ I.lo := by exact_mod_cast hl
      have hsum : 0 ≤ x + (I.lo : ℝ) := by linarith [hx.1]
      have hprod := mul_nonneg (sub_nonneg.mpr hx.1) hsum
      push_cast
      nlinarith
    · have hh' : (I.hi : ℝ) ≤ 0 := by exact_mod_cast hh
      have hsum : 0 ≤ -(I.hi : ℝ) - x := by linarith [hx.2]
      have hprod := mul_nonneg (sub_nonneg.mpr hx.2) hsum
      push_cast
      nlinarith
    · simpa only [Rat.cast_zero] using sq_nonneg x
  · exact (RationalInterval.nonnegativeSquare_mem hx).2

def monomialBox (P : Fin 2 → RationalInterval) : Fin 3 → RationalInterval :=
  ![square (P 0), (P 0).mul (P 1), square (P 1)]

theorem monomials_mem {P : Fin 2 → RationalInterval} {ξ : Fin 2 → ℝ}
    (hξ : ∀ j, ξ j ∈ P j) : ∀ j, QuadraticDoubleton.monomials ξ j ∈ monomialBox P j := by
  intro j
  fin_cases j
  · exact square_mem (hξ 0)
  · exact RationalInterval.mul_mem (hξ 0) (hξ 1)
  · exact square_mem (hξ 1)

def fullRowBox (D : QuadraticDoubleton) (row : RationalVector) : RationalInterval :=
  (((RationalInterval.point (rowValue row D.center)).add
    (frameRowBox row D.linearFrame D.parameters)).add
    (frameRowBox row D.quadraticFrame (monomialBox D.parameters))).add
    (frameRowBox row D.remainderFrame D.remainderBox)

theorem fullRowBox_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℝ} {x : Space}
    (hx : D.MemAt ξ x) (row : RationalVector) : rationalRow row x ∈ fullRowBox D row := by
  obtain ⟨hξ, η, hη, rfl⟩ := hx
  have hh := RationalInterval.add_mem
    (RationalInterval.add_mem
      (RationalInterval.add_mem (RationalInterval.mem_point (rowValue row D.center))
        (frameRowBox_mem row D.linearFrame hξ))
      (frameRowBox_mem row D.quadraticFrame (monomials_mem hξ)))
    (frameRowBox_mem row D.remainderFrame hη)
  simpa only [fullRowBox, QuadraticDoubleton.point, map_add, rowValue_cast] using hh

def fullBox (D : QuadraticDoubleton) : JetChecker.Box :=
  fun i => fullRowBox D (fun j => if j = i then 1 else 0)

theorem fullBox_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℝ} {x : Space}
    (hx : D.MemAt ξ x) (i : Fin 3) : x i ∈ fullBox D i := by
  have hh := fullRowBox_mem hx (fun j => if j = i then 1 else 0)
  simpa [fullBox, rationalRow_apply, apply_ite] using hh


end ABCFlow.TightNominalBox
