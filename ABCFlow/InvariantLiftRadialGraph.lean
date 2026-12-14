/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftCircle
import ABCFlow.RealAngleGraph
import ABCFlow.RotationAverage

/-! The same actual invariant circle as a positive output-angle radial graph.
Only the schedule-independent lift and its sharp displacement bounds are used. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological RealPair

variable {K : ℂ → ℂ} {ω : ℝ} {M : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω M D)

def AnalyticInvariantLift.angularTrace (u : ℝ) : ℝ := (L.curve (u : ℂ)).1.re
def AnalyticInvariantLift.radialTrace (u : ℝ) : ℝ := (L.curve (u : ℂ)).2.re

theorem AnalyticInvariantLift.trace_displacement_bounds (u : ℝ) :
    |L.angularTrace u-u| ≤ L.displacement ∧ |L.radialTrace u-L.center| ≤ L.displacement := by
  have hh := L.bound _ (L.real_angle_mem u)
  constructor
  · have hp := (Complex.abs_re_le_norm
      (L.curve (u : ℂ)-((u : ℂ),(L.center : ℂ))).1).trans ((norm_fst_le _).trans hh)
    simpa only [angularTrace, Prod.fst_sub, Complex.sub_re, Complex.ofReal_re] using hp
  · have hp := (Complex.abs_re_le_norm
      (L.curve (u : ℂ)-((u : ℂ),(L.center : ℂ))).2).trans ((norm_snd_le _).trans hh)
    simpa only [radialTrace, Prod.snd_sub, Complex.sub_re, Complex.ofReal_re] using hp

theorem AnalyticInvariantLift.angular_displacement_lipschitz :
    LipschitzWith (1/2 : ℝ≥0) (fun u => L.angularTrace u-u) := by
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  have hh := L.lip _ (L.real_angle_mem u) _ (L.real_angle_mem v)
  have hp := (Complex.abs_re_le_norm
    (((L.curve (u : ℂ)-((u : ℂ),(L.center : ℂ)))-
      (L.curve (v : ℂ)-((v : ℂ),(L.center : ℂ)))).1)).trans ((norm_fst_le _).trans hh)
  simpa only [angularTrace, Prod.fst_sub, Complex.sub_re, Complex.ofReal_re,
    ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs,
    NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] using hp

theorem AnalyticInvariantLift.radial_trace_lipschitz :
    LipschitzWith (1/2 : ℝ≥0) L.radialTrace := by
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  have hh := L.lip _ (L.real_angle_mem u) _ (L.real_angle_mem v)
  have hp := (Complex.abs_re_le_norm
    (((L.curve (u : ℂ)-((u : ℂ),(L.center : ℂ)))-
      (L.curve (v : ℂ)-((v : ℂ),(L.center : ℂ)))).2)).trans ((norm_snd_le _).trans hh)
  simpa only [radialTrace, Prod.snd_sub, Complex.sub_re, Complex.ofReal_re,
    sub_sub_sub_cancel_right, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs,
    NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] using hp

def AnalyticInvariantLift.angleOrderIso : ℝ ≃o ℝ :=
  RealAngleGraph.angleEquiv L.angular_displacement_lipschitz (by norm_num)
    (fun u => (L.trace_displacement_bounds u).1)

theorem AnalyticInvariantLift.angle_order_iso_apply (u : ℝ) :
    L.angleOrderIso u=L.angularTrace u := by
  change u+(L.angularTrace u-u)=L.angularTrace u
  ring

theorem AnalyticInvariantLift.angle_inverse_lipschitz : LipschitzWith 2 L.angleOrderIso.symm := by
  have hsep (u v : ℝ) : |u-v| ≤ 2*|L.angularTrace u-L.angularTrace v| := by
    have hh := norm_sub_le (L.angularTrace u-L.angularTrace v)
      ((L.angularTrace u-u)-(L.angularTrace v-v))
    have he : (L.angularTrace u-L.angularTrace v)-
        ((L.angularTrace u-u)-(L.angularTrace v-v))=u-v := by ring
    rw [he] at hh
    have hl := lipschitzWith_iff_norm_sub_le.mp L.angular_displacement_lipschitz u v
    simp only [Real.norm_eq_abs, NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] at hh hl
    linarith
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  have hh := hsep (L.angleOrderIso.symm u) (L.angleOrderIso.symm v)
  rw [← L.angle_order_iso_apply, ← L.angle_order_iso_apply,
    OrderIso.apply_symm_apply, OrderIso.apply_symm_apply] at hh
  simpa only [Real.norm_eq_abs, NNReal.coe_ofNat] using hh

