/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSelectedSpectral
import ABCFlow.KAMSelectedNumeratorActual
import ABCFlow.KAMCoreRealNormalForm

/-! Actual selected A and Z bounds at the retained core-II witness. Numerical
raw Hessian and cubic membership are the only jet hypotheses. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.SelectedLinear
open OrientedEllipticBasis NormalForm
variable {m : Plane} {T : ℝ}

def SelectedData (N : AnalyticAreaReturnNeighborhood .ii m T) : Prop :=
  (∀ j, FluxJetBounds.Mem (N.rawColumn j) (SelectedNumerator.P.A j)) ∧
  (∀ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z →
    ‖z‖=1 → 0<sigma N.areaDerivativeMatrix z → z ∈ SelectedNumerator.Z)

theorem selected_data (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000))
    (hS : AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox) :
    SelectedData N := by
  refine ⟨selected_A_mem N hm hT hS.time_analytic.differentiableAt
    hS.return_analytic.differentiableAt,?_⟩
  intro z he hn hs
  exact selected_Z_mem N hS.area_det hS.trace_mem
    (upper_right_pos N hm hT hS.time_analytic.differentiableAt hS.return_analytic) he hn hs

theorem positive_nonzero_of_higher (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000))
    (hS : AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox)
    (hH : ∀ j, FluxJetBounds.Mem (N.rawHessian j) (SelectedNumerator.P.H j))
    (hK : ∀ j, FluxJetBounds.Mem (N.rawCubic j) (SelectedNumerator.P.K j))
    {z : ℂ}
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hn : ‖z‖=1) (hs : 0<sigma N.areaDerivativeMatrix z) :
    0 < N.actualTwistNumerator z ∧ twistExpression z (N.normalizedCoefficients z) ≠ 0 := by
  obtain ⟨hA,hZ⟩ := selected_data N hm hT hS
  have hp : SelectedNumerator.P.Mem N := ⟨hA,hH,hK⟩
  have hz := hZ z he hn hs
  refine ⟨SelectedNumerator.actual_numerator_positive N hm hS.return_analytic hp hz,?_⟩
  apply SelectedNumerator.actual_twist_nonzero N hm hS.return_analytic hp hz
    hS.area_det he hs hn
  intro j
  exact matrix_denominator_ne_zero core_ii_gap_gate N.areaDerivativeMatrix
    hS.area_det hS.trace_mem z he j

theorem core_ii_selected_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N ∧ RealCubicNormalFormData N ∧ SelectedData N := by
  obtain ⟨m,hm,T,hT,hp,hc,N,hS,hJ,hG,hA,hO,hC,hR⟩ :=
    core_ii_real_normal_form_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hc,N,hS,hJ,hG,hA,hO,hC,hR,selected_data N hm hT hS⟩

end ABCFlow.KAM.SelectedLinear
