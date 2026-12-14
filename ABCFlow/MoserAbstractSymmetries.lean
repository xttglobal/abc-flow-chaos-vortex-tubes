/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAbstractLimit
import ABCFlow.MoserLimitSymmetries

/-! Generic reality and deck identities for the same actual central-slice limit.
Positive strip width is explicit wherever real points are used. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal Topology
open Filter

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

variable {r R t b d : ℕ → ℝ} {c ν γ ω a Δ : ℝ}
variable {κ : ℕ → ℝ≥0} {B : ℕ → ℝ} {K : ℂ → ℂ}
variable (ctx : AbstractHistoryContext r R t b d c ν γ ω κ B B K)
variable (S0 : AnalyticStage r R t b d c ν γ κ B B K 0)
variable (bounds : SliceBounds t b κ B a Δ)

private theorem real_mem {a : ℝ} (ha : 0 < a) (u : ℝ) : (u : ℂ) ∈ strip a := by
  simpa only [strip, Set.mem_setOf_eq, Complex.ofReal_im, abs_zero] using ha

include bounds

theorem AbstractHistoryContext.history_curve_real (ha : 0 < a) (n : ℕ) (u : ℝ) :
    imagPart (ctx.historyCurve S0 n (u : ℂ))=0 := by
  apply perturb_real (real_point u c)
  exact prefix_real n (fun j _ => ctx.history_real S0 j) (fun j _ => ctx.history_mapC S0 j)
    _ (bounds.central_slice_mem n (real_mem ha u)) (real_point u c)

theorem AbstractHistoryContext.curve_limit_real (ha : 0 < a) (u : ℝ) :
    imagPart (ctx.curveLimit S0 (u : ℂ))=0 := by
  have hh := continuous_imagPart.continuousAt.tendsto.comp
    (ctx.curve_tendsto S0 bounds (real_mem ha u))
  have he : (fun n => imagPart (ctx.historyCurve S0 n (u : ℂ)))=(fun _ : ℕ => 0) :=
    funext (fun n => ctx.history_curve_real S0 bounds ha n u)
  simp only [Function.comp_def] at hh
  rw [he] at hh
  exact tendsto_nhds_unique hh tendsto_const_nhds

theorem AbstractHistoryContext.history_curve_deck (n : ℕ) (k : ℤ)
    {w : ℂ} (hw : w ∈ strip a) :
    ctx.historyCurve S0 n (w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ))=
      translate ((k : ℝ)*(2*Real.pi)) (ctx.historyCurve S0 n w) :=
  perturb_deck (prefix_deck n (fun j _ => ctx.history_deck S0 j k)
    (fun j _ => ctx.history_mapC S0 j) _ (bounds.central_slice_mem n hw))

theorem AbstractHistoryContext.curve_limit_deck (k : ℤ) {w : ℂ} (hw : w ∈ strip a) :
    ctx.curveLimit S0 (w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ))=
      translate ((k : ℝ)*(2*Real.pi)) (ctx.curveLimit S0 w) := by
  have hw' : w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ) ∈ strip a := by
    simpa [strip] using hw
  have hL := ctx.curve_tendsto S0 bounds hw'
  have hT : Continuous (translate ((k : ℝ)*(2*Real.pi))) :=
    (continuous_fst.add continuous_const).prodMk continuous_snd
  have hR := hT.continuousAt.tendsto.comp (ctx.curve_tendsto S0 bounds hw)
  have he : (fun n => ctx.historyCurve S0 n (w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ)))=
      (fun n => translate ((k : ℝ)*(2*Real.pi)) (ctx.historyCurve S0 n w)) :=
    funext (fun n => ctx.history_curve_deck S0 bounds n k hw)
  rw [he] at hL
  exact tendsto_nhds_unique hL hR

theorem AbstractHistoryContext.curve_limit_analytic :
    AnalyticOnNhd ℂ (ctx.curveLimit S0) (strip a) :=
  (ctx.curve_limit_differentiable S0 bounds).analyticOnNhd (strip_open a)

end ABCFlow.Moser

