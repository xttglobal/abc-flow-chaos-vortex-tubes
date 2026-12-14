/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIAffineNormalized
import ABCFlow.KAMCoreIIAffineBinding
import ABCFlow.KAMCoreIICoherentFromNominal
import ABCFlow.KAMCoherentStability

/-! Literal normalized Birkhoff interval at the same actual core-II return
neighborhood that carries its spectral data and physical KAM families. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIILiteralTwist
open OrientedEllipticBasis NormalForm

theorem literal_bound {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ)
      (1238586462637/100000000000))
    (hS : AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox)
    (hJ : EventJetData N)
    (hc : scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii))
    (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hnorm : ‖z‖ = 1) (hσ : 0 < sigma N.areaDerivativeMatrix z) :
    (120.3841759 : ℝ) ≤ twistExpression z (N.normalizedCoefficients z) ∧
      twistExpression z (N.normalizedCoefficients z) ≤ (122.6650401 : ℝ) := by
  obtain ⟨c⟩ := CoreIIAffinePhysical.coordinates_exist m hm
  obtain ⟨hA,hZ⟩ := SelectedLinear.selected_data N hm hT hS
  let x := CoreIIAffineInputs.actualInput N z c
  have hx := CoreIIAffineInputs.input_bounds N hm hT hA z (hZ z he hnorm hσ) c
  have ho : CoreIIAffineScaled.v1582 x ∈ CoreIIAffineScaled.observableBox := by
    exact CoreIIAffineBinding.observable_mem N hm z c
  have hv := CoreIIAffineScaled.literal_bound x hx ho
  have heval :
      (ExactCanonicalTwist.evaluate (CoreIIAffineEvent.G x) (CoreIIAffineEvent.P x)
        (CoreIIAffineEvent.Z x)).ratio = CoreIIAffineScaled.v1547 x :=
    CoreIIAffineNormalized.ratio_eq x
  rw [CoreIIAffineBinding.G_actual,CoreIIAffineBinding.Z_actual,
    CoreIIAffineBinding.packet_actual N hJ hc z c] at heval
  have hf := recordedFixedBox_subset_fluxBox .ii hm
  have hd : ∀ j : Fin 8, denominator z j ≠ 0 := fun j =>
    matrix_denominator_ne_zero core_ii_gap_gate N.areaDerivativeMatrix
      hS.area_det hS.trace_mem z he j
  rw [ExactCanonicalTwist.evaluate_ratio N hf hS.return_analytic hS.area_det
    z he hσ hnorm hd] at heval
  rw [← heval] at hv
  exact hv

theorem exists_literal_twist_and_physical_families :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0 < T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        CoherentPhysicalFamilies N ∧ OrbitallyStable .ii m ∧
        ∃ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ∧
          ‖z‖ = 1 ∧ 0 < sigma N.areaDerivativeMatrix z ∧
          (120.3841759 : ℝ) ≤ twistExpression z (N.normalizedCoefficients z) ∧
          twistExpression z (N.normalizedCoefficients z) ≤ (122.6650401 : ℝ) := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,hA,hO,hC,hR,hM,hL,hRad,hSec,hDisc⟩ :=
    core_ii_disc_return_exists
  have hf := recordedFixedBox_subset_fluxBox .ii hm
  have hModel : CoherentNonzeroModel N := by
    apply coherentNonzeroModel_of_radial N hf hRad
    intro z he hn hs
    exact (lt_of_lt_of_le (by norm_num : (0 : ℝ) < 120.3841759)
      (literal_bound N hm hT hS hJ hclose z he hn hs).1).ne'
  have hF := coherent_physical_families N hf hT hDisc hModel
  have hl : -2 < N.areaDerivativeMatrix.trace :=
    (show (-2 : ℝ) < (KAMCoreIIPrecise.traceBox.lo : ℝ) by
      norm_num [KAMCoreIIPrecise.traceBox]).trans_le hS.trace_mem.1
  have hu : N.areaDerivativeMatrix.trace < 2 :=
    hS.trace_mem.2.trans_lt (show (KAMCoreIIPrecise.traceBox.hi : ℝ) < (2 : ℝ) by
      norm_num [KAMCoreIIPrecise.traceBox])
  obtain ⟨z,he,hn,hs⟩ := oriented_eigenvalue_exists N.areaDerivativeMatrix hS.area_det hl hu
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hF,hF.orbitallyStable hf,z,he,hn,hs,
    literal_bound N hm hT hS hJ hclose z he hn hs⟩

end ABCFlow.KAM.CoreIILiteralTwist
