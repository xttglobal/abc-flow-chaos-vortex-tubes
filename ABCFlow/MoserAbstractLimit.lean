/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAbstractEstimates
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-! One summable-budget central-slice limit for arbitrary actual schedules.
Uniform convergence, holomorphy and separation do not assert invariance. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators Topology
open Filter

namespace ABCFlow.Moser
open Cohomological NearIdentity

variable {r R t b d : ℕ → ℝ} {c ν γ ω a Δ : ℝ}
variable {κ : ℕ → ℝ≥0} {B : ℕ → ℝ} {K : ℂ → ℂ}
variable (ctx : AbstractHistoryContext r R t b d c ν γ ω κ B B K)
variable (S0 : AnalyticStage r R t b d c ν γ κ B B K 0)
variable (bounds : SliceBounds t b κ B a Δ)

def AbstractHistoryContext.curveLimit (w : ℂ) : ℂ × ℂ :=
  ctx.historyCurve S0 0 w+
    ∑' n : ℕ, (ctx.historyCurve S0 (n+1) w-ctx.historyCurve S0 n w)

include bounds

theorem AbstractHistoryContext.curve_uniform_limit :
    TendstoUniformlyOn (ctx.historyCurve S0) (ctx.curveLimit S0) atTop (strip a) := by
  have hs : Summable (fun n : ℕ => 2*B n) := bounds.summable.mul_left 2
  have hh := tendstoUniformlyOn_tsum_nat hs
    (fun n w hw => ctx.curve_increment S0 bounds n hw)
  have ht (n : ℕ) (w : ℂ) : ctx.historyCurve S0 0 w+
      (∑ i ∈ Finset.range n, (ctx.historyCurve S0 (i+1) w-ctx.historyCurve S0 i w))=
      ctx.historyCurve S0 n w := by
    rw [Finset.sum_range_sub (fun i => ctx.historyCurve S0 i w) n]
    abel
  apply Metric.tendstoUniformlyOn_iff.mpr
  intro δ hδ
  filter_upwards [Metric.tendstoUniformlyOn_iff.mp hh δ hδ] with n hn w hw
  change dist (ctx.historyCurve S0 0 w+∑' i, (ctx.historyCurve S0 (i+1) w-ctx.historyCurve S0 i w))
    (ctx.historyCurve S0 n w) < δ
  rw [← ht n w, dist_add_left]
  exact hn w hw

theorem AbstractHistoryContext.curve_tendsto {w : ℂ} (hw : w ∈ strip a) :
    Tendsto (fun n => ctx.historyCurve S0 n w) atTop (𝓝 (ctx.curveLimit S0 w)) :=
  (ctx.curve_uniform_limit S0 bounds).tendsto_at hw

theorem AbstractHistoryContext.curve_limit_displacement {w : ℂ} (hw : w ∈ strip a) :
    ‖ctx.curveLimit S0 w-(w,(c : ℂ))‖ ≤ Δ :=
  le_of_tendsto ((ctx.curve_tendsto S0 bounds hw).sub_const (w,(c : ℂ))).norm
    (Eventually.of_forall (fun n => ctx.curve_displacement S0 bounds n hw))

theorem AbstractHistoryContext.history_curve_differentiable (n : ℕ) :
    DifferentiableOn ℂ (ctx.historyCurve S0 n) (strip a) := by
  have hh := prefix_contDiffOn (S := domainSequence t b c)
    n (fun j _ => ctx.history_regularity S0 j) (fun j _ => ctx.history_mapC S0 j)
  have he : ContDiff ℂ 1 (fun w : ℂ => (w,(c : ℂ))) := contDiff_id.prodMk contDiff_const
  have hp := (contDiffOn_id.add hh).comp he.contDiffOn (fun w hw => bounds.central_slice_mem n hw)
  exact hp.differentiableOn (by norm_num)

theorem AbstractHistoryContext.curve_limit_differentiable :
    DifferentiableOn ℂ (ctx.curveLimit S0) (strip a) :=
  (ctx.curve_uniform_limit S0 bounds).tendstoLocallyUniformlyOn.differentiableOn
    (Eventually.of_forall (fun n => ctx.history_curve_differentiable S0 bounds n)) (strip_open a)

theorem AbstractHistoryContext.limit_displacement_lipschitz {w v : ℂ}
    (hw : w ∈ strip a) (hv : v ∈ strip a) :
    ‖(ctx.curveLimit S0 w-(w,(c : ℂ)))-
      (ctx.curveLimit S0 v-(v,(c : ℂ)))‖ ≤ (1/2)*‖w-v‖ := by
  have hh := (((ctx.curve_tendsto S0 bounds hw).sub_const (w,(c : ℂ))).sub
    ((ctx.curve_tendsto S0 bounds hv).sub_const (v,(c : ℂ)))).norm
  exact le_of_tendsto hh
    (Eventually.of_forall (fun n => ctx.curve_displacement_lipschitz S0 bounds n hw hv))

theorem AbstractHistoryContext.curve_limit_separation {w v : ℂ}
    (hw : w ∈ strip a) (hv : v ∈ strip a) :
    (1/2)*‖w-v‖ ≤ ‖ctx.curveLimit S0 w-ctx.curveLimit S0 v‖ := by
  have hd := ctx.limit_displacement_lipschitz S0 bounds hw hv
  have hh := norm_sub_le (ctx.curveLimit S0 w-ctx.curveLimit S0 v)
    ((ctx.curveLimit S0 w-(w,(c : ℂ)))-(ctx.curveLimit S0 v-(v,(c : ℂ))))
  have he : (ctx.curveLimit S0 w-ctx.curveLimit S0 v)-
      ((ctx.curveLimit S0 w-(w,(c : ℂ)))-(ctx.curveLimit S0 v-(v,(c : ℂ))))=
      (w,(c : ℂ))-(v,(c : ℂ)) := by abel
  rw [he] at hh
  have hn : ‖(w,(c : ℂ))-(v,(c : ℂ))‖=‖w-v‖ := by simp [Prod.norm_def]
  rw [hn] at hh
  linarith

theorem AbstractHistoryContext.curve_limit_injOn : Set.InjOn (ctx.curveLimit S0) (strip a) := by
  intro w hw v hv he
  have hh := ctx.curve_limit_separation S0 bounds hw hv
  rw [he, sub_self, norm_zero] at hh
  have hn : ‖w-v‖=0 := by linarith [norm_nonneg (w-v)]
  exact sub_eq_zero.mp (norm_eq_zero.mp hn)

end ABCFlow.Moser

