/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreRealNormalForm
import ABCFlow.NormalFormMeasureNeighborhood

/-! The same actual inverse and cubic normal form carry a preserved weighted
measure on a justified local source neighborhood at each certified core. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open Set Filter OrientedEllipticBasis NormalForm ComplexRealTaylor
open scoped Topology

def MeasuredCubicNormalFormData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
    ‖z‖=1 ∧ 0<sigma N.areaDerivativeMatrix z ∧
    (star z*resonantExpression z (N.normalizedCoefficients z)).re=0 ∧
    let f := N.normalizedAreaReturn z
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    ∃ I : ℂ → ℂ, I 0=0 ∧ AnalyticAt ℝ I 0 ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w) ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), H (I w)=w) ∧
      let K := I ∘ (f ∘ H)
      K 0=0 ∧ AnalyticAt ℝ K 0 ∧ (∀ w, fderiv ℝ K 0 w=z*w) ∧
        (H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H) ∧
        (∀ w, term K 0 2 w=0) ∧
        (∀ w, term K 0 3 w=
          Complex.I*z*(twistExpression z (N.normalizedCoefficients z) : ℂ)*w^2*star w) ∧
        InvariantDensityData H K ∧ LocalWeightedAreaData K (ComplexJacobian.jacobian H)

theorem measuredCubicNormalFormData_of_real {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hR : RealCubicNormalFormData N) :
    MeasuredCubicNormalFormData N := by
  obtain ⟨z,he,hn,hσ,hr,I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hint,h2,h3,hD⟩ := hR
  exact ⟨z,he,hn,hσ,hr,I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hint,h2,h3,hD,
    localWeightedAreaData_of_invariantDensity hKa hK0 hK1 hn hD⟩

theorem core_i_measured_normal_form_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧ MeasuredCubicNormalFormData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR⟩ := core_i_real_normal_form_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,measuredCubicNormalFormData_of_real N hR⟩

theorem core_ii_measured_normal_form_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧ MeasuredCubicNormalFormData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR⟩ := core_ii_real_normal_form_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,measuredCubicNormalFormData_of_real N hR⟩

end ABCFlow.KAM

