/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedSecondVariationalJets
import ABCFlow.ThirdVariationalJets

/-! Exact cubic source-jet recurrences with nonzero incoming Hessians and cubic
variation. They are algebraic combinations of actual spatial derivatives of
the accepted time jets. No ODE, coefficient enclosure or numerical acceptance
is introduced by these identities. -/

set_option autoImplicit false

namespace ABCFlow.TimeJets

noncomputable def sinTransportedThird (n : ℕ) (x u v w huv huw hvw q : Space)
    (i : Fin 3) : ℝ :=
  sinThirdVariation n x u v w i + sinSecondVariation n x huv w i +
    sinSecondVariation n x v huw i + sinSecondVariation n x u hvw i +
    sinVariation n x q i

noncomputable def cosTransportedThird (n : ℕ) (x u v w huv huw hvw q : Space)
    (i : Fin 3) : ℝ :=
  cosThirdVariation n x u v w i + cosSecondVariation n x huv w i +
    cosSecondVariation n x v huw i + cosSecondVariation n x u hvw i +
    cosVariation n x q i

noncomputable def velocityTransportedThird (n : ℕ) (x u v w huv huw hvw q : Space)
    (i : Fin 3) : ℝ :=
  velocityThirdVariation n x u v w i + velocitySecondVariation n x huv w i +
    velocitySecondVariation n x v huw i + velocitySecondVariation n x u hvw i +
    velocityVariation n x q i

theorem velocityTransportedThird_eq (n : ℕ) (x u v w huv huw hvw q : Space)
    (i : Fin 3) :
    velocityTransportedThird n x u v w huv huw hvw q i =
      sinTransportedThird n x u v w huv huw hvw q (sinIndex i) +
        cosTransportedThird n x u v w huv huw hvw q (cosIndex i) := by
  simp only [velocityTransportedThird, sinTransportedThird, cosTransportedThird,
    velocityThirdVariation, velocitySecondVariation, velocityVariation]
  ring

@[simp] theorem sinTransportedThird_zero (x u v w huv huw hvw q : Space) (i : Fin 3) :
    sinTransportedThird 0 x u v w huv huw hvw q i =
      -Real.cos (x i) * u i * v i * w i -
        Real.sin (x i) * (huv i * w i + huw i * v i + hvw i * u i) +
        Real.cos (x i) * q i := by
  simp only [sinTransportedThird, sinThirdVariation_zero, sinSecondVariation_zero,
    sinVariation_zero]
  ring

@[simp] theorem cosTransportedThird_zero (x u v w huv huw hvw q : Space) (i : Fin 3) :
    cosTransportedThird 0 x u v w huv huw hvw q i =
      Real.sin (x i) * u i * v i * w i -
        Real.cos (x i) * (huv i * w i + huw i * v i + hvw i * u i) -
        Real.sin (x i) * q i := by
  simp only [cosTransportedThird, cosThirdVariation_zero, cosSecondVariation_zero,
    cosVariation_zero]
  ring

theorem position_transported_third_recurrence (n : ℕ) (x u v w huv huw hvw q : Space)
    (i : Fin 3) :
    TimeTaylor.transportedThirdCoefficient (n + 1) x u v w huv huw hvw q i =
      velocityTransportedThird n x u v w huv huw hvw q i / (n + 1) := by
  simp only [TimeTaylor.transportedThirdCoefficient, position_third_variation_recurrence,
    position_second_variation_recurrence, position_variation_recurrence,
    velocityTransportedThird]
  ring

/-- The constant-in-time transported cubic coefficient is the incoming cubic
variation. It must not be reset to zero at later flow steps. -/
@[simp] theorem position_transported_third_zero (x u v w huv huw hvw q : Space)
    (i : Fin 3) :
    TimeTaylor.transportedThirdCoefficient 0 x u v w huv huw hvw q i = q i := by
  simp [TimeTaylor.transportedThirdCoefficient, position_third_variation_zero,
    position_second_variation_zero, TimeTaylor.coefficient_zero,
    (hasFDerivAt_apply i _).fderiv]

/-- All eight product-rule terms, with the three transported pair jets sharing
exactly the corresponding incoming Hessian vectors. -/
theorem sin_transported_third_recurrence (n : ℕ) (x u v w huv huw hvw q : Space)
    (i : Fin 3) :
    sinTransportedThird (n + 1) x u v w huv huw hvw q i =
      (∑ k ∈ Finset.range (n + 1),
        (cosTransportedThird k x u v w huv huw hvw q i * velocityJet (n - k) x i +
          cosTransportedSecond k x v w hvw i * velocityVariation (n - k) x u i +
          cosTransportedSecond k x u w huw i * velocityVariation (n - k) x v i +
          cosVariation k x w i * velocityTransportedSecond (n - k) x u v huv i +
          cosTransportedSecond k x u v huv i * velocityVariation (n - k) x w i +
          cosVariation k x v i * velocityTransportedSecond (n - k) x u w huw i +
          cosVariation k x u i * velocityTransportedSecond (n - k) x v w hvw i +
          cosJet k x i * velocityTransportedThird (n - k) x u v w huv huw hvw q i)) /
        (n + 1) := by
  simp only [sinTransportedThird, sin_third_variation_recurrence,
    sin_second_variation_recurrence, sin_variation_recurrence, ← add_div,
    ← Finset.sum_add_distrib]
  apply congrArg (fun a : ℝ => a / (n + 1))
  apply Finset.sum_congr rfl
  intro k _
  simp only [cosTransportedThird, cosTransportedSecond,
    velocityTransportedThird, velocityTransportedSecond]
  ring

theorem cos_transported_third_recurrence (n : ℕ) (x u v w huv huw hvw q : Space)
    (i : Fin 3) :
    cosTransportedThird (n + 1) x u v w huv huw hvw q i =
      -(∑ k ∈ Finset.range (n + 1),
        (sinTransportedThird k x u v w huv huw hvw q i * velocityJet (n - k) x i +
          sinTransportedSecond k x v w hvw i * velocityVariation (n - k) x u i +
          sinTransportedSecond k x u w huw i * velocityVariation (n - k) x v i +
          sinVariation k x w i * velocityTransportedSecond (n - k) x u v huv i +
          sinTransportedSecond k x u v huv i * velocityVariation (n - k) x w i +
          sinVariation k x v i * velocityTransportedSecond (n - k) x u w huw i +
          sinVariation k x u i * velocityTransportedSecond (n - k) x v w hvw i +
          sinJet k x i * velocityTransportedThird (n - k) x u v w huv huw hvw q i)) /
        (n + 1) := by
  simp only [cosTransportedThird, cos_third_variation_recurrence,
    cos_second_variation_recurrence, cos_variation_recurrence, ← add_div,
    ← neg_add, ← Finset.sum_add_distrib]
  apply congrArg (fun a : ℝ => -a / (n + 1))
  apply Finset.sum_congr rfl
  intro k _
  simp only [sinTransportedThird, sinTransportedSecond,
    velocityTransportedThird, velocityTransportedSecond]
  ring

end ABCFlow.TimeJets

