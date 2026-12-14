/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace198
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicEndpoint
open FramedCubicObservable
abbrev nominalTime : ℝ := 1238586462633/100000000000
def nominalJet (y : Space) : SourceJet3 := SourceJet3.actual nominalTime y ![1,-1,0] ![1,0,1]
abbrev finalFrame := KAMCoreIIC0.Family.state199.remainderFrame
def combined : RationalInterval := ⟨(-829950361440623/549755813888),(-207433810593141/137438953472)⟩
abbrev row_k000 := KAMCoreIICubicObservable198.weight_k000
def bound_k000 : RationalInterval := ⟨(-5520346145260523/1099511627776),(-5520247518852053/1099511627776)⟩
def value_k000 (ζ : Fin 3 → ℝ) : ℝ := ∑ i, (row_k000 i : ℝ)*ζ i
theorem row_identity_k000 (j : Fin 3) :
    (∑ i, weightedRow row_k000 KAMCoreIIJetStep198.context.step.inverse i * finalFrame j i) = row_k000 j := by
  fin_cases j <;> decide +kernel
theorem coordinate_bound_k000 {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) (ζ : Fin 3 → ℝ)
    (hζ : (nominalJet y).k000 = affineCombination finalFrame ζ) :
    value_k000 ζ ∈ bound_k000 := by
  obtain ⟨_,_,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace198.actual_bounds hy
  have h := h000
  change rationalRow (weightedRow row_k000 KAMCoreIIJetStep198.context.step.inverse)
    (nominalJet y).k000 ∈ KAMCoreIICubicTrace198.bound198_k000 at h
  rw [hζ] at h
  simp only [affineCombination,map_sum,map_smul,smul_eq_mul,row_vector] at h
  simp only [row_identity_k000] at h
  apply RationalInterval.mem_of_included (by decide +kernel : KAMCoreIICubicTrace198.bound198_k000.Included bound_k000)
  simpa only [value_k000,mul_comm] using h
abbrev row_k001 := KAMCoreIICubicObservable198.weight_k001
def bound_k001 : RationalInterval := ⟨(611221818363281/68719476736),(9779722550428411/1099511627776)⟩
def value_k001 (ζ : Fin 3 → ℝ) : ℝ := ∑ i, (row_k001 i : ℝ)*ζ i
theorem row_identity_k001 (j : Fin 3) :
    (∑ i, weightedRow row_k001 KAMCoreIIJetStep198.context.step.inverse i * finalFrame j i) = row_k001 j := by
  fin_cases j <;> decide +kernel
theorem coordinate_bound_k001 {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) (ζ : Fin 3 → ℝ)
    (hζ : (nominalJet y).k001 = affineCombination finalFrame ζ) :
    value_k001 ζ ∈ bound_k001 := by
  obtain ⟨_,_,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace198.actual_bounds hy
  have h := h001
  change rationalRow (weightedRow row_k001 KAMCoreIIJetStep198.context.step.inverse)
    (nominalJet y).k001 ∈ KAMCoreIICubicTrace198.bound198_k001 at h
  rw [hζ] at h
  simp only [affineCombination,map_sum,map_smul,smul_eq_mul,row_vector] at h
  simp only [row_identity_k001] at h
  apply RationalInterval.mem_of_included (by decide +kernel : KAMCoreIICubicTrace198.bound198_k001.Included bound_k001)
  simpa only [value_k001,mul_comm] using h
abbrev row_k011 := KAMCoreIICubicObservable198.weight_k011
def bound_k011 : RationalInterval := ⟨(-236577146404097/34359738368),(-7570346421432635/1099511627776)⟩
def value_k011 (ζ : Fin 3 → ℝ) : ℝ := ∑ i, (row_k011 i : ℝ)*ζ i
theorem row_identity_k011 (j : Fin 3) :
    (∑ i, weightedRow row_k011 KAMCoreIIJetStep198.context.step.inverse i * finalFrame j i) = row_k011 j := by
  fin_cases j <;> decide +kernel
theorem coordinate_bound_k011 {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) (ζ : Fin 3 → ℝ)
    (hζ : (nominalJet y).k011 = affineCombination finalFrame ζ) :
    value_k011 ζ ∈ bound_k011 := by
  obtain ⟨_,_,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace198.actual_bounds hy
  have h := h011
  change rationalRow (weightedRow row_k011 KAMCoreIIJetStep198.context.step.inverse)
    (nominalJet y).k011 ∈ KAMCoreIICubicTrace198.bound198_k011 at h
  rw [hζ] at h
  simp only [affineCombination,map_sum,map_smul,smul_eq_mul,row_vector] at h
  simp only [row_identity_k011] at h
  apply RationalInterval.mem_of_included (by decide +kernel : KAMCoreIICubicTrace198.bound198_k011.Included bound_k011)
  simpa only [value_k011,mul_comm] using h
abbrev row_k111 := KAMCoreIICubicObservable198.weight_k111
def bound_k111 : RationalInterval := ⟨(1651365013497885/1099511627776),(1651400905111149/1099511627776)⟩
def value_k111 (ζ : Fin 3 → ℝ) : ℝ := ∑ i, (row_k111 i : ℝ)*ζ i
theorem row_identity_k111 (j : Fin 3) :
    (∑ i, weightedRow row_k111 KAMCoreIIJetStep198.context.step.inverse i * finalFrame j i) = row_k111 j := by
  fin_cases j <;> decide +kernel
theorem coordinate_bound_k111 {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) (ζ : Fin 3 → ℝ)
    (hζ : (nominalJet y).k111 = affineCombination finalFrame ζ) :
    value_k111 ζ ∈ bound_k111 := by
  obtain ⟨_,_,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace198.actual_bounds hy
  have h := h111
  change rationalRow (weightedRow row_k111 KAMCoreIIJetStep198.context.step.inverse)
    (nominalJet y).k111 ∈ KAMCoreIICubicTrace198.bound198_k111 at h
  rw [hζ] at h
  simp only [affineCombination,map_sum,map_smul,smul_eq_mul,row_vector] at h
  simp only [row_identity_k111] at h
  apply RationalInterval.mem_of_included (by decide +kernel : KAMCoreIICubicTrace198.bound198_k111.Included bound_k111)
  simpa only [value_k111,mul_comm] using h
theorem combined_bound {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y)
    (z000 z001 z011 z111 : Fin 3 → ℝ)
    (h000 : (nominalJet y).k000=affineCombination finalFrame z000)
    (h001 : (nominalJet y).k001=affineCombination finalFrame z001)
    (h011 : (nominalJet y).k011=affineCombination finalFrame z011)
    (h111 : (nominalJet y).k111=affineCombination finalFrame z111) :
    value_k000 z000+value_k001 z001+value_k011 z011+value_k111 z111 ∈ combined := by
  have h := RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
    (coordinate_bound_k000 hy z000 h000) (coordinate_bound_k001 hy z001 h001))
    (coordinate_bound_k011 hy z011 h011)) (coordinate_bound_k111 hy z111 h111)
  exact RationalInterval.mem_of_included (by decide +kernel :
    (((bound_k000.add bound_k001).add bound_k011).add bound_k111).Included combined) h
end ABCFlow.KAMCoreIICubicEndpoint
