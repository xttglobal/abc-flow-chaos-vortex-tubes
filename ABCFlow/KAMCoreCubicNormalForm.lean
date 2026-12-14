/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ActualCubicNormalForm
import ABCFlow.KAMActualTaylorCoefficients
import ABCFlow.KAMCoreOrientedCoordinates

/-! Both certified actual core neighborhoods have an actual analytic cubic
normal form with the displayed coefficient. The same neighborhood and oriented
multiplier are retained. Real twist, symplectic realization and tubes are treated separately. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open Set Filter OrientedEllipticBasis NormalForm ComplexRealTaylor
open scoped Topology

def CubicNormalFormData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
    ‖z‖=1 ∧ 0<sigma N.areaDerivativeMatrix z ∧
    let f := N.normalizedAreaReturn z
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    ∃ I : ℂ → ℂ, I 0=0 ∧ AnalyticAt ℝ I 0 ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w) ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), H (I w)=w) ∧
      let K := I ∘ (f ∘ H)
      K 0=0 ∧ AnalyticAt ℝ K 0 ∧ (∀ w, fderiv ℝ K 0 w=z*w) ∧
        (H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H) ∧
        (∀ w, term K 0 2 w=0) ∧
        (∀ w, term K 0 3 w=resonantExpression z (N.normalizedCoefficients z)*w^2*star w)

theorem cubicNormalFormData_of_oriented {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hO : OrientedAreaData N)
    (hden : ∀ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z →
      ∀ j : Fin 8, denominator z j ≠ 0) : CubicNormalFormData N := by
  obtain ⟨z,he,hn,hσ,_,_,_,h0,ha,hf⟩ := hO
  refine ⟨z,he,hn,hσ,?_⟩
  exact actual_cubic_normal_form ha h0 hf hn (hden z he)

theorem core_i_cubic_normal_form_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO⟩ := core_i_oriented_area_jet_neighborhood_exists
  refine ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,cubicNormalFormData_of_oriented N hO ?_⟩
  intro z he j
  exact matrix_denominator_ne_zero core_i_gap_gate N.areaDerivativeMatrix hS.area_det hS.trace_mem z he j

theorem core_ii_cubic_normal_form_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N ∧
        CubicNormalFormData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO⟩ := core_ii_oriented_area_jet_neighborhood_exists
  refine ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,cubicNormalFormData_of_oriented N hO ?_⟩
  intro z he j
  exact matrix_denominator_ne_zero core_ii_gap_gate N.areaDerivativeMatrix hS.area_det hS.trace_mem z he j

end ABCFlow.KAM

