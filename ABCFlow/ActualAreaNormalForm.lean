/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AreaTaylorConstraints
import ABCFlow.ResonantRealityAlgebra
import ABCFlow.ActualCubicNormalForm

/-! The actual analytic normal form of an area-preserving germ has a real
angular cubic coefficient. This does not assert that the polynomial coordinate
change is symplectic or that the coefficient is nonzero. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open ComplexRealTaylor Filter
open scoped Topology

def actualCoefficientVector (f : ℂ → ℂ) : Fin 4 → ℂ :=
  ![quadraticCoefficients f 0 0,quadraticCoefficients f 0 1,
    quadraticCoefficients f 0 2,cubicCoefficients f 0 1]

theorem actual_resonant_real_part_zero {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ w, fderiv ℝ f 0 w=z*w)
    (hdet : ∀ᶠ w in 𝓝 (0 : ℂ), (fderiv ℝ f w).toLinearMap.det=1)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    (star z*resonantExpression z (actualCoefficientVector f)).re=0 := by
  obtain ⟨hlin,hrad⟩ := ComplexJacobian.area_coefficient_constraints ha hf hdet
  exact resonant_real_part_zero z _ _ _ _ hz hd hlin hrad

theorem actual_resonant_eq_imaginary_twist {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ w, fderiv ℝ f 0 w=z*w)
    (hdet : ∀ᶠ w in 𝓝 (0 : ℂ), (fderiv ℝ f w).toLinearMap.det=1)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    resonantExpression z (actualCoefficientVector f)=
      Complex.I*z*(twistExpression z (actualCoefficientVector f) : ℂ) :=
  resonant_eq_imaginary_twist z _ hz (actual_resonant_real_part_zero ha hf hdet hz hd)

theorem actual_area_normal_form {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (h0 : f 0=0) (hf : ∀ v, fderiv ℝ f 0 v=z*v)
    (hdet : ∀ᶠ w in 𝓝 (0 : ℂ), (fderiv ℝ f w).toLinearMap.det=1)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    ∃ I : ℂ → ℂ, I 0=0 ∧ AnalyticAt ℝ I 0 ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w) ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), H (I w)=w) ∧
      let K := I ∘ (f ∘ H)
      K 0=0 ∧ AnalyticAt ℝ K 0 ∧ (∀ w, fderiv ℝ K 0 w=z*w) ∧
        (H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H) ∧
        (∀ w, term K 0 2 w=0) ∧
        (∀ w, term K 0 3 w=
          Complex.I*z*(twistExpression z (actualCoefficientVector f) : ℂ)*w^2*star w) := by
  obtain ⟨I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hinter,h2,h3⟩ := actual_cubic_normal_form ha h0 hf hz hd
  refine ⟨I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hinter,h2,?_⟩
  intro w
  have hr := actual_resonant_eq_imaginary_twist ha hf hdet hz hd
  change resonantExpression z ![quadraticCoefficients f 0 0,quadraticCoefficients f 0 1,
    quadraticCoefficients f 0 2,cubicCoefficients f 0 1]=_ at hr
  rw [h3,hr]

end ABCFlow.NormalForm

