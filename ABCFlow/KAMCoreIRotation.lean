/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMRotationBounds
import ABCFlow.ScaledTrigInterval
import ABCFlow.KAMCoreIPreciseTrace
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIRotation
open Set KAM
open KAMCoreIC0 KAMCoreIC1
def rawScalarBox : RationalInterval := (Column2.paddedBox 1).mul
  (((Column1.paddedBox 0).mul (Column0.paddedBox 2)).add
    (((Column0.paddedBox 0).mul (Column1.paddedBox 2)).neg))
def traceBox : RationalInterval :=
  ((((RationalInterval.point 4).mul rawScalarBox).add (RationalInterval.point (-2))).pow 2).add
    (RationalInterval.point (-2))
theorem raw_scalar_mem (b : ℝ) (hb : b ∈ Family.bracket) (t : ℝ)
    (ht : t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta)) :
    quarterScalar b t ∈ rawScalarBox := by
  have h := RationalInterval.mul_mem (Column2.padded_mem b hb t ht 1)
    (RationalInterval.add_mem
      (RationalInterval.mul_mem (Column1.padded_mem b hb t ht 0) (Column0.padded_mem b hb t ht 2))
      (RationalInterval.neg_mem
        (RationalInterval.mul_mem (Column0.padded_mem b hb t ht 0) (Column1.padded_mem b hb t ht 2))))
  simpa only [quarterScalar,rawScalarBox,sub_eq_add_neg] using h
theorem raw_trace_mem (q : ℝ) (hq : q ∈ rawScalarBox) : (4*q-2)^2-2 ∈ traceBox := by
  have h := RationalInterval.add_mem (RationalInterval.pow_mem
    (RationalInterval.add_mem (RationalInterval.mul_mem (RationalInterval.mem_point 4) hq)
      (RationalInterval.mem_point (-2))) 2) (RationalInterval.mem_point (-2))
  simpa only [traceBox,Rat.cast_ofNat,Rat.cast_neg,sub_eq_add_neg] using h
theorem trace_included : traceBox.Included KAMCoreIPrecise.traceBox := by decide +kernel
def rotationBox : RationalInterval := ⟨(2349908823 : ℚ) / 5000000000, (4699817647 : ℚ) / 10000000000⟩

def argumentLower : RationalInterval :=
  (RationalInterval.point (2*rotationBox.lo)).mul TrigInterval.piBounds
def cosLower : ScaledInterval := ⟨-1132475335012185173, -1132475335012185172⟩
def cosineLower : RationalInterval := cosLower.toRational 1152921504606846976
theorem cosineLower_included :
    (TrigInterval.reducedCos 32 argumentLower (0) true).Included cosineLower := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 argumentLower (0)
    true cosLower (by decide +kernel : 0 < 1152921504606846976)).mpr
  decide +kernel
theorem cosineLower_mem : Real.cos (2*Real.pi*(rotationBox.lo : ℝ)) ∈ cosineLower := by
  have h := RationalInterval.mul_mem (RationalInterval.mem_point (2*rotationBox.lo)) TrigInterval.pi_mem
  have hx : 2*Real.pi*(rotationBox.lo : ℝ) ∈ argumentLower := by
    convert! h using 1 <;> push_cast <;> ring
  exact RationalInterval.mem_of_included cosineLower_included
    (TrigInterval.reducedCos_mem 32 hx (0) true)

def argumentUpper : RationalInterval :=
  (RationalInterval.point (2*rotationBox.hi)).mul TrigInterval.piBounds
def cosUpper : ScaledInterval := ⟨-1132475335148006090, -1132475335148006089⟩
def cosineUpper : RationalInterval := cosUpper.toRational 1152921504606846976
theorem cosineUpper_included :
    (TrigInterval.reducedCos 32 argumentUpper (0) true).Included cosineUpper := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 argumentUpper (0)
    true cosUpper (by decide +kernel : 0 < 1152921504606846976)).mpr
  decide +kernel
theorem cosineUpper_mem : Real.cos (2*Real.pi*(rotationBox.hi : ℝ)) ∈ cosineUpper := by
  have h := RationalInterval.mul_mem (RationalInterval.mem_point (2*rotationBox.hi)) TrigInterval.pi_mem
  have hx : 2*Real.pi*(rotationBox.hi : ℝ) ∈ argumentUpper := by
    convert! h using 1 <;> push_cast <;> ring
  exact RationalInterval.mem_of_included cosineUpper_included
    (TrigInterval.reducedCos_mem 32 hx (0) true)

