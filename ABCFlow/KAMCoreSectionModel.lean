/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreRadialIntersection
import ABCFlow.KAMReturnInvariantFamily
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-! Actual same-witness section charts and paired extensions at both cores.
The original twist expression is retained; its nonvanishing is a later input. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow.KAM
open OrientedEllipticBasis NormalForm ComplexRealTaylor Annular

theorem polarPlus_arg_eq {z : ℂ} (hz : ‖z‖=1) :
    polarPlus (Complex.arg z : ℂ)=z := by
  simpa only [polarPlus,hz,Complex.ofReal_one,one_mul]
    using Complex.norm_mul_exp_arg_mul_I z

def SectionModelData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
    ‖z‖=1 ∧ 0<sigma N.areaDerivativeMatrix z ∧
    let f := N.normalizedAreaReturn z
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    let γ := twistExpression z (N.normalizedCoefficients z)
    ∃ I : ℂ → ℂ,
    let K := I ∘ (f ∘ H)
    ∃ C : NormalFormChartNeighborhood N z H I K,
    ∃ D : ExtensionData K (Complex.arg z) γ, SmallRadialIntersection K

theorem sectionModelData_of_radial {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c)
    (hModel : RadialIntersectionModelData N) : SectionModelData N := by
  obtain ⟨z,he,hn,hσ,I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hint,h2,h3,hDensity,hMeasured,hRadial,hRemainder⟩ := hModel
  let f := N.normalizedAreaReturn z
  let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
  let γ := twistExpression z (N.normalizedCoefficients z)
  let K := I ∘ (f ∘ H)
  have hH0 : H 0=0 := (coordinateChange_tangent z _ _).1
  have hHa : AnalyticAt ℝ H 0 := polynomialMap_analytic _ _ _ _
  have hconj : ∀ᶠ w in 𝓝 (0 : ℂ), H (K w)=N.normalizedAreaReturn z (H w) := hint
  obtain ⟨C⟩ := normalFormChartNeighborhood_exists N hm z hσ hHa hH0 hIa hIl hconj
  have hzα := polarPlus_arg_eq hn
  have hK1α : ∀ w, fderiv ℝ K 0 w=polarPlus (Complex.arg z : ℂ)*w := by
    intro w
    simpa only [hzα] using hK1 w
  have hK3α : ∀ w, term K 0 3 w=Complex.I*polarPlus (Complex.arg z : ℂ)*(γ : ℂ)*w^2*star w := by
    intro w
    simpa only [hzα] using h3 w
  obtain ⟨D⟩ := exists_extension_data hKa hK0 hK1α h2 hK3α
  exact ⟨z,he,hn,hσ,I,C,D,hRadial⟩

theorem core_i_section_model_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m)=chart .i m+scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧
        MeasuredCubicNormalFormData N ∧ LocalAnalyticModelData N ∧
        RadialIntersectionModelData N ∧ SectionModelData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad⟩ :=
    core_i_radial_intersection_model_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,
    sectionModelData_of_radial N (recordedFixedBox_subset_fluxBox .i hm) hRad⟩

theorem core_ii_section_model_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m)=chart .ii m+scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧
        MeasuredCubicNormalFormData N ∧ LocalAnalyticModelData N ∧
        RadialIntersectionModelData N ∧ SectionModelData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad⟩ :=
    core_ii_radial_intersection_model_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,
    sectionModelData_of_radial N (recordedFixedBox_subset_fluxBox .ii hm) hRad⟩

end ABCFlow.KAM

