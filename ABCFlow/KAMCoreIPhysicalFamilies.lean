/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIEventActual
import ABCFlow.KAMCoreINumeratorSign
import ABCFlow.EllipticSpectralGaps

/-! Concrete core-I twist and coherent physical KAM families. The actual
quarter witness, original section, event return neighborhood and physical
flow are retained throughout. The strict numerator is kernel certified. -/
set_option autoImplicit false
set_option maxHeartbeats 2000000
noncomputable section
namespace ABCFlow.KAM.CoreIPhysicalFamilies
open CoreINumerator CoreIEventActual OrientedEllipticBasis NormalForm

theorem spectral_gates :
    0 ≤ -Z.re.hi ∧ 0 ≤ Z.im.lo ∧ 0 ≤ Z.im.hi ∧
    Z.im.lo^2 ≤ 1-Z.re.lo^2 ∧ 1-Z.re.hi^2 ≤ Z.im.hi^2 := by
  decide +kernel

theorem upper_right_neg {b t : ℝ} (hit : CoreIQuarterModel.Hit b t)
    (N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t))
    (hS : AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox)
    (hJ : EventJetData N) : N.areaDerivativeMatrix 0 1 < 0 := by
  have hP := packet_mem hit N hJ
  have hp : ((P.A 1 0).hi : ℝ) < 0 := by
    exact_mod_cast (show (P.A 1 0).hi < 0 by decide +kernel)
  have hr : N.rawColumn 1 0 < 0 := (hP.1 1 0).2.trans_lt hp
  have hf := recordedFixedBox_subset_fluxBox .i (CoreIQuarterModel.recorded_mem hit)
  have hlin := congrFun (N.area_linear_canonical hf hS.return_analytic 1) 0
  change N.areaDerivativeMatrix 0 1 = density .i ![0,b] * N.rawColumn 1 0 at hlin
  rw [hlin]
  exact mul_neg_of_pos_of_neg (density_pos_on_fluxBox .i hf) hr

theorem spectral_mem {b t : ℝ} (hit : CoreIQuarterModel.Hit b t)
    (N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t))
    (hS : AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox)
    (hJ : EventJetData N) {z : ℂ}
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hnorm : ‖z‖ = 1) (hσ : 0 < sigma N.areaDerivativeMatrix z) : z ∈ Z := by
  have hB := upper_right_neg hit N hS hJ
  have hc := EllipticSpectralGaps.trace_of_quadratic N.areaDerivativeMatrix.trace z hnorm
    (EllipticSpectralGaps.eigenvalue_quadratic N.areaDerivativeMatrix hS.area_det z he)
  have ht' := congrArg Complex.re hc
  simp only [Complex.add_re, Complex.star_def, Complex.conj_re, Complex.ofReal_re] at ht'
  have hre : (Z.re.lo : ℝ) ≤ z.re ∧ z.re ≤ (Z.re.hi : ℝ) := by
    rcases hS.trace_mem with ⟨hl,hu⟩
    norm_num only [KAMCoreIPrecise.traceBox,Z,Rat.cast_div,Rat.cast_ofNat,Rat.cast_neg] at hl hu ⊢
    constructor <;> linarith
  have hy : 0 < z.im := by
    by_contra h
    have hy0 : z.im ≤ 0 := le_of_not_gt h
    change 0 < -(N.areaDerivativeMatrix 0 1) * z.im at hσ
    have hp := mul_nonpos_of_nonneg_of_nonpos (neg_nonneg.mpr hB.le) hy0
    linarith
  have hn : z.re^2+z.im^2=1 := by
    have h := Complex.normSq_eq_norm_sq z
    rw [hnorm,Complex.normSq_apply] at h
    nlinarith only [h]
  obtain ⟨ga,gL,gU,glo,ghi⟩ := spectral_gates
  have ha : (0 : ℝ) ≤ -(Z.re.hi : ℝ) := by exact_mod_cast ga
  have hL : (0 : ℝ) ≤ (Z.im.lo : ℝ) := by exact_mod_cast gL
  have hU : (0 : ℝ) ≤ (Z.im.hi : ℝ) := by exact_mod_cast gU
  have hl : (Z.im.lo : ℝ)^2 ≤ 1-(Z.re.lo : ℝ)^2 := by exact_mod_cast glo
  have hu : 1-(Z.re.hi : ℝ)^2 ≤ (Z.im.hi : ℝ)^2 := by exact_mod_cast ghi
  have hx0 : 0 ≤ -z.re := by linarith [hre.2]
  have habs : 0 ≤ -(Z.re.lo : ℝ) := by linarith [hre.1]
  have hsqlo := (sq_le_sq₀ ha hx0).mpr (show -(Z.re.hi : ℝ) ≤ -z.re by linarith [hre.2])
  have hsqhi := (sq_le_sq₀ hx0 habs).mpr (show -z.re ≤ -(Z.re.lo : ℝ) by linarith [hre.1])
  refine ⟨hre,⟨?_,?_⟩⟩
  · nlinarith only [hn,hl,hsqhi,hy,hL]
  · nlinarith only [hn,hu,hsqlo,hy,hU]

/-- No finite jet, spectral-box, twist, or invariant-circle premise remains. -/
theorem exists_coherent_physical_families :
    ∃ b t : ℝ, CoreIQuarterModel.Hit b t ∧ ![0,b] ∈ recordedFixedBox .i ∧
      0 < 4*t ∧ 4*t ∈ KAMCoreIC0.periodBox ∧
      scaledFlow (4*t) (chart .i ![0,b]) = chart .i ![0,b] + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t), CoherentPhysicalFamilies N := by
  obtain ⟨b,t,hit,hp,hT,hclose,N,hS,hJ,hRad,hDisc⟩ := CoreIQuarterModel.exists_model
  have hm := CoreIQuarterModel.recorded_mem hit
  have hf := recordedFixedBox_subset_fluxBox .i hm
  have hModel : CoherentNonzeroModel N := by
    apply coherentNonzeroModel_of_radial N hf hRad
    intro z he hn hσ
    apply SharedNumeratorCore.actual_twist_ne_zero N hm hS.return_analytic
      (flux_mem hit.1) (packet_mem hit N hJ) (spectral_mem hit N hS hJ he hn hσ)
      numerator_included (Or.inl target_positive) hS.area_det he hσ hn
    intro j
    exact matrix_denominator_ne_zero core_i_gap_gate N.areaDerivativeMatrix
      hS.area_det hS.trace_mem z he j
  exact ⟨b,t,hit,hm,hp,hT,hclose,N,coherent_physical_families N hf hT hDisc hModel⟩

end ABCFlow.KAM.CoreIPhysicalFamilies
