/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankACompleteTrajectories

/-! The twelve literal affine images in the heteroclinic manuscript.
Both open arcs for each image are complete trajectories of the actual flow.
Distinctness, group cardinality and manifold transversality are separate. -/
set_option autoImplicit false
noncomputable section
open Filter Set
open scoped Topology

namespace ABCFlow.BankA

def rotate (x : Space) : Space := ![x 2, x 0, x 1]
def turn (x : Space) : Space :=
  ![Real.pi / 2 + x 2, 3 * Real.pi / 2 + x 1, Real.pi / 2 - x 0]
def turnLinear (v : Space) : Space := ![v 2, v 1, -v 0]

theorem field_rotate (x : Space) : field (rotate x) = rotate (field x) := by
  ext i
  fin_cases i <;> simp [field, rotate]

theorem field_turn (x : Space) : field (turn x) = turnLinear (field x) := by
  ext i
  fin_cases i <;>
    simp [field, turn, turnLinear, Real.sin_add, Real.cos_add, Real.cos_sub,
      Real.sin_sub, show 3 * Real.pi / 2 = Real.pi + Real.pi / 2 by ring] <;> ring

theorem rotate_hasDerivAt {f : ℝ → Space} {v : Space} {t : ℝ}
    (h : HasDerivAt f v t) : HasDerivAt (fun s => rotate (f s)) (rotate v) t := by
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · simpa [rotate] using (hasDerivAt_pi.mp h 2)
  · simpa [rotate] using (hasDerivAt_pi.mp h 0)
  · simpa [rotate] using (hasDerivAt_pi.mp h 1)

theorem turn_hasDerivAt {f : ℝ → Space} {v : Space} {t : ℝ}
    (h : HasDerivAt f v t) : HasDerivAt (fun s => turn (f s)) (turnLinear v) t := by
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · simpa [turn, turnLinear] using (hasDerivAt_pi.mp h 2).const_add (Real.pi / 2)
  · simpa [turn, turnLinear] using (hasDerivAt_pi.mp h 1).const_add (3 * Real.pi / 2)
  · simpa [turn, turnLinear] using (hasDerivAt_pi.mp h 0).const_sub (Real.pi / 2)

theorem rotate_coverFlow (x : Space) (t : ℝ) :
    rotate (coverFlow t x) = coverFlow t (rotate x) := by
  have h := coverFlow_unique (rotate x)
    (f := fun s => rotate (coverFlow s x))
    (fun s => by rw [field_rotate]; exact rotate_hasDerivAt (coverFlow_hasDerivAt x s))
    (by simp)
  exact congrFun h t

theorem turn_coverFlow (x : Space) (t : ℝ) :
    turn (coverFlow t x) = coverFlow t (turn x) := by
  have h := coverFlow_unique (turn x)
    (f := fun s => turn (coverFlow s x))
    (fun s => by rw [field_turn]; exact turn_hasDerivAt (coverFlow_hasDerivAt x s))
    (by simp)
  exact congrFun h t

def word : List Bool → Space → Space
  | [], x => x
  | false :: rest, x => rotate (word rest x)
  | true :: rest, x => turn (word rest x)

theorem word_coverFlow (w : List Bool) (x : Space) (t : ℝ) :
    word w (coverFlow t x) = coverFlow t (word w x) := by
  induction w with
  | nil => rfl
  | cons g rest ih =>
    cases g <;> simp only [word, ih, rotate_coverFlow, turn_coverFlow]

theorem word_equilibrium (w : List Bool) {x : Space} (hx : field x = 0) :
    field (word w x) = 0 := by
  induction w with
  | nil => exact hx
  | cons g rest ih =>
    cases g <;> simp only [word, field_rotate, field_turn, ih] <;>
      ext i <;> fin_cases i <;> simp [rotate, turnLinear]

def words : Fin 12 → List Bool :=
  ![[true,true,false,false,true], [false,true,false,false], [false,false,true],
    [true,false], [true,false,false,true,true], [true,false,false], [true,true], [],
    [false,false,true,true,false], [false,true,true,false,false],
    [false,false,true,false], [false,true]]

def bases : Fin 12 → Fin 3 → ℤ :=
  ![![3,3,3], ![7,5,1], ![1,7,5], ![5,1,7], ![3,3,3], ![5,1,7],
    ![1,7,5], ![3,3,3], ![7,5,1], ![5,1,7], ![1,7,5], ![7,5,1]]

def directions : Fin 12 → Fin 3 → ℤ :=
  ![![0,-1,1], ![0,1,-1], ![0,-1,-1], ![0,1,1], ![-1,1,0], ![1,-1,0],
    ![-1,0,1], ![1,0,-1], ![1,0,1], ![-1,0,-1], ![1,1,0], ![-1,-1,0]]

