/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAShortTransversality
import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2

/-! The Euclidean sine bound for the actual short-arc tangent planes.
Euclidean normals use the L2 space explicitly, not the ambient sup norm
used for validated differential equations. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankAEuclideanAngle
open BankA BankATransportedCones

def euclideanNormal (p : ℝ) : EuclideanSpace ℝ (Fin 3) :=
  WithLp.toLp 2 ![Real.cos p, Real.sin p, Real.cos p]

theorem inner_normals (p q : ℝ) :
    inner ℝ (euclideanNormal p) (euclideanNormal q) =
      2 * Real.cos p * Real.cos q + Real.sin p * Real.sin q := by
  simp [euclideanNormal, PiLp.inner_apply, Fin.sum_univ_succ]
  ring

theorem norm_sq (p : ℝ) : ‖euclideanNormal p‖^2 = 2*(Real.cos p)^2+(Real.sin p)^2 := by
  simp [EuclideanSpace.real_norm_sq_eq,euclideanNormal,Fin.sum_univ_succ]
  nlinarith [Real.sin_sq_add_cos_sq p]

theorem norm_sq_le_two (p : ℝ) : ‖euclideanNormal p‖^2 ≤ 2 := by
  rw [norm_sq]
  nlinarith [Real.sin_sq_add_cos_sq p, sq_nonneg (Real.sin p)]

theorem cone_sin_difference {p q : ℝ} (hp : p ∈ betaCone) (hq : q ∈ alphaCone) :
    (1/2 : ℝ) ≤ Real.sin (p-q) := by
  have hlo : Real.pi/6 ≤ p-q := by
    rcases hp with ⟨hp0,hp1⟩
    rcases hq with ⟨hq0,hq1⟩
    linarith
  have hhi : p-q ≤ Real.pi-Real.pi/6 := by
    rcases hp with ⟨hp0,hp1⟩
    rcases hq with ⟨hq0,hq1⟩
    linarith
  by_cases h : p-q ≤ Real.pi/2
  · simpa only [Real.sin_pi_div_six] using
      Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [Real.pi_pos]) h hlo
  · have hh := Real.sin_le_sin_of_le_of_le_pi_div_two
      (by linarith [Real.pi_pos] : -(Real.pi/2) ≤ Real.pi/6)
      (by linarith : Real.pi-(p-q) ≤ Real.pi/2)
      (by linarith : Real.pi/6 ≤ Real.pi-(p-q))
    simpa only [Real.sin_pi_div_six,Real.sin_pi_sub] using hh

/-- The sine is unchanged when replacing a vector angle by the acute angle
between its unoriented normal lines. -/
theorem short_euclidean_sine_bound {p q : ℝ} (hp : p ∈ betaCone) (hq : q ∈ alphaCone) :
    Real.sqrt 2/4 ≤ Real.sin (InnerProductGeometry.angle (euclideanNormal p) (euclideanNormal q)) := by
  let S := Real.sin (InnerProductGeometry.angle (euclideanNormal p) (euclideanNormal q))
  have hS : 0 ≤ S := InnerProductGeometry.sin_angle_nonneg _ _
  have hsin := cone_sin_difference hp hq
  have hgram :
      inner ℝ (euclideanNormal p) (euclideanNormal p) *
        inner ℝ (euclideanNormal q) (euclideanNormal q) -
      inner ℝ (euclideanNormal p) (euclideanNormal q) *
        inner ℝ (euclideanNormal p) (euclideanNormal q) = 2*(Real.sin (p-q))^2 := by
    simp only [inner_normals,Real.sin_sub]
    ring
  have he := InnerProductGeometry.sin_angle_mul_norm_mul_norm (euclideanNormal p) (euclideanNormal q)
  rw [hgram] at he
  have hsquare := Real.sq_sqrt (show 0 ≤ 2*(Real.sin (p-q))^2 by positivity)
  rw [← he] at hsquare
  have hprod : (‖euclideanNormal p‖ * ‖euclideanNormal q‖)^2 ≤ 4 := by
    rw [mul_pow]
    have hmul := mul_le_mul (norm_sq_le_two p) (norm_sq_le_two q)
      (sq_nonneg ‖euclideanNormal q‖) (by norm_num : (0 : ℝ) ≤ 2)
    norm_num at hmul ⊢
    exact hmul
  have hsprod := mul_le_mul_of_nonneg_left hprod (sq_nonneg S)
  have hs : (1/8 : ℝ) ≤ S^2 := by
    change (S*(‖euclideanNormal p‖*‖euclideanNormal q‖))^2 = _ at hsquare
    rw [mul_pow] at hsquare
    nlinarith
  change Real.sqrt 2/4 ≤ S
  nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num),Real.sqrt_nonneg (2 : ℝ)]

