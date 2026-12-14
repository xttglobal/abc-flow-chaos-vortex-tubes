/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalChartIdentification
import ABCFlow.BinaryConeConjugacy
import ABCFlow.InducedSectionEmbedding

/-! Uniform hyperbolic splitting of the actual torus flow, with explicit
rates, and restriction to invariant subsets. This transfers the proved
physical splitting to the original N0 Cantor return system's own flow tube.
The actual full derivative enclosure remains an explicit hypothesis. -/
set_option autoImplicit false
set_option maxHeartbeats 600000
namespace ABCFlow
noncomputable section
open Set PhysicalReturnCocycle EntropyConstants

structure PhysicalHyperbolicSplitting (K : Set Torus)
    (hK : ∀ t : ℝ, MapsTo (torusFlow t) K K) (α β : ℝ) where
  stable : K → Submodule ℝ Space
  unstable : K → Submodule ℝ Space
  stableProjector : K → LineProjector.Tensor
  unstableProjector : K → LineProjector.Tensor
  stable_continuous : Continuous stableProjector
  unstable_continuous : Continuous unstableProjector
  stable_range : ∀ q, (stable q : Set Space) = range (LineProjector.applyTensor (stableProjector q))
  unstable_range : ∀ q, (unstable q : Set Space) = range (LineProjector.applyTensor (unstableProjector q))
  stable_dim : ∀ q, Module.finrank ℝ (stable q) = 1
  unstable_dim : ∀ q, Module.finrank ℝ (unstable q) = 1
  field_ne_zero : ∀ q : K, torusField q ≠ 0
  rates_pos : 0 < α ∧ 0 < β
  stable_invariant : ∀ (q : K) (t : ℝ), torusDerivative t q '' (stable q : Set Space) =
    stable ⟨torusFlow t q, hK t q.property⟩
  unstable_invariant : ∀ (q : K) (t : ℝ), torusDerivative t q '' (unstable q : Set Space) =
    unstable ⟨torusFlow t q, hK t q.property⟩
  spanning : ∀ q w, ∃ u ∈ unstable q, ∃ v ∈ stable q, ∃ c : ℝ, w = u + v + c • torusField q
  unique : ∀ (q : K) (u v u' v' : Space) (c c' : ℝ), u ∈ unstable q → v ∈ stable q →
    u' ∈ unstable q → v' ∈ stable q →
    u + v + c • torusField q = u' + v' + c' • torusField q → u = u' ∧ v = v' ∧ c = c'
  stable_estimate : ∃ C : ℝ, 0 < C ∧ ∀ (q : K) (t : ℝ), 0 ≤ t → ∀ w ∈ stable q,
    ‖torusDerivative t q w‖ ≤ C * Real.exp (-α * t) * ‖w‖
  unstable_estimate : ∃ C : ℝ, 0 < C ∧ ∀ (q : K) (t : ℝ), 0 ≤ t → ∀ w ∈ unstable q,
    ‖torusDerivative (-t) q w‖ ≤ C * Real.exp (-β * t) * ‖w‖

/-- Restriction preserves the same uniform rates and constants. Compactness
is not needed for this step: the existing bounds are already uniform. -/
def PhysicalHyperbolicSplitting.restrict {K S : Set Torus}
    {hK : ∀ t : ℝ, MapsTo (torusFlow t) K K} {α β : ℝ}
    (F : PhysicalHyperbolicSplitting K hK α β) (hSK : S ⊆ K)
    (hS : ∀ t : ℝ, MapsTo (torusFlow t) S S) : PhysicalHyperbolicSplitting S hS α β := by
  let incl : S → K := fun q => ⟨q.val, hSK q.property⟩
  have hi : Continuous incl := continuous_subtype_val.subtype_mk _
  refine {
    stable := fun q => F.stable (incl q)
    unstable := fun q => F.unstable (incl q)
    stableProjector := fun q => F.stableProjector (incl q)
    unstableProjector := fun q => F.unstableProjector (incl q)
    stable_continuous := F.stable_continuous.comp hi
    unstable_continuous := F.unstable_continuous.comp hi
    stable_range := fun q => F.stable_range (incl q)
    unstable_range := fun q => F.unstable_range (incl q)
    stable_dim := fun q => F.stable_dim (incl q)
    unstable_dim := fun q => F.unstable_dim (incl q)
    field_ne_zero := fun q => F.field_ne_zero (incl q)
    rates_pos := F.rates_pos
    stable_invariant := fun q t => F.stable_invariant (incl q) t
    unstable_invariant := fun q t => F.unstable_invariant (incl q) t
    spanning := fun q w => F.spanning (incl q) w
    unique := fun q => F.unique (incl q)
    stable_estimate := ?_
    unstable_estimate := ?_ }
  · obtain ⟨C, hC, hb⟩ := F.stable_estimate
    exact ⟨C, hC, fun q t ht w hw => hb (incl q) t ht w hw⟩
  · obtain ⟨C, hC, hb⟩ := F.unstable_estimate
    exact ⟨C, hC, fun q t ht w hw => hb (incl q) t ht w hw⟩

def PhysicalReturnCocycle.HyperbolicTubeData.toPhysicalHyperbolicSplitting (F : HyperbolicTubeData) :
    PhysicalHyperbolicSplitting segmentTube segmentTube_mapsTo
      (Real.log 2 / tauPlus) (Real.log 3 / tauPlus) where
  stable := F.stable
  unstable := F.unstable
  stableProjector := F.stableProjector
  unstableProjector := F.unstableProjector
  stable_continuous := F.stable_continuous
  unstable_continuous := F.unstable_continuous
  stable_range := F.stable_range
  unstable_range := F.unstable_range
  stable_dim := F.stable_dim
  unstable_dim := F.unstable_dim
  field_ne_zero := torusField_ne_zero_on_tube
  rates_pos := ⟨physical_stable_rate_pos, physical_unstable_rate_pos⟩
  stable_invariant := F.stable_invariant
  unstable_invariant := F.unstable_invariant
  spanning := F.spanning
  unique := F.unique
  stable_estimate := F.stable_estimate
  unstable_estimate := F.unstable_estimate

theorem fullSectionTube_uniformly_hyperbolic (h : CertifiedConeDerivativeBounds) :
    Nonempty (PhysicalHyperbolicSplitting (FullSectionFactor.flowTube certifiedLegData)
      (FullSectionFactor.flowTube_mapsTo certifiedLegData)
      (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) := by
  obtain ⟨F⟩ := (conditional_physical_hyperbolicity h).2.2.2.2
  exact ⟨F.toPhysicalHyperbolicSplitting.restrict segmentTube_eq_fullSectionTube.ge
    (FullSectionFactor.flowTube_mapsTo certifiedLegData)⟩

theorem certifiedFlowTube_uniformly_hyperbolic (h : CertifiedConeDerivativeBounds) :
    Nonempty (PhysicalHyperbolicSplitting certifiedFlowTube
      certifiedReturnSystem.flowTube_mapsTo (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) := by
  obtain ⟨F⟩ := fullSectionTube_uniformly_hyperbolic h
  exact ⟨F.restrict certifiedLegData.induced_flowTube_subset_full certifiedReturnSystem.flowTube_mapsTo⟩

/-- The original physical N0 return system has exactly one point for each
bi-infinite symbol sequence, its section is a Cantor set, and its own compact
physical flow tube is uniformly hyperbolic with positive physical entropy.
The sole hypothesis is the full actual derivative enclosure. -/
theorem conditional_cantor_flow_horseshoe (h : CertifiedConeDerivativeBounds) :
    Function.Bijective certifiedReturnSystem.code ∧
    Function.Semiconj certifiedReturnSystem.code certifiedReturnSystem.returnMap shift ∧
    Nonempty (certifiedReturnSystem.invariantSet ≃ₜ cantorSet) ∧
    certifiedFlowTube.Nonempty ∧ IsCompact certifiedFlowTube ∧
    Nonempty (PhysicalHyperbolicSplitting certifiedFlowTube
      certifiedReturnSystem.flowTube_mapsTo (Real.log 2 / tauPlus) (Real.log 3 / tauPlus)) ∧
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) < Dynamics.coverEntropy
      ((certifiedReturnSystem.flowTube_mapsTo 1).restrict (torusFlow 1) certifiedFlowTube certifiedFlowTube) univ := by
  refine ⟨⟨certifiedBinaryCode_injective h, certifiedReturnSystem.onto_code⟩,
    certifiedReturnSystem.semiconjugacy, ⟨certifiedCantorHomeomorph h⟩, ?_,
    certifiedFlowTube_compact, certifiedFlowTube_uniformly_hyperbolic h, certifiedFlowTube_entropy_gt⟩
  obtain ⟨x, hx⟩ := certifiedReturnSystem.nonempty
  exact ⟨x, certifiedReturnSystem.subset_flowTube hx⟩

end
end ABCFlow
