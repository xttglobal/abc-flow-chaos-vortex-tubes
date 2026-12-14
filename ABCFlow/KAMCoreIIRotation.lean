/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMRotationBounds
import ABCFlow.ScaledTrigInterval
import ABCFlow.KAMCoreIIPreciseNeighborhood
set_option autoImplicit false
set_option maxHeartbeats 16000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.KAMCoreIIRotation
open Set KAM
def traceBox : RationalInterval := KAMCoreIIPrecise.traceBox
def rotationBox : RationalInterval := ⟨(1553327 : ℚ) / 10000000, (776671 : ℚ) / 5000000⟩

def argumentLower : RationalInterval :=
  (RationalInterval.point (2*rotationBox.lo)).mul TrigInterval.piBounds
def cosLower : ScaledInterval := ⟨646043264537252845, 646043264537252846⟩
def cosineLower : RationalInterval := cosLower.toRational 1152921504606846976
theorem cosineLower_included :
    (TrigInterval.reducedCos 32 argumentLower (0) false).Included cosineLower := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 argumentLower (0)
    false cosLower (by decide +kernel : 0 < 1152921504606846976)).mpr
  decide +kernel
theorem cosineLower_mem : Real.cos (2*Real.pi*(rotationBox.lo : ℝ)) ∈ cosineLower := by
  have h := RationalInterval.mul_mem (RationalInterval.mem_point (2*rotationBox.lo)) TrigInterval.pi_mem
  have hx : 2*Real.pi*(rotationBox.lo : ℝ) ∈ argumentLower := by
    convert! h using 1 <;> push_cast <;> ring
  exact RationalInterval.mem_of_included cosineLower_included
    (TrigInterval.reducedCos_mem 32 hx (0) false)

def argumentUpper : RationalInterval :=
  (RationalInterval.point (2*rotationBox.hi)).mul TrigInterval.piBounds
def cosUpper : ScaledInterval := ⟨646034264679091965, 646034264679091966⟩
def cosineUpper : RationalInterval := cosUpper.toRational 1152921504606846976
theorem cosineUpper_included :
    (TrigInterval.reducedCos 32 argumentUpper (0) false).Included cosineUpper := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 argumentUpper (0)
    false cosUpper (by decide +kernel : 0 < 1152921504606846976)).mpr
  decide +kernel
theorem cosineUpper_mem : Real.cos (2*Real.pi*(rotationBox.hi : ℝ)) ∈ cosineUpper := by
  have h := RationalInterval.mul_mem (RationalInterval.mem_point (2*rotationBox.hi)) TrigInterval.pi_mem
  have hx : 2*Real.pi*(rotationBox.hi : ℝ) ∈ argumentUpper := by
    convert! h using 1 <;> push_cast <;> ring
  exact RationalInterval.mem_of_included cosineUpper_included
    (TrigInterval.reducedCos_mem 32 hx (0) false)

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

theorem core_ii_rotation_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AnalyticAt ℝ N.time m ∧ AnalyticAt ℝ N.returnMap m ∧
        (fderiv ℝ N.returnMap m).toLinearMap.det=1 ∧
        Matrix.trace (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap) ∈ KAMCoreIIPrecise.traceBox ∧
        unorientedRotation (Matrix.trace (LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap)) ∈ rotationBox := by
  obtain ⟨m,hm,T,hT,hp,hc,N,haτ,haP,hd,ht,hn⟩ := KAMCoreIIPrecise.core_ii_precise_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hc,N,haτ,haP,hd,ht,rotation_mem _ ht⟩
end ABCFlow.KAMCoreIIRotation
