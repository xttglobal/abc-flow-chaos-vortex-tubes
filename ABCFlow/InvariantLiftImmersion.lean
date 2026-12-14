/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftRadialGraph
import ABCFlow.MoserPolarDerivative

/-! Holomorphic extension and nonvanishing planar derivative of the actual
circle trace, with the sharp lower radius from the invariant lift. -/
set_option autoImplicit false
noncomputable section
open scoped Topology
open Filter

namespace ABCFlow.Moser
open Cohomological RealPair

variable {K : ℂ → ℂ} {ω : ℝ} {M : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω M D)

def AnalyticInvariantLift.planarExtension (w : ℂ) : ℂ :=
  (L.curve w).2*Complex.exp ((L.curve w).1*Complex.I)

theorem AnalyticInvariantLift.planar_extension_analytic :
    AnalyticOnNhd ℂ L.planarExtension (strip L.width) := by
  have hh := L.analytic.differentiableOn
  exact (hh.snd.mul (hh.fst.mul_const Complex.I).cexp).analyticOnNhd (strip_open L.width)

theorem AnalyticInvariantLift.planar_extension_trace (u : ℝ) :
    L.planarExtension (u : ℂ)=L.planarParam u := by
  have hr := eq_realPart (L.real u)
  have h₁ : (L.curve (u : ℂ)).1=((L.curve (u : ℂ)).1.re : ℂ) := congrArg Prod.fst hr
  have h₂ : (L.curve (u : ℂ)).2=((L.curve (u : ℂ)).2.re : ℂ) := congrArg Prod.snd hr
  change (L.curve (u : ℂ)).2*Complex.exp ((L.curve (u : ℂ)).1*Complex.I)=
    (L.curve (u : ℂ)).2.re • (Circle.exp (L.curve (u : ℂ)).1.re : ℂ)
  rw [Complex.real_smul, Circle.coe_exp, ← h₁, ← h₂]

theorem AnalyticInvariantLift.traces_differentiable :
    Differentiable ℝ L.angularTrace ∧ Differentiable ℝ L.radialTrace := by
  have hh (u : ℝ) := L.analytic.differentiableOn.differentiableAt
    ((strip_open L.width).mem_nhds (L.real_angle_mem u))
  exact ⟨fun u => (hh u).fst.hasDerivAt.real_of_complex.differentiableAt,
    fun u => (hh u).snd.hasDerivAt.real_of_complex.differentiableAt⟩

theorem AnalyticInvariantLift.angular_deriv_lower (u : ℝ) :
    1/2 ≤ deriv L.angularTrace u := by
  have hh := (L.traces_differentiable.1 u).hasDerivAt.sub (hasDerivAt_id u)
  have hb := hh.le_of_lip' (by norm_num : (0 : ℝ) ≤ 1/2)
    (Eventually.of_forall (fun v => by
      simpa only [Pi.sub_apply, id_eq, NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat]
        using lipschitzWith_iff_norm_sub_le.mp L.angular_displacement_lipschitz v u))
  have ha : |deriv L.angularTrace u-1| ≤ 1/2 := by simpa only [Real.norm_eq_abs] using hb
  linarith [(abs_le.mp ha).1]

theorem AnalyticInvariantLift.planar_param_hasDerivAt (u : ℝ) :
    HasDerivAt L.planarParam
      ((((deriv L.radialTrace u : ℝ) : ℂ)+
        (L.radialTrace u : ℂ)*((deriv L.angularTrace u : ℝ) : ℂ)*Complex.I)*
        Complex.exp ((L.angularTrace u : ℂ)*Complex.I)) u := by
  change HasDerivAt (fun v : ℝ => polarReal (L.curve (v : ℂ))) _ u
  have hh := real_polar_hasDerivAt (L.traces_differentiable.1 u).hasDerivAt
    (L.traces_differentiable.2 u).hasDerivAt
  simpa only [planarParam, polarReal, angularTrace, radialTrace, Complex.real_smul, Circle.coe_exp]
    using hh

theorem AnalyticInvariantLift.planar_param_deriv_lower (u : ℝ) :
    (L.center-L.displacement)/2 ≤ ‖deriv L.planarParam u‖ := by
  rw [(L.planar_param_hasDerivAt u).deriv]
  exact real_polar_derivative_norm L.radial_margin.le (L.radial_bounds u).1 (L.angular_deriv_lower u)

theorem AnalyticInvariantLift.planar_param_deriv_ne (u : ℝ) : deriv L.planarParam u ≠ 0 := by
  intro he
  have hh := L.planar_param_deriv_lower u
  rw [he, norm_zero] at hh
  linarith [L.radial_margin]

theorem AnalyticInvariantLift.planar_extension_deriv_eq (u : ℝ) :
    deriv L.planarExtension (u : ℂ)=deriv L.planarParam u := by
  have hh := (L.planar_extension_analytic _ (L.real_angle_mem u)).differentiableAt.hasDerivAt.comp_ofReal
  have he : (fun v : ℝ => L.planarExtension (v : ℂ))=L.planarParam := funext L.planar_extension_trace
  rw [he] at hh
  exact hh.deriv.symm

theorem AnalyticInvariantLift.invariant_circle_annulus (w : Circle) :
    L.center-L.displacement ≤ ‖L.invariantCircle w‖ ∧
      ‖L.invariantCircle w‖ ≤ L.center+L.displacement := by
  obtain ⟨u,rfl⟩ := Circle.exp_surjective w
  rw [L.invariant_circle_exp u]
  change L.center-L.displacement ≤ ‖polarReal (L.curve (u : ℂ))‖ ∧
    ‖polarReal (L.curve (u : ℂ))‖ ≤ L.center+L.displacement
  rw [polarReal_norm, abs_of_pos (L.radial_pos u)]
  exact L.radial_bounds u

end ABCFlow.Moser

