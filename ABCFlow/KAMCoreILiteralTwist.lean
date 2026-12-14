/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIAffineNormalized
import ABCFlow.KAMCoreIPhysicalFamilies
import ABCFlow.KAMCoherentStability

/-! Literal normalized Birkhoff interval at the retained core-I periodic
orbit. The interval is for the actual oriented area-normalized return map;
the same witnesses retain the physical KAM families and orbital stability. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreILiteralTwist
open OrientedEllipticBasis NormalForm

theorem literal_bound {b t : ℝ} (hit : CoreIQuarterModel.Hit b t)
    (N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t))
    (hS : AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox)
    (hJ : EventJetData N) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hnorm : ‖z‖ = 1) (hσ : 0 < sigma N.areaDerivativeMatrix z) :
    (4.578207275 : ℝ) ≤ twistExpression z (N.normalizedCoefficients z) ∧
      twistExpression z (N.normalizedCoefficients z) ≤ (4.578207278 : ℝ) := by
  have hv := CoreIAffineScaled.literal_bound (CoreIAffine.actualInput b t)
    (CoreIAffine.actual_input_bounds hit)
  have heval := CoreIAffineNormalized.ratio_eq (CoreIAffine.actualInput b t)
  rw [CoreIAffineNormalized.G_actual,CoreIAffineEvent.packet_actual hit N hJ] at heval
  have hm := recordedFixedBox_subset_fluxBox .i (CoreIQuarterModel.recorded_mem hit)
  have hd : ∀ j : Fin 8, NormalForm.denominator z j ≠ 0 := fun j =>
    matrix_denominator_ne_zero core_i_gap_gate N.areaDerivativeMatrix
      hS.area_det hS.trace_mem z he j
  rw [ExactCanonicalTwist.upper_branch_ratio N hm hS.return_analytic hS.area_det
    (CoreIPhysicalFamilies.upper_right_neg hit N hS hJ) z he hσ hnorm hd] at heval
  rw [← heval] at hv
  exact hv

theorem exists_literal_twist_and_physical_families :
    ∃ b t : ℝ, CoreIQuarterModel.Hit b t ∧ ![0,b] ∈ recordedFixedBox .i ∧
      0 < 4*t ∧ 4*t ∈ KAMCoreIC0.periodBox ∧
      scaledFlow (4*t) (chart .i ![0,b]) = chart .i ![0,b] + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t),
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        CoherentPhysicalFamilies N ∧ OrbitallyStable .i ![0,b] ∧
        ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
          ‖z‖ = 1 ∧ 0 < sigma N.areaDerivativeMatrix z ∧
          (4.578207275 : ℝ) ≤ twistExpression z (N.normalizedCoefficients z) ∧
          twistExpression z (N.normalizedCoefficients z) ≤ (4.578207278 : ℝ) := by
  obtain ⟨b,t,hit,hp,hT,hclose,N,hS,hJ,hRad,hDisc⟩ := CoreIQuarterModel.exists_model
  have hm := CoreIQuarterModel.recorded_mem hit
  have hf := recordedFixedBox_subset_fluxBox .i hm
  have hModel : CoherentNonzeroModel N := by
    apply coherentNonzeroModel_of_radial N hf hRad
    intro z he hn hs
    exact (lt_of_lt_of_le (by norm_num : (0 : ℝ) < 4.578207275)
      (literal_bound hit N hS hJ z he hn hs).1).ne'
  have hF := coherent_physical_families N hf hT hDisc hModel
  have hl : -2 < N.areaDerivativeMatrix.trace :=
    (show (-2 : ℝ) < (KAMCoreIPrecise.traceBox.lo : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox]).trans_le hS.trace_mem.1
  have hu : N.areaDerivativeMatrix.trace < 2 :=
    hS.trace_mem.2.trans_lt (show (KAMCoreIPrecise.traceBox.hi : ℝ) < (2 : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox])
  obtain ⟨z,he,hn,hs⟩ := oriented_eigenvalue_exists N.areaDerivativeMatrix hS.area_det hl hu
  exact ⟨b,t,hit,hm,hp,hT,hclose,N,hS,hF,hF.orbitallyStable hf,z,he,hn,hs,
    literal_bound hit N hS hJ z he hn hs⟩

end ABCFlow.KAM.CoreILiteralTwist
