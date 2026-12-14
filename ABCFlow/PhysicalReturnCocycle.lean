/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SectionFlowSplitting
import ABCFlow.ExpandingCohomology

/-! Actual physical derivative transport over the compact chart return system.
The chosen phase representative changes by a deck translation on return;
periodicity of the field is used by the exact transport identity. Stable and
unstable correction consumers retain their explicit section-cocycle premises.
-/
set_option autoImplicit false
set_option maxHeartbeats 400000
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set
open scoped BoundedContinuousFunction
open CertifiedHyperbolicCocycle ConeGraphTransform

local instance : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc
local instance : CompactSpace Base := isCompact_iff_compactSpace.mp
  (ClosedOrbits.orbits_compact (ChartSymbolicSystem.relation_closed certifiedLegData))

def phase (x : Base) : Space := (Geometry.rectangles (x.val 0).1).chart (x.val 0).2
def chartD (x : Base) : Plane →L[ℝ] Space := (Geometry.rectangles (x.val 0).1).chartDerivative
def time (x : Base) : ℝ := (legWindows (edge x)).time (x.val 0).2
def derivative (x : Base) : Space →L[ℝ] Space := flowDerivative (time x) (phase x)
def fieldAt (x : Base) : Space := field (phase x)
def timeCovector (x : Base) : Plane →L[ℝ] ℝ :=
  (legWindows (edge x)).timeDerivative (x.val 0).2

theorem state_continuous : Continuous fun x : Base => x.val 0 :=
  (continuous_apply (0 : ℤ)).comp continuous_subtype_val

theorem phase_continuous : Continuous phase := by
  have hh : Continuous fun p : ChartSymbolicSystem.State =>
      (Geometry.rectangles p.1).chart p.2 := by
    apply continuous_prod_of_discrete_left.mpr
    exact fun i => (Geometry.rectangles i).chart_continuous.comp continuous_subtype_val
  exact hh.comp state_continuous

theorem fieldAt_continuous : Continuous fieldAt := field_continuous.comp phase_continuous

theorem time_continuous : Continuous time := by
  have hh : Continuous fun p : Fin 9 × HSet.square => (legWindows p.1).time p.2 := by
    apply continuous_prod_of_discrete_left.mpr
    exact fun e => (legWindows e).time_continuous
  exact hh.comp (edge_continuous.prodMk state_continuous.snd)

theorem derivative_continuous : Continuous derivative :=
  flowDerivative_continuous.comp (time_continuous.prodMk phase_continuous)

theorem chartD_eval_continuous (v : Base → Plane) (hv : Continuous v) :
    Continuous fun x => chartD x (v x) := by
  have hh : Continuous fun p : Fin 8 × Plane => (Geometry.rectangles p.1).chartDerivative p.2 := by
    apply continuous_prod_of_discrete_left.mpr
    exact fun i => (Geometry.rectangles i).chartDerivative.continuous
  simpa only [Function.comp_def, chartD] using!
    hh.comp (state_continuous.fst.prodMk hv)

theorem timeCovector_eval_continuous (v : Base → Plane) (hv : Continuous v) :
    Continuous fun x => timeCovector x (v x) := by
  have hh : Continuous fun p : Fin 9 × (HSet.square × Plane) =>
      (legWindows p.1).timeDerivative p.2.1 p.2.2 := by
    apply continuous_prod_of_discrete_left.mpr
    intro e
    let B := legWindows e
    let N := Geometry.rectangles (Geometry.source e)
    let U := fun p : HSet.square × Plane =>
      flowDerivative (B.time p.1) (N.chart p.1) (N.chartDerivative p.2)
    let F := fun p : HSet.square × Plane => field (B.point p.1)
    have hU : Continuous U :=
      (flowDerivative_continuous.comp ((B.time_continuous.comp continuous_fst).prodMk
        (N.chart_continuous.comp (continuous_subtype_val.comp continuous_fst)))).clm_apply
        (N.chartDerivative.continuous.comp continuous_snd)
    have hF : Continuous F := field_continuous.comp (B.point_continuous.comp continuous_fst)
    have hn : ∀ p : HSet.square × Plane, F p 2 ≠ 0 := fun p =>
      ne_of_gt (B.window.speed_pos.trans_le (B.window.hitPoint_speed (B.input p.1)))
    simpa only [SectionLegWindow.timeDerivative_apply, U, F, B, N, Function.comp_def,
      Pi.neg_apply, Pi.div_apply] using!
      (((continuous_apply 2).comp hU).div ((continuous_apply 2).comp hF) hn).neg
  simpa only [Function.comp_def, timeCovector] using!
    hh.comp (edge_continuous.prodMk (state_continuous.snd.prodMk hv))

def timeCoefficient (v : Base → Plane) (hv : Continuous v) : Base →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfCompact ⟨fun x => timeCovector x (v x),
    timeCovector_eval_continuous v hv⟩

