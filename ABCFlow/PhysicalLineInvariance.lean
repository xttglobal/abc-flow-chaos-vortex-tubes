/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalSegmentInvariance
import ABCFlow.PhysicalTubeEstimates

/-! Invariance of the intrinsic physical tangent lines for all real times.
Signed return multipliers are retained and proved nonzero. -/
set_option autoImplicit false
set_option maxHeartbeats 600000
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set CertifiedHyperbolicCocycle

def tubeFlow (t : ℝ) (q : segmentTube) : segmentTube :=
  ⟨torusFlow t q, segmentTube_mapsTo t q.property⟩

theorem tubeFlow_add (s t : ℝ) (q : segmentTube) :
    tubeFlow s (tubeFlow t q) = tubeFlow (s + t) q := by
  apply Subtype.ext
  exact (torusFlow.map_add s t q).symm

theorem tubeFlow_zero (q : segmentTube) : tubeFlow 0 q = q :=
  Subtype.ext (congrFun torusFlow.map_zero q)

theorem multiplier_ne_zero (a : Base → ℝ) (ha : ∀ x, a x ≠ 0) (n : ℕ) (x : Base) :
    ContractingCohomology.multiplier baseMap a n x ≠ 0 := by
  induction n generalizing x with
  | zero => exact one_ne_zero
  | succ n ih => exact mul_ne_zero (ha x) (ih (baseMap x))

theorem transported_at_flight (L : Base → Space) (a : Base → ℝ)
    (ha : ∀ x, derivative x (L x) = a x • L (baseMap x)) (n : ℕ) (x : Base) :
    flowDerivative (flightTime n x) (phase x) (L x) =
      ContractingCohomology.multiplier baseMap a n x • L (baseMap^[n] x) := by
  simpa only [transport_eq_flowDerivative, one_smul, one_mul] using
    ContractingCohomology.transport_invariant_direction baseMap derivative L a ha n x 1

theorem transported_remainder (L : Base → Space) (a : Base → ℝ)
    (ha : ∀ x, derivative x (L x) = a x • L (baseMap x))
    (n : ℕ) (x : Base) (t : ℝ) :
    flowDerivative t (phase x) (L x) =
      ContractingCohomology.multiplier baseMap a n x •
        transported L (baseMap^[n] x, t - flightTime n x) := by
  have hh := congrArg (fun D : Space →L[ℝ] Space => D (L x))
    (derivative_after_flight n x (t - flightTime n x))
  simpa only [add_sub_cancel, ContinuousLinearMap.comp_apply,
    transported_at_flight L a ha, map_smul, transported] using hh

theorem image_span_singleton (D : Space →L[ℝ] Space) (v : Space) :
    D '' (Submodule.span ℝ {v} : Set Space) = (Submodule.span ℝ {D v} : Set Space) := by
  ext w
  constructor
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hu
    exact Submodule.mem_span_singleton.mpr ⟨r, (map_smul D r v).symm⟩
  · intro hw
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hw
    exact ⟨r • v, Submodule.mem_span_singleton.mpr ⟨r, rfl⟩, map_smul D r v⟩

theorem projector_range_of_representation (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported L (x, s)))
    (q : segmentTube) (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x))
    (hq : q.val = segmentPoint x s) :
    Set.range (LineProjector.applyTensor (P q)) = (Submodule.span ℝ {transported L (x, s)} : Set Space) := by
  have he : q = ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ := Subtype.ext hq
  rw [he]
  exact projector_range_at_segment L hL P hP x s hs

theorem line_invariant_nonneg (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (a : Base → ℝ) (ha : ∀ x, derivative x (L x) = a x • L (baseMap x))
    (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported L (x, s)))
    (q : segmentTube) {t : ℝ} (ht : 0 ≤ t) :
    torusDerivative t q '' Set.range (LineProjector.applyTensor (P q)) =
      Set.range (LineProjector.applyTensor (P (tubeFlow t q))) := by
  obtain ⟨p, hp⟩ := parameterProjection_surjective q
  have hq : q.val = segmentPoint p.1 (parameterTime p) := (congrArg Subtype.val hp).symm
  have hs := parameterTime_bounds p
  obtain ⟨n, hn, _⟩ := exists_unique_flight_index p.1 (add_nonneg ht hs.1)
  let z := baseMap^[n] p.1
  let b := t + parameterTime p - flightTime n p.1
  have hb : b ∈ Icc 0 (time z) := by
    rw [flightTime_succ_right] at hn
    constructor <;> dsimp [b, z] <;> linarith [hn.1, hn.2]
  have hnext : (tubeFlow t q).val = segmentPoint z b := by
    change torusFlow t q.val = segmentPoint z b
    rw [hq]
    change torusFlow t (torusFlow (parameterTime p) (torusPhase p.1)) = _
    rw [← Flow.map_add]
    exact segmentPoint_remainder p.1 n _
  rw [projector_range_of_representation L hL P hP q p.1 (parameterTime p) hs hq,
    projector_range_of_representation L hL P hP (tubeFlow t q) z b hb hnext,
    image_span_singleton]
  have hD : torusDerivative t q (transported L (p.1, parameterTime p)) =
      ContractingCohomology.multiplier baseMap a n p.1 • transported L (z, b) := by
    rw [hq]
    change torusDerivative t (segmentPoint p.1 (parameterTime p))
      (flowDerivative (parameterTime p) (phase p.1) (L p.1)) = _
    rw [torusDerivative_segment]
    exact transported_remainder L a ha n p.1 _
  rw [hD, Submodule.span_singleton_smul_eq
    (isUnit_iff_ne_zero.mpr (multiplier_ne_zero a (invariant_multiplier_ne_zero L hL a ha) n p.1))]

theorem line_invariant_all (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (a : Base → ℝ) (ha : ∀ x, derivative x (L x) = a x • L (baseMap x))
    (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported L (x, s)))
    (q : segmentTube) (t : ℝ) :
    torusDerivative t q '' Set.range (LineProjector.applyTensor (P q)) =
      Set.range (LineProjector.applyTensor (P (tubeFlow t q))) := by
  by_cases ht : 0 ≤ t
  · exact line_invariant_nonneg L hL a ha P hP q ht
  have hh := line_invariant_nonneg L hL a ha P hP (tubeFlow t q)
    (neg_nonneg.mpr (le_of_not_ge ht))
  rw [tubeFlow_add, neg_add_cancel, tubeFlow_zero] at hh
  rw [← hh, Set.image_image]
  have he : (fun v => torusDerivative t q (torusDerivative (-t) (tubeFlow t q) v)) = id := by
    funext v
    have hi := torusDerivative_inverse (-t) (torusFlow t q)
    simp only [neg_neg, ← Flow.map_add, neg_add_cancel, Flow.map_zero, id_eq] at hi
    exact congrArg (fun D : Space →L[ℝ] Space => D v) hi
  rw [he, Set.image_id]

end
end ABCFlow.PhysicalReturnCocycle
