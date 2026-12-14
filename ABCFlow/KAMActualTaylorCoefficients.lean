/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ComplexTaylorCoefficients
import ABCFlow.KAMCoreNormalFormBounds

/-! Bind the four displayed normal-form inputs to actual Taylor coefficients
of the same oriented normalized return germ. Their homogeneous series identity
and their expression in actual area derivatives are proved. Identification of
the displayed resonant expression with a symplectic normal form remains separate. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open LocalJet OrientedEllipticBasis ComplexRealTaylor
variable {c : Core} {m : Plane} {T : ℝ}

def normalizedCoefficients (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) : Fin 4 → ℂ :=
  let Q := quadraticCoefficients (N.normalizedAreaReturn z) 0
  let K := cubicCoefficients (N.normalizedAreaReturn z) 0
  ![Q 0,Q 1,Q 2,K 1]

def areaCoefficientInputs (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) : Fin 4 → ℂ :=
  let p := inverseCoordinateCLM N.areaDerivativeMatrix z 1
  let q := inverseCoordinateCLM N.areaDerivativeMatrix z Complex.I
  let H := fun u v => coordinateCLM N.areaDerivativeMatrix z
    (second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v)
  let K := fun u v w => coordinateCLM N.areaDerivativeMatrix z
    (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v w)
  ![(H p p-2*Complex.I*H p q-H q q)/8,
    (H p p+H q q)/4,
    (H p p+2*Complex.I*H p q-H q q)/8,
    (K p p p-Complex.I*K p p q+K p q q-Complex.I*K q q q)/16]

theorem normalizedAreaReturn_second (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (u v : ℂ) :
    second (N.normalizedAreaReturn z) 0 u v = coordinateCLM N.areaDerivativeMatrix z
      (second (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
        (inverseCoordinateCLM N.areaDerivativeMatrix z u)
        (inverseCoordinateCLM N.areaDerivativeMatrix z v)) := by
  have he : (fun j : Fin 2 => inverseCoordinateCLM N.areaDerivativeMatrix z (![u,v] j)) =
      ![inverseCoordinateCLM N.areaDerivativeMatrix z u,inverseCoordinateCLM N.areaDerivativeMatrix z v] := by
    ext j
    fin_cases j <;> rfl
  rw [second_eq_iterated,N.normalizedAreaReturn_iterated z hσ 2 (by decide),he,← second_eq_iterated]

theorem normalizedAreaReturn_third (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (u v w : ℂ) :
    third (N.normalizedAreaReturn z) 0 u v w = coordinateCLM N.areaDerivativeMatrix z
      (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
        (inverseCoordinateCLM N.areaDerivativeMatrix z u)
        (inverseCoordinateCLM N.areaDerivativeMatrix z v)
        (inverseCoordinateCLM N.areaDerivativeMatrix z w)) := by
  have he : (fun j : Fin 3 => inverseCoordinateCLM N.areaDerivativeMatrix z (![u,v,w] j)) =
      ![inverseCoordinateCLM N.areaDerivativeMatrix z u,inverseCoordinateCLM N.areaDerivativeMatrix z v,
        inverseCoordinateCLM N.areaDerivativeMatrix z w] := by
    ext j
    fin_cases j <;> rfl
  rw [third_eq_iterated,N.normalizedAreaReturn_iterated z hσ 3 (by decide),he,← third_eq_iterated]

theorem normalizedCoefficients_eq_areaInputs (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ)
    (hσ : 0<sigma N.areaDerivativeMatrix z) :
    N.normalizedCoefficients z=N.areaCoefficientInputs z := by
  simp only [normalizedCoefficients,quadraticCoefficients,cubicCoefficients,areaCoefficientInputs,
    N.normalizedAreaReturn_second z hσ,N.normalizedAreaReturn_third z hσ] <;> rfl

theorem normalizedCoefficients_series (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) :
    ∃ p : FormalMultilinearSeries ℝ ℂ ℂ, HasFPowerSeriesAt (N.normalizedAreaReturn z) p 0 ∧
      (∀ w : ℂ, p 2 (fun _ => w) = N.normalizedCoefficients z 0*w^2 +
        N.normalizedCoefficients z 1*w*star w + N.normalizedCoefficients z 2*(star w)^2) ∧
      (∀ w : ℂ, p 3 (fun _ => w) = cubicCoefficients (N.normalizedAreaReturn z) 0 0*w^3 +
        N.normalizedCoefficients z 3*w^2*star w +
        cubicCoefficients (N.normalizedAreaReturn z) 0 2*w*(star w)^2 +
        cubicCoefficients (N.normalizedAreaReturn z) 0 3*(star w)^3) := by
  obtain ⟨p,hp⟩ := N.normalizedAreaReturn_analytic z
  exact ⟨p,hp,quadratic_series hp,cubic_series hp⟩

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

namespace ABCFlow.KAM.AreaSpectralData
open OrientedEllipticBasis NormalForm

theorem core_i_actual_taylor_expression_mem {m : Plane} {T : ℝ}
    {N : AnalyticAreaReturnNeighborhood .i m T}
    (hS : AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox)
    (z : ℂ) (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z)
    {Z : RationalComplexBox} (hz : z ∈ Z) {B : Fin 4 → RationalComplexBox}
    (hC : ∀ j, N.normalizedCoefficients z j ∈ B j) :
    twistExpression z (N.normalizedCoefficients z) ∈ twistExpressionBox Z B (squaredGapBudget .i) :=
  hS.core_i_expression_mem z he hz hC

theorem core_ii_actual_taylor_expression_mem {m : Plane} {T : ℝ}
    {N : AnalyticAreaReturnNeighborhood .ii m T}
    (hS : AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox)
    (z : ℂ) (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z)
    {Z : RationalComplexBox} (hz : z ∈ Z) {B : Fin 4 → RationalComplexBox}
    (hC : ∀ j, N.normalizedCoefficients z j ∈ B j) :
    twistExpression z (N.normalizedCoefficients z) ∈ twistExpressionBox Z B (squaredGapBudget .ii) :=
  hS.core_ii_expression_mem z he hz hC

end ABCFlow.KAM.AreaSpectralData

