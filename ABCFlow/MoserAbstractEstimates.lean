/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAbstractGeometry

/-! Generic central-slice estimates from finite-stage geometry. Summability
and finite reserves are explicit scalar inputs, independent of a decay formula. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser
open Cohomological NearIdentity

structure SliceBounds (t b : ℕ → ℝ) (κ : ℕ → ℝ≥0) (B : ℕ → ℝ)
    (a Δ : ℝ) : Prop where
  width : ∀ n, a ≤ t n
  radius_pos : ∀ n, 0 < b n
  width_nested : ∀ n, t (n+1) ≤ t n
  radius_nested : ∀ n, b (n+1) ≤ b n
  component_nonneg : ∀ n, 0 ≤ B n
  summable : Summable B
  total : ∀ n, (∑ i ∈ Finset.range n, B i) ≤ Δ
  lipschitz : ∀ n, (lipBudget κ n : ℝ) ≤ 1/2

variable {r R t b d : ℕ → ℝ} {c ν γ ω a Δ : ℝ}
variable {κ : ℕ → ℝ≥0} {B : ℕ → ℝ} {K : ℂ → ℂ}
variable (ctx : AbstractHistoryContext r R t b d c ν γ ω κ B B K)
variable (S0 : AnalyticStage r R t b d c ν γ κ B B K 0)
variable (bounds : SliceBounds t b κ B a Δ)
local notation "𝒞" => domainSequence t b c

theorem AbstractHistoryContext.history_norm (n : ℕ) {p : ℂ × ℂ} (hp : p ∈ 𝒞 (n+1)) :
    ‖ctx.historyH S0 n p‖ ≤ B n := by
  rw [Prod.norm_def]
  exact max_le (ctx.history_bounds S0 n p hp).1 (ctx.history_bounds S0 n p hp).2

theorem AbstractHistoryContext.accumulated_lipschitz (n : ℕ) :
    LipschitzOnWith (lipBudget κ n) (accumulated (ctx.historyH S0) n) (𝒞 n) :=
  prefix_lipschitz n (fun j _ => ctx.history_lipschitz S0 j)
    (fun j _ => ctx.history_mapC S0 j)

include bounds

theorem AbstractHistoryContext.accumulated_norm (n : ℕ) {p : ℂ × ℂ} (hp : p ∈ 𝒞 n) :
    ‖accumulated (ctx.historyH S0) n p‖ ≤ Δ :=
  (prefix_norm (S := 𝒞) n (fun j _ p hp => ctx.history_norm S0 j hp)
    (fun j _ => ctx.history_mapC S0 j) p hp).trans (bounds.total n)

theorem AbstractHistoryContext.accumulated_increment (n : ℕ)
    {p : ℂ × ℂ} (hp : p ∈ 𝒞 (n+1)) :
    ‖perturb (accumulated (ctx.historyH S0) (n+1)) p-
      perturb (accumulated (ctx.historyH S0) n) p‖ ≤ 2*B n := by
  have hh := prefix_increment (S := 𝒞) n
    (fun j _ => ctx.history_lipschitz S0 j) (fun j _ => ctx.history_mapC S0 j)
    (fun p hp => ctx.history_norm S0 n hp)
    (polydomain_mono (bounds.width_nested n) (bounds.radius_nested n))
    (ctx.history_mapC S0 n) hp
  have hL : 1+(lipBudget κ n : ℝ) ≤ 2 := by linarith [bounds.lipschitz n]
  exact hh.trans (mul_le_mul_of_nonneg_right hL (bounds.component_nonneg n))

theorem SliceBounds.central_slice_mem (n : ℕ) {w : ℂ} (hw : w ∈ strip a) :
    (w,(c : ℂ)) ∈ 𝒞 n :=
  ⟨hw.trans_le (bounds.width n), Metric.mem_ball_self (bounds.radius_pos n)⟩

omit bounds in
def AbstractHistoryContext.historyCurve (n : ℕ) (w : ℂ) : ℂ × ℂ :=
  perturb (accumulated (ctx.historyH S0) n) (w,(c : ℂ))

theorem AbstractHistoryContext.curve_increment (n : ℕ) {w : ℂ} (hw : w ∈ strip a) :
    ‖ctx.historyCurve S0 (n+1) w-ctx.historyCurve S0 n w‖ ≤ 2*B n :=
  ctx.accumulated_increment S0 bounds n (bounds.central_slice_mem (n+1) hw)

theorem AbstractHistoryContext.curve_displacement (n : ℕ) {w : ℂ} (hw : w ∈ strip a) :
    ‖ctx.historyCurve S0 n w-(w,(c : ℂ))‖ ≤ Δ := by
  simpa only [historyCurve, perturb, add_sub_cancel_left] using
    ctx.accumulated_norm S0 bounds n (bounds.central_slice_mem n hw)

theorem AbstractHistoryContext.curve_displacement_lipschitz (n : ℕ) {w v : ℂ}
    (hw : w ∈ strip a) (hv : v ∈ strip a) :
    ‖(ctx.historyCurve S0 n w-(w,(c : ℂ)))-
      (ctx.historyCurve S0 n v-(v,(c : ℂ)))‖ ≤ (1/2)*‖w-v‖ := by
  have hh := lipschitzOnWith_iff_norm_sub_le.mp (ctx.accumulated_lipschitz S0 n)
    (bounds.central_slice_mem n hw) (bounds.central_slice_mem n hv)
  have he : ‖(w,(c : ℂ))-(v,(c : ℂ))‖=‖w-v‖ := by simp [Prod.norm_def]
  rw [he] at hh
  have hb := hh.trans (mul_le_mul_of_nonneg_right (bounds.lipschitz n) (norm_nonneg (w-v)))
  simpa only [historyCurve, perturb, add_sub_cancel_left] using hb

end ABCFlow.Moser

