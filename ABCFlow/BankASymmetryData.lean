/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankATorusTrajectories

set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096
noncomputable section
namespace ABCFlow.BankA

abbrev WordCoefficients := Fin 3 → Fin 4 → ℤ

def coefficientStep (b : Bool) (c : WordCoefficients) : WordCoefficients :=
  if b then ![fun k => (if k = 0 then 2 else 0) + c 2 k,
    fun k => (if k = 0 then 6 else 0) + c 1 k,
    fun k => (if k = 0 then 2 else 0) - c 0 k]
  else ![c 2, c 0, c 1]

def wordCoefficients : List Bool → WordCoefficients
  | [] => ![![0,1,0,0], ![0,0,1,0], ![0,0,0,1]]
  | b :: w => coefficientStep b (wordCoefficients w)

def coefficientEval (c : WordCoefficients) (x : Space) : Space := fun i =>
  Real.pi / 4 * (c i 0 : ℝ) + x 0 * (c i 1 : ℝ) +
    x 1 * (c i 2 : ℝ) + x 2 * (c i 3 : ℝ)

theorem coefficientEval_step (b : Bool) (c : WordCoefficients) (x : Space) :
    coefficientEval (coefficientStep b c) x =
      if b then turn (coefficientEval c x) else rotate (coefficientEval c x) := by
  cases b <;> ext i <;> fin_cases i <;>
    simp [coefficientEval, coefficientStep, rotate, turn] <;> ring

theorem word_coefficientEval (w : List Bool) (x : Space) :
    word w x = coefficientEval (wordCoefficients w) x := by
  induction w with
  | nil => ext i; fin_cases i <;> simp [word, wordCoefficients, coefficientEval]
  | cons b w ih =>
    rw [wordCoefficients, coefficientEval_step, ← ih]
    cases b <;> rfl

def coefficientsDeck (c : WordCoefficients) (d : Fin 3 → ℤ) : WordCoefficients :=
  fun i k => c i k + if k = 0 then 8 * d i else 0

theorem coefficientEval_deck (c : WordCoefficients) (d : Fin 3 → ℤ) (x : Space) :
    coefficientEval (coefficientsDeck c d) x = coefficientEval c x + deck d := by
  ext i
  simp [coefficientEval, coefficientsDeck, deck]
  ring

def coefficientsTest (c : WordCoefficients) (b : Fin 3 → ℤ) : Fin 3 → ℤ :=
  fun i => c i 0 + b 0 * c i 1 + b 1 * c i 2 + b 2 * c i 3

theorem coefficientEval_test (c : WordCoefficients) (b : Fin 3 → ℤ) :
    coefficientEval c (latticePoint b) = latticePoint (coefficientsTest c b) := by
  ext i
  simp [coefficientEval, coefficientsTest, latticePoint]
  ring

theorem latticePoint_deck (b d : Fin 3 → ℤ) :
    latticePoint (fun i => b i + 8 * d i) = latticePoint b + deck d := by
  ext i
  simp [latticePoint, deck]
  ring

def symmetryWords : Fin 24 → List Bool :=
  ![[],
    [false],
    [true],
    [false,false],
    [true,false],
    [false,true],
    [true,true],
    [true,false,false],
    [false,true,false],
    [true,true,false],
    [false,false,true],
    [false,true,true],
    [false,true,false,false],
    [true,true,false,false],
    [false,false,true,false],
    [false,true,true,false],
    [true,false,false,true],
    [false,false,true,true],
    [false,false,true,false,false],
    [false,true,true,false,false],
    [false,false,true,true,false],
    [true,true,false,false,true],
    [true,false,false,true,true],
    [true,false,false,true,true,false]]

def rotateNext : Fin 24 → Fin 24 :=
  ![1, 3, 5, 0, 8, 10, 11, 12, 14, 15, 2, 17, 18, 19, 4, 20, 13, 6, 7, 16, 9, 23, 21, 22]

