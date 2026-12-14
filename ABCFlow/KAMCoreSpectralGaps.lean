/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalSpectralGaps
import ABCFlow.KAMCoreEventJets

/-! Quantitative squared gap budgets at both actual certified cores.
These rational budgets are conservative. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set EllipticSpectralGaps

def squaredGapBudget : Core → Fin 4 → ℚ
  | .i => ![39/10, 14/100, 36/10, 54/100]
  | .ii => ![87/100, 274/100, 395/100, 344/100]

theorem core_i_gap_gate : Valid KAMCoreIPrecise.traceBox (squaredGapBudget .i) := by decide +kernel
theorem core_ii_gap_gate : Valid KAMCoreIIPrecise.traceBox (squaredGapBudget .ii) := by decide +kernel

def SpectralGapData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  ∀ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z →
    ∀ n : Fin 4, (squaredGapBudget c n : ℝ) ≤ ‖1-z^(n.val+1)‖^2

theorem core_i_spectral_event_gap_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ⟩ := core_i_area_spectral_event_neighborhood_exists
  refine ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,?_⟩
  intro z hz n
  exact core_i_gap_gate.matrix_gap_lower N.areaDerivativeMatrix hS.area_det hS.trace_mem z hz n

theorem core_ii_spectral_event_gap_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ⟩ := core_ii_area_spectral_event_neighborhood_exists
  refine ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,?_⟩
  intro z hz n
  exact core_ii_gap_gate.matrix_gap_lower N.areaDerivativeMatrix hS.area_det hS.trace_mem z hz n

end ABCFlow.KAM

