/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Tactic.Linarith

/-! Differentiate an actual finite interval integral. Joint continuity on a
compact product discharges measurability and the common derivative majorant. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology

namespace ABCFlow.ParameterIntegral

theorem continuousOn_slice {F : ℂ → ℝ → ℂ} {P : Set ℂ} {a b : ℝ}
    (hF : ContinuousOn (fun p : ℂ×ℝ => F p.1 p.2) (P×ˢuIcc a b))
    {y : ℂ} (hy : y∈P) : ContinuousOn (F y) (uIcc a b) :=
  hF.comp (continuous_const.prodMk continuous_id).continuousOn (fun _ ht => ⟨hy,ht⟩)

theorem hasDerivAt_integral_of_joint_continuous
    {F F' : ℂ → ℝ → ℂ} {P : Set ℂ} {a b : ℝ} {y : ℂ}
    (hP : IsOpen P) (hy : y∈P)
    (hF : ContinuousOn (fun p : ℂ×ℝ => F p.1 p.2) (P×ˢuIcc a b))
    (hF' : ContinuousOn (fun p : ℂ×ℝ => F' p.1 p.2) (P×ˢuIcc a b))
    (hd : ∀ η∈P, ∀ t∈uIcc a b, HasDerivAt (fun ξ => F ξ t) (F' η t) η) :
    HasDerivAt (fun η => ∫ t : ℝ in a..b, F η t)
      (∫ t : ℝ in a..b, F' y t) y := by
  obtain ⟨ε,hε,hsub⟩ := Metric.mem_nhds_iff.mp (hP.mem_nhds hy)
  have hhalf : 0<ε/2 := by linarith
  have hclosed : Metric.closedBall y (ε/2)⊆P :=
    (Metric.closedBall_subset_ball (by linarith : ε/2<ε)).trans hsub
  have hprod : Metric.closedBall y (ε/2)×ˢuIcc a b⊆P×ˢuIcc a b :=
    fun _ hp => ⟨hclosed hp.1,hp.2⟩
  obtain ⟨M,hM⟩ := ((isCompact_closedBall y (ε/2)).prod isCompact_uIcc).exists_bound_of_continuousOn
    (hF'.mono hprod)
  apply (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := F) (F' := F') (bound := fun _ => M)
    (s := Metric.ball y (ε/2)) (Metric.ball_mem_nhds y hhalf) ?_ ?_ ?_ ?_
    intervalIntegrable_const ?_).2
  · filter_upwards [hP.mem_nhds hy] with η hη
    exact ((continuousOn_slice hF hη).mono uIoc_subset_uIcc).aestronglyMeasurable measurableSet_uIoc
  · exact (continuousOn_slice hF hy).intervalIntegrable
  · exact ((continuousOn_slice hF' hy).mono uIoc_subset_uIcc).aestronglyMeasurable measurableSet_uIoc
  · exact ae_of_all _ (fun t ht η hη => hM (η,t) ⟨Metric.ball_subset_closedBall hη,uIoc_subset_uIcc ht⟩)
  · exact ae_of_all _ (fun t ht η hη => hd η
      (hclosed (Metric.ball_subset_closedBall hη)) t (uIoc_subset_uIcc ht))

end ABCFlow.ParameterIntegral