end ABCFlow.BankAEuclideanAngle
namespace ABCFlow.BankAEuclideanAngle
open Filter BankA BankASaddleTimeMaps BankAInvariantManifolds BankAChartNormals
open BankAShortTransversality BankATransportedCones
open scoped Topology

/-- Actual analytic manifold charts and their Euclidean normal angles at
every point of the complete short representative. -/
theorem short_actual_angle_charts (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane, ∃ p q : ℝ,
      ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (flowedChart false (b-a)) u ∧
      AnalyticAt ℝ (flowedChart true (b-c)) v ∧
      flowedChart false (b-a) u = trajectory (-1) b ∧
      flowedChart true (b-c) v = trajectory (-1) b ∧
      LinearMap.range (fderiv ℝ (flowedChart false (b-a)) u).toLinearMap = normalPlane (polarNormal p) ∧
      LinearMap.range (fderiv ℝ (flowedChart true (b-c)) v).toLinearMap = normalPlane (polarNormal q) ∧
      Real.sqrt 2/4 ≤ Real.sin (InnerProductGeometry.angle (euclideanNormal p) (euclideanNormal q)) := by
  have hb : ∀ᶠ n : ℕ in atTop, tailTime false n ≤ b := by
    have h := (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop) (eventually_le_atBot b)
    simpa [tailTime,time,Function.comp_def] using h
  have ha : ∀ᶠ n : ℕ in atTop, b ≤ tailTime true n := by
    have h := (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
      (eventually_ge_atTop b)
    simpa [tailTime,time] using h
  obtain ⟨i,hi,hbi⟩ := ((tail_good false).and hb).exists
  obtain ⟨j,hj,hbj⟩ := ((tail_good true).and ha).exists
  let a := tailTime false i
  let c := tailTime true j
  let u := tailCoordinate false i
  let v := tailCoordinate true j
  have hfu : chartNormal false u (field (trajectory (-1) a)) = 0 := by
    rw [hi.1]; exact hi.2.2.2.1
  have hfv : chartNormal true v (field (trajectory (-1) c)) = 0 := by
    rw [hj.1]; exact hj.2.2.2.1
  obtain ⟨p,hp,hplane⟩ := short_beta_plane hbi (chartNormal_ne_zero false u) hfu hi.2.2.2.2
  obtain ⟨q,hq,hplane'⟩ := short_alpha_plane hbj (chartNormal_ne_zero true v) hfv hj.2.2.2.2
  refine ⟨a,c,u,v,p,q,hi.2.1,hj.2.1,
    flowedChart_analyticAt false (b-a) hi.2.2.1,
    flowedChart_analyticAt true (b-c) hj.2.2.1,?_,?_,?_,?_,short_euclidean_sine_bound hp hq⟩
  · change coverFlow (b-a) (chart false u) = _
    rw [← hi.1]
    exact BankATransportedArgument.flow_shift (-1) a b
  · change coverFlow (b-c) (chart true v) = _
    rw [← hj.1]
    exact BankATransportedArgument.flow_shift (-1) c b
  · rw [(flowedChart_hasFDerivAt false (b-a) hi.2.2.1.differentiableAt).fderiv,flowedNormal_plane]
    simpa only [BankATransportedArgument.normal,flowedNormal,hi.1] using hplane
  · rw [(flowedChart_hasFDerivAt true (b-c) hj.2.2.1.differentiableAt).fderiv,flowedNormal_plane]
    simpa only [BankATransportedArgument.normal,flowedNormal,hj.1] using hplane'

end ABCFlow.BankAEuclideanAngle
