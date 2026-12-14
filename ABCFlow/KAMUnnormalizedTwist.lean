/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ActualReducedTwist
import ABCFlow.ScaledTwistNumerator
import ABCFlow.UnscaledEllipticCoordinates

/-! A polynomial scalar in actual area-map jets and the oriented multiplier.
No square-root or nonconstant division occurs in the defined inputs/numerator.
Its positive factor times the ORIGINAL twist is proved, not assumed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open LocalJet OrientedEllipticBasis NormalForm
variable {c : Core} {m : Plane} {T : ℝ}

/-- Input order: unnormalized c20, c02, d21. -/
def unnormalizedTwistInputs (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) : Fin 3 → ℂ :=
  let p := unscaledInverse N.areaDerivativeMatrix z 1
  let q := unscaledInverse N.areaDerivativeMatrix z Complex.I
  let H := fun u v => unscaledCoordinate N.areaDerivativeMatrix z
    (second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v)
  let K := fun u v w => unscaledCoordinate N.areaDerivativeMatrix z
    (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v w)
  ![(H p p-2*Complex.I*H p q-H q q)/8,
    (H p p+2*Complex.I*H p q-H q q)/8,
    (K p p p-Complex.I*K p p q+K p q q-Complex.I*K q q q)/16]

theorem unnormalizedTwistInputs_scaling (N : AnalyticAreaReturnNeighborhood c m T)
    (z : ℂ) (hσ : 0<sigma N.areaDerivativeMatrix z) :
    N.unnormalizedTwistInputs z 0=(scale N.areaDerivativeMatrix z:ℂ)^3*N.normalizedCoefficients z 0 ∧
    N.unnormalizedTwistInputs z 1=(scale N.areaDerivativeMatrix z:ℂ)^3*N.normalizedCoefficients z 2 ∧
    N.unnormalizedTwistInputs z 2=(scale N.areaDerivativeMatrix z:ℂ)^4*N.normalizedCoefficients z 3 := by
  rw [N.normalizedCoefficients_eq_areaInputs z hσ]
  dsimp [unnormalizedTwistInputs,areaCoefficientInputs]
  simp only [unscaled_second N.areaDerivativeMatrix z hσ,
    unscaled_third N.areaDerivativeMatrix z hσ]
  constructor
  · ring
  constructor <;> ring

def actualTwistNumerator (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) : ℝ :=
  scaledTwistNumerator (sigma N.areaDerivativeMatrix z) z
    (N.unnormalizedTwistInputs z 0) (N.unnormalizedTwistInputs z 1) (N.unnormalizedTwistInputs z 2)

theorem actualTwistNumerator_identity (N : AnalyticAreaReturnNeighborhood c m T)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    (sigma N.areaDerivativeMatrix z)^3*(Complex.normSq (z-1)*Complex.normSq (z^3-1))*
      twistExpression z (N.normalizedCoefficients z)=N.actualTwistNumerator z := by
  obtain ⟨ha,hc,hdc⟩ := N.unnormalizedTwistInputs_scaling z hσ
  have hs : scale N.areaDerivativeMatrix z ≠ 0 := (Real.sqrt_pos.mpr hσ).ne'
  have hsC : (scale N.areaDerivativeMatrix z:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hs
  have ha' : N.normalizedCoefficients z 0=N.unnormalizedTwistInputs z 0/
      (scale N.areaDerivativeMatrix z:ℂ)^3 := by
    apply (eq_div_iff (pow_ne_zero 3 hsC)).mpr
    rw [ha,mul_comm]
  have hc' : N.normalizedCoefficients z 2=N.unnormalizedTwistInputs z 1/
      (scale N.areaDerivativeMatrix z:ℂ)^3 := by
    apply (eq_div_iff (pow_ne_zero 3 hsC)).mpr
    rw [hc,mul_comm]
  have hd' : N.normalizedCoefficients z 3=N.unnormalizedTwistInputs z 2/
      (scale N.areaDerivativeMatrix z:ℂ)^4 := by
    apply (eq_div_iff (pow_ne_zero 4 hsC)).mpr
    rw [hdc,mul_comm]
  have ht := scaled_twist_identity (scale N.areaDerivativeMatrix z) hs z
    (N.normalizedCoefficients z 0) (N.normalizedCoefficients z 1)
    (N.normalizedCoefficients z 2) (N.normalizedCoefficients z 3)
    (N.unnormalizedTwistInputs z 0) (N.unnormalizedTwistInputs z 1) (N.unnormalizedTwistInputs z 2)
    hz hd (N.normalized_quadratic_constraint hdet z he hσ) ha' hc' hd'
  have hs2 : (scale N.areaDerivativeMatrix z)^2=sigma N.areaDerivativeMatrix z :=
    Real.sq_sqrt hσ.le
  have hs6 : (scale N.areaDerivativeMatrix z)^6=(sigma N.areaDerivativeMatrix z)^3 := by
    rw [show (6:ℕ)=2*3 from rfl,pow_mul,hs2]
  have hv : ![N.normalizedCoefficients z 0,N.normalizedCoefficients z 1,
      N.normalizedCoefficients z 2,N.normalizedCoefficients z 3]=N.normalizedCoefficients z := by
    ext j
    fin_cases j <;> rfl
  simpa only [hs6,hs2,hv,actualTwistNumerator] using ht

theorem actual_twist_ne_zero_iff_numerator (N : AnalyticAreaReturnNeighborhood c m T)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    twistExpression z (N.normalizedCoefficients z) ≠ 0 ↔ N.actualTwistNumerator z ≠ 0 := by
  rw [← N.actualTwistNumerator_identity hdet z he hσ hz hd]
  exact (mul_ne_zero_iff_left
    (mul_pos (pow_pos hσ 3) (twist_gap_product_pos z hz hd)).ne').symm

theorem actual_twist_pos_iff_numerator (N : AnalyticAreaReturnNeighborhood c m T)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    0 < twistExpression z (N.normalizedCoefficients z) ↔ 0 < N.actualTwistNumerator z := by
  rw [← N.actualTwistNumerator_identity hdet z he hσ hz hd]
  exact (mul_pos_iff_of_pos_left
    (mul_pos (pow_pos hσ 3) (twist_gap_product_pos z hz hd))).symm

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