theorem rotation_gate : traceBox.hi/2 ≤ cosineLower.lo ∧ cosineUpper.hi ≤ traceBox.lo/2 := by
  decide +kernel
theorem rotation_mem (tr : ℝ) (htr : tr ∈ traceBox) : unorientedRotation tr ∈ rotationBox := by
  have hL : (cosineUpper.hi : ℝ) ≤ (traceBox.lo : ℝ)/2 := by exact_mod_cast rotation_gate.2
  have hU : (traceBox.hi : ℝ)/2 ≤ (cosineLower.lo : ℝ) := by exact_mod_cast rotation_gate.1
  apply unorientedRotation_mem_of_cos_bounds tr (rotationBox.lo : ℝ) (rotationBox.hi : ℝ)
  · norm_num [rotationBox]
  · norm_num [rotationBox]
  · norm_num [rotationBox]
  · exact cosineUpper_mem.2.trans (hL.trans (by linarith [htr.1]))
  · exact (show tr/2 ≤ (traceBox.hi : ℝ)/2 by linarith [htr.2]).trans
      (hU.trans cosineLower_mem.1)

theorem core_i_rotation_return_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ (τ : Plane → ℝ) (P : Plane → Plane),
        τ m=T ∧ P m=m ∧ AnalyticAt ℝ τ m ∧ AnalyticAt ℝ P m ∧
        ReturnEquation .i τ P m ∧ (fderiv ℝ P m).toLinearMap.det=1 ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap) ∈ KAMCoreIPrecise.traceBox ∧
        unorientedRotation (Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P m).toLinearMap)) ∈ rotationBox := by
  obtain ⟨b,hb,t,ht,hx,hz,hp,hT,hclose⟩ := core_i_quarter_hit_exists
  have hm : ![0,b] ∈ recordedFixedBox .i := by
    constructor
    · change ((recordedFixedA .i).lo : ℝ) ≤ 0 ∧ 0 ≤ ((recordedFixedA .i).hi : ℝ)
      norm_num [recordedFixedA]
    · exact hb
  have hf := recordedFixedBox_subset_fluxBox .i hm
  obtain ⟨τ,P,hτ,hP,haτ,haP,he,hd⟩ := exists_analytic_return_germ .i ![0,b] (4*t) hf hclose
  have hn : scaledField (chart .i ![0,b]) 0 ≠ 0 := normal_field_ne_zero_on_fluxBox .i hf
  have htrace := core_i_return_trace ![0,b] (4*t) τ P
    haτ.differentiableAt haP.differentiableAt hτ hP he hn
  rw [core_i_spatial_trace b t hx hz, quarterCubic_eq_scalar] at htrace
  have hbound : Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P ![0,b]).toLinearMap) ∈ traceBox := by
    rw [htrace]
    exact raw_trace_mem (quarterScalar b t) (raw_scalar_mem b hb t ht)
  exact ⟨![0,b],hm,4*t,hT,hp,hclose,τ,P,hτ,hP,haτ,haP,he,hd,
    RationalInterval.mem_of_included trace_included hbound,rotation_mem _ hbound⟩

theorem core_i_rotation_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AnalyticAt ℝ N.time m ∧ AnalyticAt ℝ N.returnMap m ∧
        (fderiv ℝ N.returnMap m).toLinearMap.det=1 ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap) ∈ KAMCoreIPrecise.traceBox ∧
        unorientedRotation (Matrix.trace (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap)) ∈ rotationBox := by
  obtain ⟨m,hm,T,hT,hp,hc,τ,P,hτ,hP,haτ,haP,he,hd,ht,hr⟩ := core_i_rotation_return_exists
  obtain ⟨N,hNt,hNP⟩ := exists_analytic_area_return_neighborhood_of_germ
    .i m T τ P (recordedFixedBox_subset_fluxBox .i hm) hp hτ hP haτ haP he
  refine ⟨m,hm,T,hT,hp,hc,N,?_,?_,?_,?_,?_⟩
  · simpa only [hNt] using haτ
  · simpa only [hNP] using haP
  · simpa only [hNP] using hd
  · simpa only [hNP] using ht
  · simpa only [hNP] using hr
end ABCFlow.KAMCoreIRotation