/-- This cocycle is the derivative of the actual fixed-time ABC flow along
each actual return segment, expressed at the two chart representatives. -/
theorem derivative_lift (x : Base) (v : Plane) (c : ℝ) :
    derivative x (chartD x v + c • fieldAt x) =
      chartD (baseMap x) (act (matrix x) v) +
        (c - timeCovector x v) • fieldAt (baseMap x) := by
  have hh := (legWindows (edge x)).flowDerivative_lift (x.val 0).2 v c
  rw [← matrix_act x v, (edge_properties x).1, (edge_properties x).2.1,
    (edge_properties x).2.2] at hh
  simpa only [derivative, time, phase, chartD, fieldAt, timeCovector,
    baseMap, ClosedOrbits.shift, Int.zero_add] using! hh

def corrected (v : Base → Plane) (f : Base →ᵇ ℝ) (x : Base) : Space :=
  chartD x (v x) + f x • fieldAt x

theorem corrected_continuous (v : Base → Plane) (hv : Continuous v) (f : Base →ᵇ ℝ) :
    Continuous (corrected v f) :=
  (chartD_eval_continuous v hv).add (f.continuous.smul fieldAt_continuous)

theorem corrected_ne_zero (v : Base → Plane) (hv : ∀ x, v x ≠ 0) (f : Base →ᵇ ℝ) (x : Base) :
    corrected v f x ≠ 0 := by
  apply (Geometry.rectangles (x.val 0).1).correctedDirection_ne_zero
    (Geometry.rectangles_nondegenerate _) (fieldAt x) _ (hv x) (f x)
  have hh := Clearance.field_speed_uniform (x.val 0).1 (x.val 0).2.property
  change field ((Geometry.rectangles (x.val 0).1).chart (x.val 0).2) 2 ≠ 0
  linarith

theorem corrected_invariant (v : Base → Plane) (a f : Base →ᵇ ℝ)
    (hsec : ∀ x, act (matrix x) (v x) = a x • v (baseMap x))
    (hf : ∀ x, f x = timeCovector x (v x) + a x * f (baseMap x)) (x : Base) :
    derivative x (corrected v f x) = a x • corrected v f (baseMap x) := by
  rw [corrected, derivative_lift, hsec, map_smul]
  rw [show f x - timeCovector x (v x) = a x * f (baseMap x) by linarith [hf x]]
  simp only [corrected, smul_add, mul_smul]

/-- The stable correction is constructed for the actual physical derivative;
continuity and nonvanishing are conclusions, not assumptions about a lift. -/
theorem exists_contracting_direction (v : Base → Plane) (hv : Continuous v)
    (hv0 : ∀ x, v x ≠ 0) (a : Base →ᵇ ℝ) {q : NNReal} (hq : q < 1)
    (ha : ∀ x, |a x| ≤ q)
    (hsec : ∀ x, act (matrix x) (v x) = a x • v (baseMap x)) :
    ∃ f : Base →ᵇ ℝ, Continuous (corrected v f) ∧
      (∀ x, corrected v f x ≠ 0) ∧
      (∀ x, derivative x (corrected v f x) = a x • corrected v f (baseMap x)) ∧
      ‖f‖ ≤ ‖timeCoefficient v hv‖ / (1 - (q : ℝ)) := by
  obtain ⟨f, hf, _⟩ := ContractingCohomology.exists_unique_solution
    ⟨baseMap, baseMap.continuous⟩ a (timeCoefficient v hv) hq ha
  exact ⟨f, corrected_continuous v hv f, corrected_ne_zero v hv0 f,
    corrected_invariant v a f hsec hf,
    ContractingCohomology.solution_norm_bound ⟨baseMap, baseMap.continuous⟩
      a (timeCoefficient v hv) f hq ha hf⟩

/-- The unstable correction is also constructed for the actual cocycle;
its inverse multiplier must satisfy the displayed strict contraction bound. -/
theorem exists_expanding_direction (v : Base → Plane) (hv : Continuous v)
    (hv0 : ∀ x, v x ≠ 0) (a : Base →ᵇ ℝ) (ha0 : ∀ x, a x ≠ 0)
    {q : NNReal} (hq : q < 1) (ha : ∀ x, |(a x)⁻¹| ≤ q)
    (hsec : ∀ x, act (matrix x) (v x) = a x • v (baseMap x)) :
    ∃ f : Base →ᵇ ℝ, Continuous (corrected v f) ∧
      (∀ x, corrected v f x ≠ 0) ∧
      (∀ x, derivative x (corrected v f x) = a x • corrected v f (baseMap x)) ∧
      ‖f‖ ≤ (q : ℝ) * ‖timeCoefficient v hv‖ / (1 - (q : ℝ)) := by
  obtain ⟨f, hf, _⟩ := ExpandingCohomology.exists_unique_solution
    baseMap a (timeCoefficient v hv) ha0 hq ha
  exact ⟨f, corrected_continuous v hv f, corrected_ne_zero v hv0 f,
    corrected_invariant v a f hsec hf,
    ExpandingCohomology.solution_norm_bound baseMap a (timeCoefficient v hv) f ha0 hq ha hf⟩

end
end ABCFlow.PhysicalReturnCocycle