def rotateDeck : Fin 24 → Fin 3 → ℤ :=
  ![![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![-1, -1, 1],
    ![0, 0, 0],
    ![0, 0, 0],
    ![1, -1, 1],
    ![0, 0, 0],
    ![-1, -1, 3],
    ![-1, -1, 1],
    ![-2, 0, 2]]

theorem rotate_symmetryWord (j : Fin 24) (x : Space) :
    rotate (word (symmetryWords j) x) =
      word (symmetryWords (rotateNext j)) x + deck (rotateDeck j) := by
  have hc : ∀ j : Fin 24, wordCoefficients (false :: symmetryWords j) =
      coefficientsDeck (wordCoefficients (symmetryWords (rotateNext j))) (rotateDeck j) := by
    decide +kernel
  change word (false :: symmetryWords j) x = _
  rw [word_coefficientEval, hc, coefficientEval_deck, ← word_coefficientEval]

def turnNext : Fin 24 → Fin 24 :=
  ![2, 4, 6, 7, 9, 3, 8, 13, 0, 12, 16, 10, 1, 5, 17, 14, 21, 22, 20, 18, 23, 11, 15, 19]

def turnDeck : Fin 24 → Fin 3 → ℤ :=
  ![![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![1, 1, 0],
    ![0, 2, -1],
    ![0, 0, 0],
    ![1, 1, 0],
    ![0, 2, -1],
    ![0, 0, 0],
    ![1, 1, 0],
    ![1, 1, 0],
    ![0, 2, -1],
    ![-1, 1, -1],
    ![1, 1, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![-1, 1, -1],
    ![1, 1, 0],
    ![0, 0, 0],
    ![0, 2, -1],
    ![-1, 1, -2],
    ![-1, 1, -2]]

theorem turn_symmetryWord (j : Fin 24) (x : Space) :
    turn (word (symmetryWords j) x) =
      word (symmetryWords (turnNext j)) x + deck (turnDeck j) := by
  have hc : ∀ j : Fin 24, wordCoefficients (true :: symmetryWords j) =
      coefficientsDeck (wordCoefficients (symmetryWords (turnNext j))) (turnDeck j) := by
    decide +kernel
  change word (true :: symmetryWords j) x = _
  rw [word_coefficientEval, hc, coefficientEval_deck, ← word_coefficientEval]

def symmetryTests : Fin 4 → Fin 3 → ℤ :=
  ![![3, 3, 3],
    ![1, 7, 5],
    ![5, 1, 7],
    ![7, 5, 1]]

def symmetryImages : Fin 24 → Fin 4 → Fin 3 → ℤ :=
  ![![![3, 3, 3],
    ![1, 7, 5],
    ![5, 1, 7],
    ![7, 5, 1]],
    ![![3, 3, 3],
    ![5, 1, 7],
    ![7, 5, 1],
    ![1, 7, 5]],
    ![![5, 1, 7],
    ![7, 5, 1],
    ![1, 7, 5],
    ![3, 3, 3]],
    ![![3, 3, 3],
    ![7, 5, 1],
    ![1, 7, 5],
    ![5, 1, 7]],
    ![![5, 1, 7],
    ![1, 7, 5],
    ![3, 3, 3],
    ![7, 5, 1]],
    ![![7, 5, 1],
    ![1, 7, 5],
    ![5, 1, 7],
    ![3, 3, 3]],
    ![![1, 7, 5],
    ![3, 3, 3],
    ![7, 5, 1],
    ![5, 1, 7]],
    ![![5, 1, 7],
    ![3, 3, 3],
    ![7, 5, 1],
    ![1, 7, 5]],
    ![![7, 5, 1],
    ![5, 1, 7],
    ![3, 3, 3],
    ![1, 7, 5]],
    ![![1, 7, 5],
    ![7, 5, 1],
    ![5, 1, 7],
    ![3, 3, 3]],
    ![![1, 7, 5],
    ![5, 1, 7],
    ![7, 5, 1],
    ![3, 3, 3]],
    ![![5, 1, 7],
    ![3, 3, 3],
    ![1, 7, 5],
    ![7, 5, 1]],
    ![![7, 5, 1],
    ![3, 3, 3],
    ![1, 7, 5],
    ![5, 1, 7]],
    ![![1, 7, 5],
    ![5, 1, 7],
    ![3, 3, 3],
    ![7, 5, 1]],
    ![![1, 7, 5],
    ![7, 5, 1],
    ![3, 3, 3],
    ![5, 1, 7]],
    ![![5, 1, 7],
    ![1, 7, 5],
    ![7, 5, 1],
    ![3, 3, 3]],
    ![![7, 5, 1],
    ![1, 7, 5],
    ![3, 3, 3],
    ![5, 1, 7]],
    ![![7, 5, 1],
    ![3, 3, 3],
    ![5, 1, 7],
    ![1, 7, 5]],
    ![![1, 7, 5],
    ![3, 3, 3],
    ![5, 1, 7],
    ![7, 5, 1]],
    ![![5, 1, 7],
    ![7, 5, 1],
    ![3, 3, 3],
    ![1, 7, 5]],
    ![![7, 5, 1],
    ![5, 1, 7],
    ![1, 7, 5],
    ![3, 3, 3]],
    ![![3, 3, 3],
    ![7, 5, 1],
    ![5, 1, 7],
    ![1, 7, 5]],
    ![![3, 3, 3],
    ![5, 1, 7],
    ![1, 7, 5],
    ![7, 5, 1]],
    ![![3, 3, 3],
    ![1, 7, 5],
    ![7, 5, 1],
    ![5, 1, 7]]]

def symmetryImageDeck : Fin 24 → Fin 4 → Fin 3 → ℤ :=
  ![![![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0]],
    ![![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0]],
    ![![0, 1, -1],
    ![0, 1, 0],
    ![1, 0, -1],
    ![0, 1, -1]],
    ![![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0],
    ![0, 0, 0]],
    ![![0, 1, -1],
    ![1, 0, -1],
    ![0, 1, -1],
    ![0, 1, 0]],
    ![![-1, 0, 1],
    ![0, 0, 1],
    ![-1, 1, 0],
    ![-1, 0, 1]],
    ![![0, 1, -1],
    ![0, 2, -1],
    ![-1, 1, -1],
    ![-1, 2, -1]],
    ![![0, 1, -1],
    ![0, 1, -1],
    ![0, 1, 0],
    ![1, 0, -1]],
    ![![-1, 0, 1],
    ![-1, 1, 0],
    ![-1, 0, 1],
    ![0, 0, 1]],
    ![![0, 1, -1],
    ![-1, 1, -1],
    ![-1, 2, -1],
    ![0, 2, -1]],
    ![![1, -1, 0],
    ![1, 0, 0],
    ![0, -1, 1],
    ![1, -1, 0]],
    ![![-1, 0, 1],
    ![-1, 0, 2],
    ![-1, -1, 1],
    ![-1, -1, 2]],
    ![![-1, 0, 1],
    ![-1, 0, 1],
    ![0, 0, 1],
    ![-1, 1, 0]],
    ![![0, 1, -1],
    ![-1, 2, -1],
    ![0, 2, -1],
    ![-1, 1, -1]],
    ![![1, -1, 0],
    ![0, -1, 1],
    ![1, -1, 0],
    ![1, 0, 0]],
    ![![-1, 0, 1],
    ![-1, -1, 1],
    ![-1, -1, 2],
    ![-1, 0, 2]],
    ![![0, 0, -1],
    ![1, 0, -2],
    ![1, 0, -1],
    ![0, 0, -2]],
    ![![1, -1, 0],
    ![2, -1, 0],
    ![1, -1, -1],
    ![2, -1, -1]],
    ![![1, -1, 0],
    ![1, -1, 0],
    ![1, 0, 0],
    ![0, -1, 1]],
    ![![-1, 0, 1],
    ![-1, -1, 2],
    ![-1, 0, 2],
    ![-1, -1, 1]],
    ![![1, -1, 0],
    ![1, -1, -1],
    ![2, -1, -1],
    ![2, -1, 0]],
    ![![-1, 1, -1],
    ![-2, 1, -1],
    ![-1, 1, -2],
    ![-1, 0, -1]],
    ![![0, 0, -2],
    ![0, 0, -3],
    ![0, -1, -2],
    ![-1, 0, -2]],
    ![![0, 0, -2],
    ![0, -1, -2],
    ![-1, 0, -2],
    ![0, 0, -3]]]

theorem symmetryWord_tests (j : Fin 24) (r : Fin 4) :
    word (symmetryWords j) (latticePoint (symmetryTests r)) =
      latticePoint (symmetryImages j r) + deck (symmetryImageDeck j r) := by
  have hc : ∀ (j : Fin 24) (r : Fin 4),
      coefficientsTest (wordCoefficients (symmetryWords j)) (symmetryTests r) =
        fun i => symmetryImages j r i + 8 * symmetryImageDeck j r i := by
    decide +kernel
  rw [word_coefficientEval, coefficientEval_test, hc, latticePoint_deck]

theorem symmetryImages_bounds : ∀ j r i, 0 ≤ symmetryImages j r i ∧ symmetryImages j r i < 8 := by
  decide

theorem symmetryImages_injective : Function.Injective symmetryImages := by
  decide

end ABCFlow.BankA
