/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalLineInvariance
import ABCFlow.PhysicalTubeSplitting

/-! Conditional uniform hyperbolicity of the actual compact physical tube.
The conclusion includes intrinsic continuous one-dimensional bundles, their
actual derivative invariance, the direct-sum splitting with the actual field,
and uniform forward-stable/backward-unstable estimates. Full certified cone
enclosures remain a premise, not a theorem supplied by this module. -/
set_option autoImplicit false
set_option maxHeartbeats 600000
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set CertifiedHyperbolicCocycle CertifiedPhysicalReturnDirections EntropyConstants

def intrinsicLine (P : segmentTube → LineProjector.Tensor) (q : segmentTube) : Submodule ℝ Space :=
  Submodule.span ℝ (Set.range (LineProjector.applyTensor (P q)))

theorem intrinsicLine_range_dimension (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported L (x, s)))
    (q : segmentTube) :
    (intrinsicLine P q : Set Space) = Set.range (LineProjector.applyTensor (P q)) ∧
      Module.finrank ℝ (intrinsicLine P q) = 1 := by
  obtain ⟨p, rfl⟩ := parameterProjection_surjective q
  have he := projector_range_at_segment L hL P hP p.1 (parameterTime p) (parameterTime_bounds p)
  change (Submodule.span ℝ (range (LineProjector.applyTensor (P (parameterProjection p)))) : Set Space) =
      range (LineProjector.applyTensor (P (parameterProjection p))) ∧ _
  rw [show range (LineProjector.applyTensor (P (parameterProjection p))) =
    (Submodule.span ℝ {transported L (p.1, parameterTime p)} : Set Space) from he, Submodule.span_eq]
  refine ⟨rfl, ?_⟩
  change Module.finrank ℝ (Submodule.span ℝ (range (LineProjector.applyTensor (P (parameterProjection p))))) = 1
  rw [show range (LineProjector.applyTensor (P (parameterProjection p))) =
    (Submodule.span ℝ {transported L (p.1, parameterTime p)} : Set Space) from he, Submodule.span_eq]
  exact transported_line_dimension L hL p.1 (parameterTime p)

theorem intrinsicLine_at_segment (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported L (x, s)))
    (p : SegmentParameter) :
    intrinsicLine P (parameterProjection p) = Submodule.span ℝ {transported L (p.1, parameterTime p)} := by
  unfold intrinsicLine
  rw [show range (LineProjector.applyTensor (P (parameterProjection p))) =
    (Submodule.span ℝ {transported L (p.1, parameterTime p)} : Set Space) from
      projector_range_at_segment L hL P hP p.1 (parameterTime p) (parameterTime_bounds p), Submodule.span_eq]

theorem intrinsic_spanning (F : ReturnFrame) (Ps Pu : segmentTube → LineProjector.Tensor)
    (hPs : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      Ps ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported F.stable (x, s)))
    (hPu : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      Pu ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported F.unstable (x, s)))
    (q : segmentTube) (w : Space) :
    ∃ u ∈ intrinsicLine Pu q, ∃ v ∈ intrinsicLine Ps q, ∃ c : ℝ, w = u + v + c • torusField q := by
  obtain ⟨p, rfl⟩ := parameterProjection_surjective q
  obtain ⟨a, b, c, he⟩ := transported_span F p.1 (parameterTime p) w
  refine ⟨a • transported F.unstable (p.1, parameterTime p), ?_,
    b • transported F.stable (p.1, parameterTime p), ?_, c, he⟩
  · rw [intrinsicLine_at_segment F.unstable F.unstable_ne_zero Pu hPu]
    exact Submodule.mem_span_singleton.mpr ⟨a, rfl⟩
  · rw [intrinsicLine_at_segment F.stable F.stable_ne_zero Ps hPs]
    exact Submodule.mem_span_singleton.mpr ⟨b, rfl⟩

