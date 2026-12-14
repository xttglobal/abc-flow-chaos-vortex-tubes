/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMNormalizedAreaReturn
import ABCFlow.KAMCoreAreaJets

/-! Both actual cores acquire an oriented area-normalized analytic complex
return germ. The same neighborhood retains all previously proved spectral,
event and area-jet data. Nonlinear coefficient and conditioning gates are treated separately. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open Set OrientedEllipticBasis

def OrientedAreaData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
    ‖z‖=1 ∧ 0<sigma N.areaDerivativeMatrix z ∧
    (basisMatrix N.areaDerivativeMatrix z).det=1 ∧
    basisMatrix N.areaDerivativeMatrix z * inverseMatrix N.areaDerivativeMatrix z=1 ∧
    inverseMatrix N.areaDerivativeMatrix z * basisMatrix N.areaDerivativeMatrix z=1 ∧
    N.normalizedAreaReturn z 0=0 ∧ AnalyticAt ℝ (N.normalizedAreaReturn z) 0 ∧
    ∀ w : ℂ, fderiv ℝ (N.normalizedAreaReturn z) 0 w=z*w

theorem orientedAreaData_of_matrix {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T)
    (hd : N.areaDerivativeMatrix.det=1)
    (hl : -2<N.areaDerivativeMatrix.trace) (hu : N.areaDerivativeMatrix.trace<2) :
    OrientedAreaData N := by
  obtain ⟨z,hz,hn,hσ⟩ := oriented_eigenvalue_exists N.areaDerivativeMatrix hd hl hu
  obtain ⟨hi,hi'⟩ := inverse_identities N.areaDerivativeMatrix z hσ
  exact ⟨z,hz,hn,hσ,basisMatrix_det N.areaDerivativeMatrix z hσ,hi,hi',
    N.normalizedAreaReturn_zero z,N.normalizedAreaReturn_analytic z,
    N.normalizedAreaReturn_first hd z hz hσ⟩

theorem core_i_oriented_area_jet_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA⟩ := core_i_spectral_event_area_jet_neighborhood_exists
  have hl : -2<N.areaDerivativeMatrix.trace :=
    (show (-2 : ℝ)<(KAMCoreIPrecise.traceBox.lo : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox]).trans_le hS.trace_mem.1
  have hu : N.areaDerivativeMatrix.trace<2 :=
    hS.trace_mem.2.trans_lt (show (KAMCoreIPrecise.traceBox.hi : ℝ)<(2 : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox])
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,orientedAreaData_of_matrix N hS.area_det hl hu⟩

theorem core_ii_oriented_area_jet_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N ∧ OrientedAreaData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA⟩ := core_ii_spectral_event_area_jet_neighborhood_exists
  have hl : -2<N.areaDerivativeMatrix.trace :=
    (show (-2 : ℝ)<(KAMCoreIIPrecise.traceBox.lo : ℝ) by
      norm_num [KAMCoreIIPrecise.traceBox]).trans_le hS.trace_mem.1
  have hu : N.areaDerivativeMatrix.trace<2 :=
    hS.trace_mem.2.trans_lt (show (KAMCoreIIPrecise.traceBox.hi : ℝ)<(2 : ℝ) by
      norm_num [KAMCoreIIPrecise.traceBox])
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,orientedAreaData_of_matrix N hS.area_det hl hu⟩

end ABCFlow.KAM