theorem AnalyticInvariantLift.traces_deck (u : ℝ) :
    L.angularTrace (u+2*Real.pi)=L.angularTrace u+2*Real.pi ∧
    L.radialTrace (u+2*Real.pi)=L.radialTrace u := by
  have hh : L.curve ((u+2*Real.pi : ℝ) : ℂ)=translate (2*Real.pi) (L.curve (u : ℂ)) := by
    simpa only [Int.cast_one, one_mul, Complex.ofReal_add] using L.deck 1 _ (L.real_angle_mem u)
  constructor
  · simpa only [angularTrace, translate, Complex.add_re, Complex.ofReal_re] using
      congrArg (fun p : ℂ × ℂ => p.1.re) hh
  · simpa only [radialTrace, translate] using congrArg (fun p : ℂ × ℂ => p.2.re) hh

def AnalyticInvariantLift.graphRadiusReal (θ : ℝ) : ℝ := L.radialTrace (L.angleOrderIso.symm θ)

theorem AnalyticInvariantLift.graph_radius_lipschitz : LipschitzWith 1 L.graphRadiusReal := by
  have hh := L.radial_trace_lipschitz.comp L.angle_inverse_lipschitz
  norm_num at hh
  exact hh

theorem AnalyticInvariantLift.graph_radius_periodic :
    Function.Periodic L.graphRadiusReal (2*Real.pi) := by
  have hd (u : ℝ) : L.angleOrderIso (u+2*Real.pi)=L.angleOrderIso u+2*Real.pi := by
    simpa only [L.angle_order_iso_apply] using (L.traces_deck u).1
  intro θ
  unfold graphRadiusReal
  rw [RotationAverage.inverse_deck L.angleOrderIso hd]
  exact (L.traces_deck _).2

theorem AnalyticInvariantLift.graph_radius_bounds (θ : ℝ) :
    L.center-L.displacement ≤ L.graphRadiusReal θ ∧
      L.graphRadiusReal θ ≤ L.center+L.displacement :=
  L.radial_bounds (L.angleOrderIso.symm θ)

def AnalyticInvariantLift.graphRadius : Circle → ℝ := CircleRadialLift.radius L.graph_radius_periodic

theorem AnalyticInvariantLift.graph_radius_continuous : Continuous L.graphRadius :=
  CircleRadialLift.radius_continuous L.graph_radius_periodic L.graph_radius_lipschitz.continuous

theorem AnalyticInvariantLift.invariant_circle_radial_graph :
    Set.range L.invariantCircle=RadialGeometry.graph L.graphRadius := by
  ext ξ
  constructor
  · rintro ⟨w,rfl⟩
    obtain ⟨u,rfl⟩ := Circle.exp_surjective w
    refine ⟨Circle.exp (L.angleOrderIso u),?_⟩
    change L.graphRadius (Circle.exp (L.angleOrderIso u)) •
      (Circle.exp (L.angleOrderIso u) : ℂ)=L.invariantCircle (Circle.exp u)
    rw [L.invariant_circle_exp u, graphRadius, CircleRadialLift.radius_exp,
      graphRadiusReal, OrderIso.symm_apply_apply, L.angle_order_iso_apply]
    rfl
  · rintro ⟨w,rfl⟩
    obtain ⟨θ,rfl⟩ := Circle.exp_surjective w
    refine ⟨Circle.exp (L.angleOrderIso.symm θ),?_⟩
    rw [L.invariant_circle_exp]
    change L.radialTrace (L.angleOrderIso.symm θ) •
      (Circle.exp (L.angularTrace (L.angleOrderIso.symm θ)) : ℂ)=
      L.graphRadius (Circle.exp θ) • (Circle.exp θ : ℂ)
    rw [← L.angle_order_iso_apply, OrderIso.apply_symm_apply,
      graphRadius, CircleRadialLift.radius_exp]
    rfl

end ABCFlow.Moser

