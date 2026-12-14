/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMNormalFormReturnChart
import ABCFlow.LocalChartPositiveArea

/-! The actual retained return chart preserves positive planar area and
regularity on its constructed neighborhood. No area-preserving chart premise. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology

namespace ABCFlow.KAM.NormalFormChartNeighborhood
open OrientedEllipticBasis
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
include C

theorem section_zero : N.normalFormSectionChart z H 0=m :=
  N.normalFormSectionChart_zero z C.change_zero

theorem section_derivative_injective {w : ℂ} (hw : w ∈ C.domain) :
    Function.Injective (fderiv ℝ (N.normalFormSectionChart z H) w) := by
  have heq : (fun v => N.normalFormSectionInverse z I (N.normalFormSectionChart z H v))
      =ᶠ[𝓝 w] (fun v => v) := by
    filter_upwards [C.isOpen.mem_nhds hw] with v hv
    exact C.left_inverse v hv
  have hcomp := (C.inverse_section_analytic w hw).differentiableAt.hasFDerivAt.comp w
    (C.section_analytic w hw).differentiableAt.hasFDerivAt
  have hid := (hasFDerivAt_id (𝕜 := ℝ) w).congr_of_eventuallyEq heq
  have he := hcomp.unique hid
  have hleft : Function.LeftInverse
      (fderiv ℝ (N.normalFormSectionInverse z I) (N.normalFormSectionChart z H w))
      (fderiv ℝ (N.normalFormSectionChart z H) w) := by
    intro v
    exact congrArg (fun f : ℂ →L[ℝ] ℂ => f v) he
  exact hleft.injective

theorem section_image_positive_area {U : Set ℂ} (hU : U ⊆ C.domain)
    (hpos : 0 < volume U) : 0 < volume (N.normalFormSectionChart z H '' U) := by
  have hI : DifferentiableOn ℝ I (H '' U) := by
    rintro y ⟨w,hw,rfl⟩
    exact (C.inverse_change_analytic w (hU hw)).differentiableAt.differentiableWithinAt
  have hH := LocalChart.positive_image_of_differentiable_leftInverse
    (volume : Measure ℂ) hpos hI (fun w hw => C.change_left_inverse w (hU hw))
  let e := coordinateEquiv N.areaDerivativeMatrix z C.orientation
  have hlinear := LocalChart.positive_image_continuousLinearEquiv
    (volume : Measure ℂ) (volume : Measure Plane) e.symm hH
  have hB := LocalChart.positive_image_translation (volume : Measure Plane)
    (straighten c (m 0) m) hlinear
  rw [Set.image_image,Set.image_image] at hB
  change 0 < volume (N.normalFormAreaChart z H '' U) at hB
  have hdiff : DifferentiableOn ℝ (N.straightening : Plane → Plane)
      (N.straightening.symm '' (N.normalFormAreaChart z H '' U)) := by
    intro p hp
    exact (N.straightening_analytic p).differentiableAt.differentiableWithinAt
  have hinv : ∀ p ∈ N.normalFormAreaChart z H '' U, N.straightening (N.straightening.symm p)=p := by
    rintro p ⟨w,hw,rfl⟩
    exact N.straightening.right_inv (N.domain_straightening (C.area_mem w (hU hw)))
  have hout := LocalChart.positive_image_of_differentiable_leftInverse
    (volume : Measure Plane) hB hdiff hinv
  rw [Set.image_image] at hout
  exact hout

theorem section_image_compact {U : Set ℂ} (hU : U ⊆ C.domain) (hc : IsCompact U) :
    IsCompact (N.normalFormSectionChart z H '' U) := by
  apply hc.image_of_continuousOn
  intro w hw
  exact (C.section_analytic w (hU hw)).continuousAt.continuousWithinAt

theorem section_image_invariant {U : Set ℂ} (hU : U ⊆ C.domain) (hi : K '' U=U) :
    N.returnMap '' (N.normalFormSectionChart z H '' U)=N.normalFormSectionChart z H '' U := by
  have he : N.returnMap '' (N.normalFormSectionChart z H '' U)=
      N.normalFormSectionChart z H '' (K '' U) := by
    rw [Set.image_image,Set.image_image]
    apply Set.image_congr
    intro w hw
    exact C.conjugacy w (hU hw)
  rw [hi] at he
  exact he

end ABCFlow.KAM.NormalFormChartNeighborhood

