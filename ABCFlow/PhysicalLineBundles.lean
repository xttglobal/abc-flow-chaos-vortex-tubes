/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalSegmentDescent
import ABCFlow.LineProjector

/-! Intrinsic continuous stable and unstable line projectors on the compact
tube of actual chart-return orbits. The actual return-frame premise remains
explicit; its construction still requires the full derivative enclosure.
-/
set_option autoImplicit false
set_option maxHeartbeats 400000
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set CertifiedHyperbolicCocycle CertifiedPhysicalReturnDirections

def transported (L : Base → Space) (p : Base × ℝ) : Space :=
  flowDerivative p.2 (phase p.1) (L p.1)

theorem transported_continuous (L : Base → Space) (hL : Continuous L) :
    Continuous (transported L) := by
  simpa only [transported, Function.comp_def] using!
    (flowDerivative_continuous.comp
      (continuous_snd.prodMk (phase_continuous.comp continuous_fst))).clm_apply
        (hL.comp continuous_fst)

theorem transported_ne_zero (L : Base → Space) (hL : ∀ x, L x ≠ 0) (p : Base × ℝ) :
    transported L p ≠ 0 := by
  intro hh
  apply hL p.1
  apply torusDerivative_injective p.2 (project (phase p.1))
  simpa only [torusDerivative_project, map_zero, transported] using hh

theorem transported_zero (L : Base → Space) (x : Base) : transported L (x, 0) = L x := by
  simp only [transported, flowDerivative_zero, ContinuousLinearMap.id_apply]

theorem transported_return (L : Base → Space) (a : Base → ℝ)
    (ha : ∀ x, derivative x (L x) = a x • L (baseMap x)) (x : Base) :
    transported L (x, time x) = a x • L (baseMap x) := ha x

theorem invariant_multiplier_ne_zero (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (a : Base → ℝ) (ha : ∀ x, derivative x (L x) = a x • L (baseMap x)) (x : Base) :
    a x ≠ 0 := by
  intro hh
  apply transported_ne_zero L hL (x, time x)
  rw [transported_return L a ha, hh, zero_smul]

theorem transported_tensor_seam (L : Base → Space) (hL : ∀ x, L x ≠ 0)
    (a : Base → ℝ) (ha : ∀ x, derivative x (L x) = a x • L (baseMap x)) (x : Base) :
    LineProjector.tensor (transported L (x, time x)) =
      LineProjector.tensor (transported L (baseMap x, 0)) := by
  rw [transported_return L a ha, transported_zero,
    LineProjector.tensor_smul (a x) (invariant_multiplier_ne_zero L hL a ha x)]

/-- An actual invariant return direction gives an intrinsic continuous line
projector on physical points, independently of segment representation. -/
theorem exists_continuous_line_projector (L : Base → Space)
    (hLc : Continuous L) (hL0 : ∀ x, L x ≠ 0)
    (a : Base → ℝ) (ha : ∀ x, derivative x (L x) = a x • L (baseMap x)) :
    ∃ P : segmentTube → LineProjector.Tensor, Continuous P ∧
      ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
        P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ =
          LineProjector.tensor (transported L (x, s)) := by
  obtain ⟨P, hPc, hP⟩ := exists_continuous_descent
    (fun p => LineProjector.tensor (transported L p))
    (LineProjector.tensor_continuous _ (transported_continuous L hLc) (transported_ne_zero L hL0))
    (transported_tensor_seam L hL0 a ha)
  refine ⟨P, hPc, ?_⟩
  intro x s hs
  have ht := (time_firstReturn x).1
  have hu : s / time x ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg hs.1 ht.le, (div_le_one ht).mpr hs.2⟩
  let p : SegmentParameter := (x, ⟨s / time x, hu⟩)
  have hp : parameterTime p = s := div_mul_cancel₀ _ ht.ne'
  have hp' : parameterProjection p = ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ := by
    apply Subtype.ext
    change segmentPoint x (parameterTime p) = segmentPoint x s
    rw [hp]
  have hh := hP p
  rw [hp', hp] at hh
  exact hh

theorem exists_stable_unstable_projectors (F : ReturnFrame) :
    ∃ Ps Pu : segmentTube → LineProjector.Tensor,
      Continuous Ps ∧ Continuous Pu ∧
      ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
        Ps ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ =
          LineProjector.tensor (transported F.stable (x, s)) ∧
        Pu ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ =
          LineProjector.tensor (transported F.unstable (x, s)) := by
  obtain ⟨Ps, hPs, hs⟩ := exists_continuous_line_projector
    F.stable F.stable_continuous F.stable_ne_zero F.stableMultiplier F.stable_transport
  obtain ⟨Pu, hPu, hu⟩ := exists_continuous_line_projector
    F.unstable F.unstable_continuous F.unstable_ne_zero F.unstableMultiplier F.unstable_transport
  exact ⟨Ps, Pu, hPs, hPu, fun x s h => ⟨hs x s h, hu x s h⟩⟩

/-- The projectors describe actual nonzero one-dimensional tangent spans,
rather than only formal labels on the orbit space. -/
theorem projector_range_at_segment (L : Base → Space) (hL0 : ∀ x, L x ≠ 0)
    (P : segmentTube → LineProjector.Tensor)
    (hP : ∀ (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)),
      P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩ =
        LineProjector.tensor (transported L (x, s)))
    (x : Base) (s : ℝ) (hs : s ∈ Icc 0 (time x)) :
    Set.range (LineProjector.applyTensor (P ⟨segmentPoint x s, segmentPoint_mem_tube x hs⟩)) =
      (Submodule.span ℝ {transported L (x, s)} : Set Space) := by
  rw [hP x s hs]
  exact LineProjector.range_applyTensor (transported_ne_zero L hL0 (x, s))

end
end ABCFlow.PhysicalReturnCocycle
