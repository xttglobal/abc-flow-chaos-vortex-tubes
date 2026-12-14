/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReducedTwistExpression
import ABCFlow.KAMActualTaylorCoefficients
import ABCFlow.KAMNormalizedAreaIdentity
import ABCFlow.AreaTaylorConstraints

/-! The reduced scalar is bound to the same actual area-return germ.
The coefficient constraint follows from its neighborhood determinant identity;
it is not an assumed equality about a detached polynomial. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open OrientedEllipticBasis NormalForm
variable {c : Core} {m : Plane} {T : ℝ}

theorem normalized_quadratic_constraint (N : AnalyticAreaReturnNeighborhood c m T)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) :
    2*star z*N.normalizedCoefficients z 0+z*star (N.normalizedCoefficients z 1)=0 :=
  (ComplexJacobian.area_coefficient_constraints (N.normalizedAreaReturn_analytic z)
    (N.normalizedAreaReturn_first hdet z he hσ)
    (N.normalizedAreaReturn_eventually_det_one z hσ)).1

theorem normalized_twist_cleared (N : AnalyticAreaReturnNeighborhood c m T)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    Complex.normSq (z-1)*Complex.normSq (z^3-1)*twistExpression z (N.normalizedCoefficients z)=
      clearedTwist z (N.normalizedCoefficients z 0) (N.normalizedCoefficients z 2)
        (N.normalizedCoefficients z 3) :=
  twistExpression_cleared z _ _ _ _ hz hd (N.normalized_quadratic_constraint hdet z he hσ)

theorem normalized_twist_ne_zero_iff_cleared (N : AnalyticAreaReturnNeighborhood c m T)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    twistExpression z (N.normalizedCoefficients z) ≠ 0 ↔
      clearedTwist z (N.normalizedCoefficients z 0) (N.normalizedCoefficients z 2)
        (N.normalizedCoefficients z 3) ≠ 0 :=
  twistExpression_ne_zero_iff_cleared z _ _ _ _ hz hd (N.normalized_quadratic_constraint hdet z he hσ)

theorem normalized_twist_pos_iff_cleared (N : AnalyticAreaReturnNeighborhood c m T)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    0 < twistExpression z (N.normalizedCoefficients z) ↔
      0 < clearedTwist z (N.normalizedCoefficients z 0) (N.normalizedCoefficients z 2)
        (N.normalizedCoefficients z 3) :=
  twistExpression_pos_iff_cleared z _ _ _ _ hz hd (N.normalized_quadratic_constraint hdet z he hσ)

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

