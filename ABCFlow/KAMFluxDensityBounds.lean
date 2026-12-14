/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxDensityDerivatives
import ABCFlow.RationalComplexBox

/-! Uniform rational enclosures of the six flux quantities on each complete
recorded core rectangle. Every trigonometric argument uses exact pi/section
data and the proved integer-period reduction; no nominal core is substituted.
The Taylor order is an arbitrary finite input, not a hidden numerical premise.
-/
set_option autoImplicit false

namespace ABCFlow.KAM.FluxDensityBounds
open RationalInterval

def angleBox (c : Core) : Fin 3 → RationalInterval :=
  ![TrigInterval.piBounds.mul (recordedFixedA c),
    TrigInterval.piBounds.mul (recordedFixedB c),
    TrigInterval.piBounds.mul
      (((point (1793108191637563/1125899906842624)).add (recordedFixedA c)).add (recordedFixedB c))]

noncomputable def angle (x : Plane) : Fin 3 → ℝ :=
  ![Real.pi*x 0,Real.pi*x 1,Real.pi*(sectionC+x 0+x 1)]

def period : Fin 3 → ℤ := ![0,0,1]
def sinBox (n : ℕ) (c : Core) (j : Fin 3) : RationalInterval :=
  TrigInterval.reducedSin n (angleBox c j) (period j) false
def cosBox (n : ℕ) (c : Core) (j : Fin 3) : RationalInterval :=
  TrigInterval.reducedCos n (angleBox c j) (period j) false

theorem angle_mem (c : Core) {x : Plane} (hx : x ∈ recordedFixedBox c) (j : Fin 3) :
    angle x j ∈ angleBox c j := by
  have hC : sectionC ∈ point (1793108191637563/1125899906842624) := by
    simpa [sectionC] using mem_point (1793108191637563/1125899906842624)
  fin_cases j
  · exact mul_mem TrigInterval.pi_mem hx.1
  · exact mul_mem TrigInterval.pi_mem hx.2
  · exact mul_mem TrigInterval.pi_mem (add_mem (add_mem hC hx.1) hx.2)

theorem sinBox_mem (n : ℕ) (c : Core) {x : Plane} (hx : x ∈ recordedFixedBox c) (j : Fin 3) :
    Real.sin (angle x j) ∈ sinBox n c j :=
  TrigInterval.reducedSin_mem n (angle_mem c hx j) (period j) false
theorem cosBox_mem (n : ℕ) (c : Core) {x : Plane} (hx : x ∈ recordedFixedBox c) (j : Fin 3) :
    Real.cos (angle x j) ∈ cosBox n c j :=
  TrigInterval.reducedCos_mem n (angle_mem c hx j) (period j) false

def sub (I J : RationalInterval) : RationalInterval := I.add J.neg
private theorem sub_mem {I J : RationalInterval} {x y : ℝ} (hx : x ∈ I) (hy : y ∈ J) :
    x-y ∈ sub I J := by
  change x-y ∈ I.add J.neg
  simpa only [sub_eq_add_neg] using add_mem hx (neg_mem hy)

/-- Output order rho, rho_a, rho_b, rho_aa, rho_ab, rho_bb. -/
def boxes (n : ℕ) (c : Core) : Fin 6 → RationalInterval :=
  let A := sinBox n c 0; let C := cosBox n c 0
  let B := sinBox n c 1; let E := cosBox n c 1
  let D := sinBox n c 2; let F := cosBox n c 2
  let P := TrigInterval.piBounds
  match c with
  | .i => ![(B.add C).mul P.positiveReciprocal, A.neg, E,
      (P.mul C).neg, point 0, (P.mul B).neg]
  | .ii => ![((sub (sub (sub (sub B.neg C) D) E) A).add F).mul P.positiveReciprocal,
      sub (sub (sub A C) F) D, sub (sub (E.neg.add B) F) D,
      P.mul (sub ((C.add A).add D) F), P.mul (sub D F),
      P.mul (sub ((B.add E).add D) F)]

noncomputable def values (c : Core) (x : Plane) : Fin 6 → ℝ :=
  ![density c x,densityA c x,densityB c x,densityAA c x,densityAB c x,densityBB c x]

