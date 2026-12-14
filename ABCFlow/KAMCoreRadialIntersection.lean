/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreLocalAnalyticModel
import ABCFlow.RadialGraphIntersection

/-! The actual normal-form models at both certified cores satisfy the small
continuous radial-graph intersection property with the same map witnesses. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open Set Filter OrientedEllipticBasis NormalForm ComplexRealTaylor
open scoped Topology

def RadialIntersectionModelData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
    ‖z‖=1 ∧ 0<sigma N.areaDerivativeMatrix z ∧
    let f := N.normalizedAreaReturn z
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    let γ := twistExpression z (N.normalizedCoefficients z)
    ∃ I : ℂ → ℂ, I 0=0 ∧ AnalyticAt ℝ I 0 ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w) ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), H (I w)=w) ∧
      let K := I ∘ (f ∘ H)
      K 0=0 ∧ AnalyticAt ℝ K 0 ∧ (∀ w, fderiv ℝ K 0 w=z*w) ∧
        (H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H) ∧
        (∀ w, term K 0 2 w=0) ∧
        (∀ w, term K 0 3 w=Complex.I*z*(γ : ℂ)*w^2*star w) ∧
        InvariantDensityData H K ∧
        AnalyticMeasuredLocalEquivData K (ComplexJacobian.jacobian H) ∧
        SmallRadialIntersection K ∧
        ∃ C>0, ∃ r>0, ∀ w : ℂ, ‖w‖<r →
          ‖K w-(z*w+Complex.I*z*(γ : ℂ)*w^2*star w)‖≤C*‖w‖^4

theorem radialIntersectionModelData_of_local {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hL : LocalAnalyticModelData N) :
    RadialIntersectionModelData N := by
  obtain ⟨z,he,hn,hσ,I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hint,h2,h3,hD,hM,hB⟩ := hL
  exact ⟨z,he,hn,hσ,I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hint,h2,h3,hD,hM,
    smallRadialIntersection_of_localEquiv (coordinate_density_continuous _ _ _) hK0 hM,hB⟩

theorem core_i_radial_intersection_model_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧
        MeasuredCubicNormalFormData N ∧ LocalAnalyticModelData N ∧ RadialIntersectionModelData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL⟩ := core_i_local_analytic_model_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,radialIntersectionModelData_of_local N hL⟩

theorem core_ii_radial_intersection_model_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧
        MeasuredCubicNormalFormData N ∧ LocalAnalyticModelData N ∧ RadialIntersectionModelData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL⟩ := core_ii_local_analytic_model_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,radialIntersectionModelData_of_local N hL⟩

end ABCFlow.KAM