theorem intrinsic_unique (F : ReturnFrame) (Ps Pu : segmentTube → LineProjector.Tensor)
    (hPs : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      Ps ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported F.stable (x, s)))
    (hPu : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      Pu ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported F.unstable (x, s)))
    (q : segmentTube) (u v u' v' : Space) (c c' : ℝ)
    (hu : u ∈ intrinsicLine Pu q) (hv : v ∈ intrinsicLine Ps q)
    (hu' : u' ∈ intrinsicLine Pu q) (hv' : v' ∈ intrinsicLine Ps q)
    (he : u + v + c • torusField q = u' + v' + c' • torusField q) :
    u = u' ∧ v = v' ∧ c = c' := by
  obtain ⟨p, rfl⟩ := parameterProjection_surjective q
  rw [intrinsicLine_at_segment F.unstable F.unstable_ne_zero Pu hPu] at hu hu'
  rw [intrinsicLine_at_segment F.stable F.stable_ne_zero Ps hPs] at hv hv'
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hu
  obtain ⟨b, rfl⟩ := Submodule.mem_span_singleton.mp hv
  obtain ⟨d, rfl⟩ := Submodule.mem_span_singleton.mp hu'
  obtain ⟨e, rfl⟩ := Submodule.mem_span_singleton.mp hv'
  obtain ⟨h1, h2, h3⟩ := transported_unique F p.1 (parameterTime p) a b c d e c' he
  exact ⟨congrArg (fun r : ℝ => r • transported F.unstable (p.1, parameterTime p)) h1,
    congrArg (fun r : ℝ => r • transported F.stable (p.1, parameterTime p)) h2, h3⟩

theorem unstable_backward_estimate (F : ReturnFrame) (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ = LineProjector.tensor (transported F.unstable (x, s))) :
    ∃ C : ℝ, 0 < C ∧ ∀ (q : segmentTube) (t : ℝ), 0 ≤ t →
      ∀ w ∈ Set.range (LineProjector.applyTensor (P q)),
      ‖torusDerivative (-t) q w‖ ≤ C * Real.exp (-(Real.log 3 / tauPlus) * t) * ‖w‖ := by
  obtain ⟨C, hC, hb⟩ := unstable_projector_estimate F P hP
  refine ⟨C, hC, ?_⟩
  intro q t ht w hw
  have hi := line_invariant_all F.unstable F.unstable_ne_zero
    F.unstableMultiplier F.unstable_transport P hP q (-t)
  have hm : torusDerivative (-t) q w ∈ range (LineProjector.applyTensor (P (tubeFlow (-t) q))) := by
    rw [← hi]
    exact ⟨w, hw, rfl⟩
  have hh := hb (tubeFlow (-t) q) t ht (torusDerivative (-t) q w) hm
  have he : torusDerivative t (tubeFlow (-t) q) (torusDerivative (-t) q w) = w := by
    have h := congrArg (fun D : Space →L[ℝ] Space => D w) (torusDerivative_inverse (-t) q)
    simpa only [neg_neg, ContinuousLinearMap.comp_apply, ContinuousLinearMap.id_apply, tubeFlow] using h
  rw [he] at hh
  have hmul := mul_le_mul_of_nonneg_left hh (Real.exp_pos (-(Real.log 3 / tauPlus) * t)).le
  have hexp : Real.exp (-(Real.log 3 / tauPlus) * t) * Real.exp ((Real.log 3 / tauPlus) * t) = 1 := by
    rw [← Real.exp_add]
    rw [show -(Real.log 3 / tauPlus) * t + (Real.log 3 / tauPlus) * t = 0 by ring, Real.exp_zero]
  calc
    ‖torusDerivative (-t) q w‖ = Real.exp (-(Real.log 3 / tauPlus) * t) *
        (Real.exp ((Real.log 3 / tauPlus) * t) * ‖torusDerivative (-t) q w‖) := by
      rw [← mul_assoc, hexp, one_mul]
    _ ≤ Real.exp (-(Real.log 3 / tauPlus) * t) * (C * ‖w‖) := hmul
    _ = _ := by ring

/-- Uniform hyperbolic splitting on the actual invariant torus subset.
The continuous projector coordinates encode continuity of the unoriented
lines. Both rates use the original physical time, with no time rescaling. -/
structure HyperbolicTubeData where
  stable : segmentTube → Submodule ℝ Space
  unstable : segmentTube → Submodule ℝ Space
  stableProjector : segmentTube → LineProjector.Tensor
  unstableProjector : segmentTube → LineProjector.Tensor
  stable_continuous : Continuous stableProjector
  unstable_continuous : Continuous unstableProjector
  stable_range : ∀ q, (stable q : Set Space) = range (LineProjector.applyTensor (stableProjector q))
  unstable_range : ∀ q, (unstable q : Set Space) = range (LineProjector.applyTensor (unstableProjector q))
  stable_dim : ∀ q, Module.finrank ℝ (stable q) = 1
  unstable_dim : ∀ q, Module.finrank ℝ (unstable q) = 1
  stable_invariant : ∀ (q : segmentTube) (t : ℝ), torusDerivative t q '' (stable q : Set Space) = stable (tubeFlow t q)
  unstable_invariant : ∀ (q : segmentTube) (t : ℝ), torusDerivative t q '' (unstable q : Set Space) = unstable (tubeFlow t q)
  spanning : ∀ q w, ∃ u ∈ unstable q, ∃ v ∈ stable q, ∃ c : ℝ, w = u + v + c • torusField q
  unique : ∀ (q : segmentTube) (u v u' v' : Space) (c c' : ℝ), u ∈ unstable q → v ∈ stable q →
    u' ∈ unstable q → v' ∈ stable q →
    u + v + c • torusField q = u' + v' + c' • torusField q → u = u' ∧ v = v' ∧ c = c'
  stable_estimate : ∃ C : ℝ, 0 < C ∧ ∀ (q : segmentTube) (t : ℝ), 0 ≤ t → ∀ w ∈ stable q,
    ‖torusDerivative t q w‖ ≤ C * Real.exp (-(Real.log 2 / tauPlus) * t) * ‖w‖
  unstable_estimate : ∃ C : ℝ, 0 < C ∧ ∀ (q : segmentTube) (t : ℝ), 0 ≤ t → ∀ w ∈ unstable q,
    ‖torusDerivative (-t) q w‖ ≤ C * Real.exp (-(Real.log 3 / tauPlus) * t) * ‖w‖

theorem hyperbolicTubeData_of_frame (F : ReturnFrame) : Nonempty HyperbolicTubeData := by
  obtain ⟨Ps, Pu, hPsc, hPuc, hh⟩ := exists_stable_unstable_projectors F
  have hPs := fun x s hs => (hh x s hs).1
  have hPu := fun x s hs => (hh x s hs).2
  have hs := intrinsicLine_range_dimension F.stable F.stable_ne_zero Ps hPs
  have hu := intrinsicLine_range_dimension F.unstable F.unstable_ne_zero Pu hPu
  refine ⟨{
    stable := intrinsicLine Ps
    unstable := intrinsicLine Pu
    stableProjector := Ps
    unstableProjector := Pu
    stable_continuous := hPsc
    unstable_continuous := hPuc
    stable_range := fun q => (hs q).1
    unstable_range := fun q => (hu q).1
    stable_dim := fun q => (hs q).2
    unstable_dim := fun q => (hu q).2
    stable_invariant := ?_
    unstable_invariant := ?_
    spanning := intrinsic_spanning F Ps Pu hPs hPu
    unique := intrinsic_unique F Ps Pu hPs hPu
    stable_estimate := ?_
    unstable_estimate := ?_ }⟩
  · intro q t
    rw [(hs q).1, (hs (tubeFlow t q)).1]
    exact line_invariant_all F.stable F.stable_ne_zero F.stableMultiplier F.stable_transport Ps hPs q t
  · intro q t
    rw [(hu q).1, (hu (tubeFlow t q)).1]
    exact line_invariant_all F.unstable F.unstable_ne_zero F.unstableMultiplier F.unstable_transport Pu hPu q t
  · obtain ⟨C, hC, hb⟩ := stable_projector_estimate F Ps hPs
    refine ⟨C, hC, fun q t ht w hw => hb q t ht w ?_⟩
    exact (hs q).1 ▸ hw
  · obtain ⟨C, hC, hb⟩ := unstable_backward_estimate F Pu hPu
    refine ⟨C, hC, fun q t ht w hw => hb q t ht w ?_⟩
    exact (hu q).1 ▸ hw

/-- The physical tube is nonempty. The hypothesis of
`conditional_physical_hyperbolicity` below is the full enclosure of actual
return-map derivatives; no computational hull or abstract matrix bound replaces it. -/
theorem segmentTube_nonempty : segmentTube.Nonempty := by
  let a : ChartSymbolicSystem.admissible :=
    ⟨fun _ => 0, fun _ => ⟨0, rfl, rfl⟩⟩
  obtain ⟨x, _⟩ := ChartSymbolicSystem.orbitCode_surjective certifiedLegData a
  exact ⟨segmentPoint x 0, segmentPoint_mem_tube x ⟨le_rfl, (time_firstReturn x).1.le⟩⟩

/-- Conditional on every actual derivative enclosure, the nonempty physical
tube has a uniform hyperbolic splitting in the original physical time. -/
theorem conditional_physical_hyperbolicity (h : CertifiedConeDerivativeBounds) :
    segmentTube.Nonempty ∧ IsCompact segmentTube ∧
    (∀ t : ℝ, torusFlow t '' segmentTube = segmentTube) ∧
    (∀ q : segmentTube, torusField q ≠ 0) ∧
    Nonempty HyperbolicTubeData :=
  ⟨segmentTube_nonempty, segmentTube_compact, segmentTube_image_eq, torusField_ne_zero_on_tube,
    hyperbolicTubeData_of_frame (Classical.choice (exists_return_frame h))⟩

end
end ABCFlow.PhysicalReturnCocycle
