/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAbstractInvariance

/-! A schedule-independent output of the actual invariant-limit construction.
The initial map/domain, original physical map and exact frequency are indices.
The constructor below derives the packet from the actual coherent history. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

structure AnalyticInvariantLift (K : ℂ → ℂ) (ω : ℝ)
    (M : (ℂ × ℂ) → ℂ × ℂ) (D : Set (ℂ × ℂ)) where
  width : ℝ
  center : ℝ
  displacement : ℝ
  width_pos : 0 < width
  radial_margin : 0 < center-displacement
  curve : ℂ → ℂ × ℂ
  analytic : AnalyticOnNhd ℂ curve (strip width)
  real : ∀ u : ℝ, imagPart (curve (u : ℂ))=0
  deck : ∀ k : ℤ, ∀ w ∈ strip width,
    curve (w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ))=
      translate ((k : ℝ)*(2*Real.pi)) (curve w)
  bound : ∀ w ∈ strip width, ‖curve w-(w,(center : ℂ))‖ ≤ displacement
  lip : ∀ w ∈ strip width, ∀ v ∈ strip width,
    ‖(curve w-(w,(center : ℂ)))-(curve v-(v,(center : ℂ)))‖ ≤ (1/2)*‖w-v‖
  initial_mem : ∀ u : ℝ, curve (u : ℂ) ∈ D
  conjugacy : ∀ u : ℝ, M (curve (u : ℂ))=curve ((u+ω : ℝ) : ℂ)
  chart : ∀ p ∈ D, imagPart p=0 → polarReal (M p)=K (polarReal p)

variable {K : ℂ → ℂ} {ω : ℝ} {M : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)}

theorem AnalyticInvariantLift.real_angle_mem
    (L : AnalyticInvariantLift K ω M D) (u : ℝ) : (u : ℂ) ∈ strip L.width := by
  simpa only [strip, Set.mem_setOf_eq, Complex.ofReal_im, abs_zero] using L.width_pos

theorem AnalyticInvariantLift.radial_bounds
    (L : AnalyticInvariantLift K ω M D) (u : ℝ) :
    L.center-L.displacement ≤ (L.curve (u : ℂ)).2.re ∧
      (L.curve (u : ℂ)).2.re ≤ L.center+L.displacement := by
  have hh := (Complex.abs_re_le_norm ((L.curve (u : ℂ)).2-(L.center : ℂ))).trans
    ((norm_snd_le (L.curve (u : ℂ)-((u : ℂ),(L.center : ℂ)))).trans
      (L.bound _ (L.real_angle_mem u)))
  simp only [Complex.sub_re, Complex.ofReal_re] at hh
  have hb := abs_le.mp hh
  constructor <;> linarith

theorem AnalyticInvariantLift.radial_pos
    (L : AnalyticInvariantLift K ω M D) (u : ℝ) : 0 < (L.curve (u : ℂ)).2.re :=
  L.radial_margin.trans_le (L.radial_bounds u).1

theorem AnalyticInvariantLift.planar_invariant
    (L : AnalyticInvariantLift K ω M D) (u : ℝ) :
    K (polarReal (L.curve (u : ℂ)))=polarReal (L.curve ((u+ω : ℝ) : ℂ)) := by
  have hc := L.chart _ (L.initial_mem u) (L.real u)
  rw [L.conjugacy u] at hc
  exact hc.symm

variable {r R t b d : ℕ → ℝ} {c ν γ a Δ : ℝ}
variable {κ : ℕ → ℝ≥0} {B : ℕ → ℝ}

def AbstractHistoryContext.invariantLift
    (ctx : AbstractHistoryContext r R t b d c ν γ ω κ B B K)
    (S0 : AnalyticStage r R t b d c ν γ κ B B K 0)
    (bounds : SliceBounds t b κ B a Δ)
    (num : InvarianceBounds r R b d c ν γ ω a Δ) (hpos : 0 < c-Δ) :
    AnalyticInvariantLift K ω (ctx.historyM S0 0) (domainSequence r R c 0) where
  width := a
  center := c
  displacement := Δ
  width_pos := num.width_pos
  radial_margin := hpos
  curve := ctx.curveLimit S0
  analytic := ctx.curve_limit_analytic S0 bounds
  real := ctx.curve_limit_real S0 bounds num.width_pos
  deck := ctx.curve_limit_deck S0 bounds
  bound := fun _ hw => ctx.curve_limit_displacement S0 bounds hw
  lip := fun _ hw _ hv => ctx.limit_displacement_lipschitz S0 bounds hw hv
  initial_mem := ctx.curve_limit_mem_initial S0 bounds num
  conjugacy := ctx.curve_limit_invariant S0 bounds num
  chart := ctx.history_chart S0

end ABCFlow.Moser