theorem boxes_mem (n : ℕ) (c : Core) {x : Plane} (hx : x ∈ recordedFixedBox c) (j : Fin 6) :
    values c x j ∈ boxes n c j := by
  have hA : Real.sin (Real.pi*x 0) ∈ sinBox n c 0 := sinBox_mem n c hx 0
  have hC : Real.cos (Real.pi*x 0) ∈ cosBox n c 0 := cosBox_mem n c hx 0
  have hB : Real.sin (Real.pi*x 1) ∈ sinBox n c 1 := sinBox_mem n c hx 1
  have hE : Real.cos (Real.pi*x 1) ∈ cosBox n c 1 := cosBox_mem n c hx 1
  have hD : Real.sin (Real.pi*(sectionC+x 0+x 1)) ∈ sinBox n c 2 := sinBox_mem n c hx 2
  have hF : Real.cos (Real.pi*(sectionC+x 0+x 1)) ∈ cosBox n c 2 := cosBox_mem n c hx 2
  have hP := TrigInterval.pi_mem
  have hI : 1/Real.pi ∈ TrigInterval.piBounds.positiveReciprocal :=
    positiveReciprocal_mem (by decide +kernel) hP
  cases c <;> fin_cases j
  · change density .i x ∈ ((sinBox n .i 1).add (cosBox n .i 0)).mul TrigInterval.piBounds.positiveReciprocal
    rw [density_i]
    simpa only [mul_one_div] using mul_mem (add_mem hB hC) hI
  · exact neg_mem hA
  · exact hE
  · change -Real.pi * Real.cos (Real.pi*x 0) ∈ (TrigInterval.piBounds.mul (cosBox n .i 0)).neg
    simpa only [neg_mul] using neg_mem (mul_mem hP hC)
  · change (0 : ℝ) ∈ point 0
    simpa using mem_point 0
  · change -Real.pi * Real.sin (Real.pi*x 1) ∈ (TrigInterval.piBounds.mul (sinBox n .i 1)).neg
    simpa only [neg_mul] using neg_mem (mul_mem hP hB)
  · change density .ii x ∈ ((sub (sub (sub (sub (sinBox n .ii 1).neg
      (cosBox n .ii 0)) (sinBox n .ii 2)) (cosBox n .ii 1)) (sinBox n .ii 0)).add
      (cosBox n .ii 2)).mul TrigInterval.piBounds.positiveReciprocal
    rw [density_ii]
    simpa only [mul_one_div] using
      mul_mem (add_mem (sub_mem (sub_mem (sub_mem (sub_mem (neg_mem hB) hC) hD) hE) hA) hF) hI
  · exact sub_mem (sub_mem (sub_mem hA hC) hF) hD
  · exact sub_mem (sub_mem (add_mem (neg_mem hE) hB) hF) hD
  · exact mul_mem hP (sub_mem (add_mem (add_mem hC hA) hD) hF)
  · exact mul_mem hP (sub_mem hD hF)
  · exact mul_mem hP (sub_mem (add_mem (add_mem hB hE) hD) hF)

theorem actual_derivatives_mem (n : ℕ) (c : Core) {x : Plane} (hx : x ∈ recordedFixedBox c) :
    density c x ∈ boxes n c 0 ∧
    fderiv ℝ (density c) x (fluxAxis 0) ∈ boxes n c 1 ∧
    fderiv ℝ (density c) x (fluxAxis 1) ∈ boxes n c 2 ∧
    LocalJet.second (density c) x (fluxAxis 0) (fluxAxis 0) ∈ boxes n c 3 ∧
    LocalJet.second (density c) x (fluxAxis 0) (fluxAxis 1) ∈ boxes n c 4 ∧
    LocalJet.second (density c) x (fluxAxis 1) (fluxAxis 1) ∈ boxes n c 5 := by
  obtain ⟨hA,hB,hAA,hAB,hBB⟩ := density_jet_basis c x
  rw [hA,hB,hAA,hAB,hBB]
  exact ⟨boxes_mem n c hx 0,boxes_mem n c hx 1,boxes_mem n c hx 2,
    boxes_mem n c hx 3,boxes_mem n c hx 4,boxes_mem n c hx 5⟩

end ABCFlow.KAM.FluxDensityBounds

