/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterHigher
import ABCFlow.KAMCoherentPhysicalFamilies
import ABCFlow.KAMSharedActualNumerator

/-! Retain the actual quarter hit through the full existing analytic KAM
machinery. A single neighborhood carries the spectral/event data, radial
model and first-return disc. The finite actual-jet and numerator obligations
remain explicit in the final consumer. No new analytic theorem is rebuilt. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIQuarterModel
open Set KAMCoreIC0 KAMCoreIC1 OrientedEllipticBasis NormalForm

def Hit (b t : ℝ) : Prop :=
  b ∈ Family.bracket ∧
  t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta) ∧
  scaledFlow t (chart .i ![0,b]) 0 = 0 ∧ scaledFlow t (chart .i ![0,b]) 2 = 1/2

theorem recorded_mem {b t : ℝ} (h : Hit b t) : ![0,b] ∈ recordedFixedBox .i := by
  constructor
  · change ((recordedFixedA .i).lo : ℝ) ≤ 0 ∧ 0 ≤ ((recordedFixedA .i).hi : ℝ)
    norm_num [recordedFixedA]
  · exact h.1

/-- The construction starts with the retained quarter witness, rather than
choosing a second core from a weaker existential theorem. -/
theorem exists_model :
    ∃ b t : ℝ, Hit b t ∧ 0 < 4*t ∧ 4*t ∈ periodBox ∧
      scaledFlow (4*t) (chart .i ![0,b]) = chart .i ![0,b] + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t),
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ RadialIntersectionModelData N ∧
        Nonempty (LocalDiscReturnNeighborhood N) := by
  obtain ⟨b,hb,t,ht,hx,hz,hp,hT,hclose⟩ := core_i_quarter_hit_exists
  have hit : Hit b t := ⟨hb,ht,hx,hz⟩
  have hm := recorded_mem hit
  have hf := recordedFixedBox_subset_fluxBox .i hm
  obtain ⟨τ,P,hτ,hP,haτ,haP,he,hd⟩ := exists_analytic_return_germ .i ![0,b] (4*t) hf hclose
  have hn : scaledField (chart .i ![0,b]) 0 ≠ 0 := normal_field_ne_zero_on_fluxBox .i hf
  have htrace := core_i_return_trace ![0,b] (4*t) τ P
    haτ.differentiableAt haP.differentiableAt hτ hP he hn
  rw [core_i_spatial_trace b t hx hz, quarterCubic_eq_scalar] at htrace
  have hbound : Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P ![0,b]).toLinearMap) ∈
      KAMCoreIRotation.traceBox := by
    rw [htrace]
    exact KAMCoreIRotation.raw_trace_mem (quarterScalar b t)
      (KAMCoreIRotation.raw_scalar_mem b hb t ht)
  have hprecise := RationalInterval.mem_of_included KAMCoreIRotation.trace_included hbound
  have hrot := KAMCoreIRotation.rotation_mem _ hbound
  obtain ⟨N,hNt,hNP⟩ := exists_analytic_area_return_neighborhood_of_germ
    .i ![0,b] (4*t) τ P hf hp hτ hP haτ haP he
  have hNtA : AnalyticAt ℝ N.time ![0,b] := by simpa only [hNt] using haτ
  have hNPA : AnalyticAt ℝ N.returnMap ![0,b] := by simpa only [hNP] using haP
  have hNd : (fderiv ℝ N.returnMap ![0,b]).toLinearMap.det = 1 := by simpa only [hNP] using hd
  have htr : N.rawDerivativeMatrix.trace ∈ KAMCoreIPrecise.traceBox := by
    simpa only [AnalyticAreaReturnNeighborhood.rawDerivativeMatrix, hNP] using hprecise
  have hrotation : unorientedRotation N.rawDerivativeMatrix.trace ∈ KAMCoreIRotation.rotationBox := by
    simpa only [AnalyticAreaReturnNeighborhood.rawDerivativeMatrix, hNP] using hrot
  have hlo : -2 < N.rawDerivativeMatrix.trace :=
    (show (-2 : ℝ) < (KAMCoreIPrecise.traceBox.lo : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox]).trans_le htr.1
  have hhi : N.rawDerivativeMatrix.trace < -19/10 :=
    htr.2.trans_lt (show (KAMCoreIPrecise.traceBox.hi : ℝ) < (-19/10 : ℝ) by
      norm_num [KAMCoreIPrecise.traceBox])
  have hdet : N.rawDerivativeMatrix.det = 1 := by
    change (LinearMap.toMatrix' (fderiv ℝ N.returnMap ![0,b]).toLinearMap).det = 1
    rwa [LinearMap.det_toMatrix']
  have hS : AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox := by
    apply areaSpectralData_of_raw N hf KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox
      hNtA hNPA hNd htr hrotation hlo (by linarith)
    intro z hz' n hn' hn''
    exact matrix_nonresonance_six_negative N.rawDerivativeMatrix hdet hlo hhi z hz' n hn' hn''
  have hJ := eventJetData_of_neighborhood N hf hclose hNtA hNPA
  have hden : ∀ z : ℂ,
      Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z →
      ∀ j : Fin 8, denominator z j ≠ 0 := by
    intro z hz' j
    exact matrix_denominator_ne_zero core_i_gap_gate N.areaDerivativeMatrix
      hS.area_det hS.trace_mem z hz' j
  have hO := orientedAreaData_of_matrix N hS.area_det
    (by rw [hS.trace_eq]; exact hlo) (by rw [hS.trace_eq]; linarith)
  have hR := realCubicNormalFormData_of_oriented N hO hden
  have hL := localAnalyticModelData_of_real N hR
  exact ⟨b,t,hit,hp,hT,hclose,N,hS,hJ,
    radialIntersectionModelData_of_local N hL,localDiscReturnNeighborhood_exists N hf hp⟩

/-- Once actual raw-jet and oriented multiplier memberships are supplied,
only the literal rational numerator gate is needed for the complete coherent
physical-family conclusion. The quarter witness is retained in the result. -/
theorem physical_families_of_finite_inputs
    (G : Fin 6 → RationalInterval) (P : CanonicalPacketBounds.Packet)
    (Z : RationalComplexBox) (I : RationalInterval)
    (hG : ∀ b t, Hit b t → ∀ j, FluxDensityBounds.values .i ![0,b] j ∈ G j)
    (hP : ∀ b t, Hit b t →
      ∀ N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t),
      AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox →
      EventJetData N → P.Mem N)
    (hZ : ∀ b t, Hit b t →
      ∀ N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t),
      AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox →
      ∀ z : ℂ, Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z →
      ‖z‖ = 1 → 0 < sigma N.areaDerivativeMatrix z → z ∈ Z)
    (hI : (SharedNumeratorCore.evaluate (SharedNumeratorCore.mkContext .i G) P Z).numerator.Included I)
    (hsign : 0 < I.lo ∨ I.hi < 0) :
    ∃ b t : ℝ, Hit b t ∧ ![0,b] ∈ recordedFixedBox .i ∧
      0 < 4*t ∧ 4*t ∈ periodBox ∧
      scaledFlow (4*t) (chart .i ![0,b]) = chart .i ![0,b] + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t), CoherentPhysicalFamilies N := by
  obtain ⟨b,t,hit,hp,hT,hclose,N,hS,hJ,hRad,hDisc⟩ := exists_model
  have hm := recorded_mem hit
  have hf := recordedFixedBox_subset_fluxBox .i hm
  have hModel : CoherentNonzeroModel N := by
    apply coherentNonzeroModel_of_radial N hf hRad
    intro z he hn hσ
    apply SharedNumeratorCore.actual_twist_ne_zero N hm hS.return_analytic
      (hG b t hit) (hP b t hit N hS hJ) (hZ b t hit N hS z he hn hσ)
      hI hsign hS.area_det he hσ hn
    intro j
    exact matrix_denominator_ne_zero core_i_gap_gate N.areaDerivativeMatrix
      hS.area_det hS.trace_mem z he j
  exact ⟨b,t,hit,hm,hp,hT,hclose,N,coherent_physical_families N hf hT hDisc hModel⟩

end ABCFlow.KAM.CoreIQuarterModel