def translations : Fin 12 → Fin 3 → ℤ :=
  ![![-1,1,-1], ![-1,0,1], ![1,-1,0], ![0,1,-1], ![0,0,-2], ![0,1,-1],
    ![0,1,-1], ![0,0,0], ![1,-1,0], ![-1,0,1], ![1,-1,0], ![-1,0,1]]

def line (j : Fin 12) (s : ℝ) : Space :=
  fun i => Real.pi / 4 * (bases j i : ℝ) + s * (directions j i : ℝ)

theorem word_arc (j : Fin 12) (s : ℝ) :
    word (words j) (arc s) = line j s + deck (translations j) := by
  fin_cases j <;> ext i <;> fin_cases i <;>
    simp [word, words, rotate, turn, arc, line, bases, directions, translations, deck] <;> ring

theorem line_continuous (j : Fin 12) : Continuous (line j) := by
  apply continuous_pi
  intro i
  dsimp [line]
  fun_prop

theorem line_injective (j : Fin 12) : Function.Injective (line j) := by
  have hd : ∃ i : Fin 3, directions j i ≠ 0 := by
    fin_cases j <;> decide
  obtain ⟨i, hi⟩ := hd
  intro s t h
  have he := congrFun h i
  dsimp [line] at he
  apply mul_right_cancel₀ (show (directions j i : ℝ) ≠ 0 by exact_mod_cast hi)
  linarith

theorem line_long_start_deck (j : Fin 12) :
    line j (2 * Real.pi) = line j 0 + deck (directions j) := by
  ext i
  simp [line, deck]
  ring

theorem line_equilibria (j : Fin 12) :
    field (line j 0) = 0 ∧ field (line j (Real.pi / 2)) = 0 ∧
      field (line j (2 * Real.pi)) = 0 := by
  have h0 := word_equilibrium (words j) field_short_start
  have h1 := word_equilibrium (words j) field_short_end
  rw [word_arc, field_deck] at h0 h1
  refine ⟨h0, h1, ?_⟩
  rw [line_long_start_deck, field_deck, h0]

theorem line_trajectory_injective (j : Fin 12) {ε : ℝ} (hε : ε ≠ 0) :
    Function.Injective (fun t => line j (parameter ε t)) :=
  (line_injective j).comp (parameter_injective hε)

theorem line_trajectory_eq_coverFlow (j : Fin 12) (ε t : ℝ) :
    line j (parameter ε t) = coverFlow t (line j (parameter ε 0)) := by
  have h := congrArg (word (words j)) (trajectory_eq_coverFlow ε t)
  change word (words j) (arc (parameter ε t)) =
    word (words j) (coverFlow t (arc (parameter ε 0))) at h
  rw [word_coverFlow, word_arc, word_arc, coverFlow_deck] at h
  exact add_right_cancel h

theorem all_short_complete_heteroclinic (j : Fin 12) :
    (∀ t, line j (parameter (-1) t) = coverFlow t (line j (parameter (-1) 0))) ∧
    range (fun t => line j (parameter (-1) t)) = line j '' Ioo 0 (Real.pi / 2) ∧
    Tendsto (fun t => line j (parameter (-1) t)) atBot (𝓝 (line j 0)) ∧
    Tendsto (fun t => line j (parameter (-1) t)) atTop (𝓝 (line j (Real.pi / 2))) := by
  refine ⟨line_trajectory_eq_coverFlow j (-1), ?_, ?_, ?_⟩
  · change range (line j ∘ parameter (-1)) = _
    rw [range_comp, short_parameter_range]
  · exact ((line_continuous j).tendsto 0).comp short_parameter_atBot
  · exact ((line_continuous j).tendsto (Real.pi / 2)).comp (parameter_atTop (-1))

theorem all_long_complete_heteroclinic (j : Fin 12) :
    (∀ t, line j (parameter 1 t) = coverFlow t (line j (parameter 1 0))) ∧
    range (fun t => line j (parameter 1 t)) = line j '' Ioo (Real.pi / 2) (2 * Real.pi) ∧
    Tendsto (fun t => line j (parameter 1 t)) atBot (𝓝 (line j (2 * Real.pi))) ∧
    Tendsto (fun t => line j (parameter 1 t)) atTop (𝓝 (line j (Real.pi / 2))) := by
  refine ⟨line_trajectory_eq_coverFlow j 1, ?_, ?_, ?_⟩
  · change range (line j ∘ parameter 1) = _
    rw [range_comp, long_parameter_range]
  · exact ((line_continuous j).tendsto (2 * Real.pi)).comp long_parameter_atBot
  · exact ((line_continuous j).tendsto (Real.pi / 2)).comp (parameter_atTop 1)

end ABCFlow.BankA

