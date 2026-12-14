/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreDiscReturn

/-! Retain one radial model's multiplier, inverse, local homeomorphism,
section chart and annular extension. No independently selected model is mixed
into the existential witness. Nonzero twist is an explicit input here. -/

set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow.KAM
open OrientedEllipticBasis NormalForm ComplexRealTaylor Annular

def CoherentNonzeroModel {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
    ‖z‖ = 1 ∧ 0 < sigma N.areaDerivativeMatrix z ∧
    let f := N.normalizedAreaReturn z
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    let γ := twistExpression z (N.normalizedCoefficients z)
    ∃ I : ℂ → ℂ,
    let K := I ∘ (f ∘ H)
    ∃ e : OpenPartialHomeomorph ℂ ℂ, (e : ℂ → ℂ) = K ∧ (0 : ℂ) ∈ e.source ∧
      K 0 = 0 ∧
      ∃ C : NormalFormChartNeighborhood N z H I K,
      ∃ D : ExtensionData K (Complex.arg z) γ,
        SmallRadialIntersection K ∧ γ ≠ 0

theorem coherentNonzeroModel_of_radial {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c)
    (hModel : RadialIntersectionModelData N)
    (htwist : ∀ z : ℂ,
      Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z →
      ‖z‖ = 1 → 0 < sigma N.areaDerivativeMatrix z →
      twistExpression z (N.normalizedCoefficients z) ≠ 0) : CoherentNonzeroModel N := by
  obtain ⟨z,he,hn,hσ,I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hint,h2,h3,hDensity,hMeasured,hRadial,hRemainder⟩ := hModel
  let f := N.normalizedAreaReturn z
  let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
  let γ := twistExpression z (N.normalizedCoefficients z)
  let K := I ∘ (f ∘ H)
  have hH0 : H 0 = 0 := (coordinateChange_tangent z _ _).1
  have hHa : AnalyticAt ℝ H 0 := polynomialMap_analytic _ _ _ _
  have hconj : ∀ᶠ w in 𝓝 (0 : ℂ), H (K w) = N.normalizedAreaReturn z (H w) := hint
  obtain ⟨C⟩ := normalFormChartNeighborhood_exists N hm z hσ hHa hH0 hIa hIl hconj
  have hzα := polarPlus_arg_eq hn
  have hK1α : ∀ w, fderiv ℝ K 0 w = polarPlus (Complex.arg z : ℂ) * w := by
    intro w
    simpa only [hzα] using hK1 w
  have hK3α : ∀ w, term K 0 3 w = Complex.I * polarPlus (Complex.arg z : ℂ) * (γ : ℂ) * w^2 * star w := by
    intro w
    simpa only [hzα] using h3 w
  obtain ⟨D⟩ := exists_extension_data hKa hK0 hK1α h2 hK3α
  obtain ⟨e,heK,he0,_⟩ := hMeasured
  exact ⟨z,he,hn,hσ,I,e,heK,he0,hK0,C,D,hRadial,htwist z he hn hσ⟩

end ABCFlow.KAM

