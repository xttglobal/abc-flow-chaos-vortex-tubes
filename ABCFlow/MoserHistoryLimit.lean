/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserHistoryEstimates
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-! A uniformly convergent holomorphic central slice of the actual history.
This constructs a limit; invariance and a frequency family are separate. -/
set_option autoImplicit false
noncomputable section
open scoped BigOperators Topology
open Filter

namespace ABCFlow.Moser
open Cohomological NearIdentity

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

def ScheduleContext.curveLimit (w : ℂ) : ℂ × ℂ :=
  ctx.historyCurve S0 0 w+
    ∑' n : ℕ, (ctx.historyCurve S0 (n+1) w-ctx.historyCurve S0 n w)

theorem ScheduleContext.curve_uniform_limit :
    TendstoUniformlyOn (ctx.historyCurve S0) (ctx.curveLimit S0) atTop (strip a) := by
  have hs : Summable (fun n : ℕ => (2*componentSeq C γ q x z 0)*(1/2 : ℝ)^n) :=
    (summable_geometric_of_abs_lt_one (by norm_num : |(1/2 : ℝ)|<1)).mul_left _
  have hh := tendstoUniformlyOn_tsum_nat hs
    (fun n w hw => ctx.curve_increment S0 n hw)
  have ht (n : ℕ) (w : ℂ) : ctx.historyCurve S0 0 w+
      (∑ i∈Finset.range n, (ctx.historyCurve S0 (i+1) w-ctx.historyCurve S0 i w))=
      ctx.historyCurve S0 n w := by
    rw [Finset.sum_range_sub (fun i => ctx.historyCurve S0 i w) n]
    abel
  apply Metric.tendstoUniformlyOn_iff.mpr
  intro δ hδ
  filter_upwards [Metric.tendstoUniformlyOn_iff.mp hh δ hδ] with n hn w hw
  change dist (ctx.historyCurve S0 0 w+∑' i, (ctx.historyCurve S0 (i+1) w-ctx.historyCurve S0 i w))
    (ctx.historyCurve S0 n w)<δ
  rw [← ht n w,dist_add_left]
  exact hn w hw

theorem ScheduleContext.curve_tendsto {w : ℂ} (hw : w∈strip a) :
    Tendsto (fun n => ctx.historyCurve S0 n w) atTop (𝓝 (ctx.curveLimit S0 w)) :=
  (ctx.curve_uniform_limit S0).tendsto_at hw

theorem ScheduleContext.curve_limit_displacement {w : ℂ} (hw : w∈strip a) :
    ‖ctx.curveLimit S0 w-(w,(c : ℂ))‖≤2*componentSeq C γ q x z 0 := by
  exact le_of_tendsto ((ctx.curve_tendsto S0 hw).sub_const (w,(c : ℂ))).norm
    (Eventually.of_forall (fun n => ctx.curve_displacement S0 n hw))

theorem ScheduleContext.history_curve_differentiable (n : ℕ) :
    DifferentiableOn ℂ (ctx.historyCurve S0 n) (strip a) := by
  have hh := prefix_contDiffOn (S := domainSequence (controlWidth a q) (controlRadius x z) c)
    n (fun j _ => ctx.history_regularity S0 j) (fun j _ => ctx.history_mapC S0 j)
  have he : ContDiff ℂ 1 (fun w : ℂ => (w,(c : ℂ))) := contDiff_id.prodMk contDiff_const
  have hp := (contDiffOn_id.add hh).comp he.contDiffOn (fun w hw => ctx.central_slice_mem n hw)
  exact hp.differentiableOn (by norm_num)

theorem ScheduleContext.curve_limit_differentiable :
    DifferentiableOn ℂ (ctx.curveLimit S0) (strip a) :=
  (ctx.curve_uniform_limit S0).tendstoLocallyUniformlyOn.differentiableOn
    (Eventually.of_forall (fun n => ctx.history_curve_differentiable S0 n)) (strip_open a)

end ABCFlow.Moser

