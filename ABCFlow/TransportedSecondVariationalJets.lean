/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SecondVariationalJets
import ABCFlow.TransportedVariationalTaylor

/-! Generalized quadratic time jets retain incoming source curvature.
The same four-term convolution applies, with a nonzero initial position jet. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.TimeJets

def sinTransportedSecond (n : ℕ) (x u v h : Space) (i : Fin 3) : ℝ :=
  sinSecondVariation n x u v i + sinVariation n x h i

def cosTransportedSecond (n : ℕ) (x u v h : Space) (i : Fin 3) : ℝ :=
  cosSecondVariation n x u v i + cosVariation n x h i

def velocityTransportedSecond (n : ℕ) (x u v h : Space) (i : Fin 3) : ℝ :=
  velocitySecondVariation n x u v i + velocityVariation n x h i

theorem velocityTransportedSecond_eq (n : ℕ) (x u v h : Space) (i : Fin 3) :
    velocityTransportedSecond n x u v h i =
      sinTransportedSecond n x u v h (sinIndex i) +
        cosTransportedSecond n x u v h (cosIndex i) := by
  simp only [velocityTransportedSecond, sinTransportedSecond, cosTransportedSecond,
    velocitySecondVariation, velocityVariation]
  ring

@[simp] theorem sinTransportedSecond_zero (x u v h : Space) (i : Fin 3) :
    sinTransportedSecond 0 x u v h i = -Real.sin (x i)*u i*v i + Real.cos (x i)*h i := by
  simp [sinTransportedSecond]

@[simp] theorem cosTransportedSecond_zero (x u v h : Space) (i : Fin 3) :
    cosTransportedSecond 0 x u v h i = -Real.cos (x i)*u i*v i - Real.sin (x i)*h i := by
  simp only [cosTransportedSecond, cosSecondVariation_zero, cosVariation_zero]
  ring

@[simp] theorem position_transported_second_zero (x u v h : Space) (i : Fin 3) :
    TimeTaylor.transportedSecondCoefficient 0 x u v h i = h i := by
  simp [TimeTaylor.transportedSecondCoefficient, TimeTaylor.coefficient_zero,
    (hasFDerivAt_apply i _).fderiv]

theorem position_transported_second_recurrence (n : ℕ) (x u v h : Space) (i : Fin 3) :
    TimeTaylor.transportedSecondCoefficient (n+1) x u v h i =
      velocityTransportedSecond n x u v h i / (n+1) := by
  simp only [TimeTaylor.transportedSecondCoefficient, position_second_variation_recurrence,
    position_variation_recurrence, velocityTransportedSecond, add_div]

theorem sin_transported_second_recurrence (n : ℕ) (x u v h : Space) (i : Fin 3) :
    sinTransportedSecond (n+1) x u v h i =
      (∑ k ∈ Finset.range (n+1),
        (cosTransportedSecond k x u v h i * velocityJet (n-k) x i +
          cosVariation k x v i * velocityVariation (n-k) x u i +
          cosVariation k x u i * velocityVariation (n-k) x v i +
          cosJet k x i * velocityTransportedSecond (n-k) x u v h i)) / (n+1) := by
  simp only [sinTransportedSecond, cosTransportedSecond, velocityTransportedSecond,
    sin_second_variation_recurrence, sin_variation_recurrence, ← add_div,
    ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro k _
  ring

theorem cos_transported_second_recurrence (n : ℕ) (x u v h : Space) (i : Fin 3) :
    cosTransportedSecond (n+1) x u v h i =
      -(∑ k ∈ Finset.range (n+1),
        (sinTransportedSecond k x u v h i * velocityJet (n-k) x i +
          sinVariation k x v i * velocityVariation (n-k) x u i +
          sinVariation k x u i * velocityVariation (n-k) x v i +
          sinJet k x i * velocityTransportedSecond (n-k) x u v h i)) / (n+1) := by
  simp only [cosTransportedSecond, sinTransportedSecond, velocityTransportedSecond,
    cos_second_variation_recurrence, cos_variation_recurrence, ← add_div,
    ← neg_add, ← Finset.sum_add_distrib]
  congr 2
  apply Finset.sum_congr rfl
  intro k _
  ring

end ABCFlow.TimeJets

