/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankATransportedCones
import ABCFlow.BankAChartField
import ABCFlow.BankABasinSaturation

/-! Unconditional transverse actual manifold charts along the complete short
Bank A representative. Endpoint phases come from the constructed analytic
charts, and all propagated normals are actual inverse-derivative transports. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankAShortTransversality
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAFlowInvariance
open BankAChartNormals BankAChartField AdjointFlowNormals BankATransportedCones

def endpointAngle (alpha : Bool) : ℝ := if alpha then -Real.pi/4 else Real.pi/4

theorem endpoint_row (alpha : Bool) :
    row (chartNormal alpha 0) = ![1/3,sign alpha/3,1/3] := by
  ext i
  change ((basis alpha).symm (axis i)).2 -
    graphDerivative alpha 0 ((basis alpha).symm (axis i)).1 = _
  rw [graphDerivative_zero]
  simp only [ContinuousLinearMap.zero_apply,sub_zero]
  change ((axis i) 0 + sign alpha * (axis i) 1 + (axis i) 2)/3 = _
  fin_cases i <;> simp [axis,Pi.single_apply]

theorem endpoint_phase (alpha : Bool) : phase (chartNormal alpha 0) = endpointAngle alpha := by
  have hc : Real.cos (endpointAngle alpha) = Real.sqrt 2/2 := by
    cases alpha <;> simp [endpointAngle,neg_div,Real.cos_pi_div_four]
  have hs : Real.sin (endpointAngle alpha) = sign alpha * Real.sqrt 2/2 := by
    cases alpha <;> simp [endpointAngle,sign,neg_div,Real.sin_pi_div_four]
  have hh : endpointAngle alpha ∈ Ioc (-Real.pi) Real.pi := by
    cases alpha <;> simp only [endpointAngle,Bool.false_eq_true,↓reduceIte]
    all_goals constructor <;> linarith [Real.pi_pos]
  have ha : Complex.arg ((Real.sqrt 2/3 : ℝ) *
      ((Real.cos (endpointAngle alpha) : ℂ) +
        (Real.sin (endpointAngle alpha) : ℂ) * Complex.I)) = endpointAngle alpha := by
    simpa only [Complex.ofReal_cos,Complex.ofReal_sin] using
      Complex.arg_mul_cos_add_sin_mul_I (by positivity : 0 < Real.sqrt 2/3) hh
  have he : ((1/3 : ℝ) : ℂ) + ((sign alpha/3 : ℝ) : ℂ) * Complex.I =
      (Real.sqrt 2/3 : ℝ) * ((Real.cos (endpointAngle alpha) : ℂ) +
        (Real.sin (endpointAngle alpha) : ℂ) * Complex.I) := by
    rw [hc,hs]
    apply Complex.ext <;>
      simp only [Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im,
        Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,
        mul_zero,zero_mul,sub_zero,zero_add,add_zero,mul_one]
    all_goals cases alpha <;> norm_num [sign] <;>
      nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  unfold phase
  rw [endpoint_row]
  change Complex.arg (((1/3 : ℝ) : ℂ) + ((sign alpha/3 : ℝ) : ℂ) * Complex.I) = _
  rw [he]
  exact ha

theorem phase_continuousAt_zero (alpha : Bool) :
    ContinuousAt (fun u => phase (chartNormal alpha u)) 0 := by
  have h0 : ContinuousAt (fun u => row (chartNormal alpha u) 0) 0 :=
    (chartNormal_continuousAt_zero alpha).clm_apply continuousAt_const
  have h1 : ContinuousAt (fun u => row (chartNormal alpha u) 1) 0 :=
    (chartNormal_continuousAt_zero alpha).clm_apply continuousAt_const
  have hc : ContinuousAt (fun u => (row (chartNormal alpha u) 0 : ℂ) +
      (row (chartNormal alpha u) 1 : ℂ) * Complex.I) 0 :=
    (Complex.continuous_ofReal.continuousAt.comp h0).add
      ((Complex.continuous_ofReal.continuousAt.comp h1).mul continuousAt_const)
  apply (Complex.continuousAt_arg ?_).comp hc
  left
  simp only [endpoint_row,Matrix.cons_val_zero,Matrix.cons_val_succ,
    Complex.add_re,Complex.ofReal_re,Complex.mul_re,Complex.ofReal_im,
    Complex.I_re,Complex.I_im,mul_zero,zero_mul,sub_zero,add_zero]
  norm_num

theorem phase_near_zero (alpha : Bool) :
    ∀ᶠ u in 𝓝 (0 : Plane), phase (chartNormal alpha u) ∈
      Icc (endpointAngle alpha-Real.pi/6) (endpointAngle alpha+Real.pi/6) := by
  have hmem : Ioo (endpointAngle alpha-Real.pi/6) (endpointAngle alpha+Real.pi/6) ∈
      𝓝 (phase (chartNormal alpha 0)) := by
    rw [endpoint_phase]
    exact Ioo_mem_nhds (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have he : ∀ᶠ u in 𝓝 (0 : Plane), phase (chartNormal alpha u) ∈
      Ioo (endpointAngle alpha-Real.pi/6) (endpointAngle alpha+Real.pi/6) :=
    (phase_continuousAt_zero alpha) hmem
  exact he.mono fun _ h => ⟨h.1.le,h.2.le⟩

theorem short_in_basin (alpha : Bool) :
    Tendsto (fun t => coverFlow t (trajectory (-1) 0)) (basinFilter alpha)
      (𝓝 (equilibrium alpha)) := by
  have he : (fun t => coverFlow t (trajectory (-1) 0)) = trajectory (-1) :=
    funext fun t => (trajectory_eq_coverFlow (-1) t).symm
  rw [he]
  cases alpha
  · exact short_complete_heteroclinic.2.2.1
  · exact short_complete_heteroclinic.2.2.2

def tailTime (alpha : Bool) (n : ℕ) : ℝ := (n : ℝ)*time alpha
def tailCoordinate (alpha : Bool) (n : ℕ) : Plane :=
  (coordinates alpha (trajectory (-1) (tailTime alpha n))).1

theorem tailCoordinate_tendsto (alpha : Bool) :
    Tendsto (tailCoordinate alpha) atTop (𝓝 0) := by
  have hn : Tendsto (fun n : ℕ => (coverFlow (time alpha))^[n] (trajectory (-1) 0))
      atTop (𝓝 (equilibrium alpha)) := by
    cases alpha
    · exact (FlowDiscreteConvergence.tendsto_backward_iff_iterate coverFlow
        (flow_fixed (equilibrium_field false))).mp (short_in_basin false)
    · exact (FlowDiscreteConvergence.tendsto_flow_iff_iterate coverFlow
        (flow_fixed (equilibrium_field true))).mp (short_in_basin true)
  have hc := (coordinates_continuous alpha).continuousAt.tendsto.comp hn
  have hz : coordinates alpha (equilibrium alpha) = 0 := by simp [coordinates]
  rw [hz] at hc
  have hh := continuous_fst.continuousAt.tendsto.comp hc
  simpa only [tailCoordinate,tailTime,Function.comp_def,flow_iterates,
    ← trajectory_eq_coverFlow,Prod.fst_zero] using! hh

theorem tail_good (alpha : Bool) : ∀ᶠ n : ℕ in atTop,
    trajectory (-1) (tailTime alpha n) = chart alpha (tailCoordinate alpha n) ∧
    ‖tailCoordinate alpha n‖ < (data alpha).radius ∧
    AnalyticAt ℝ (data alpha).graph (tailCoordinate alpha n) ∧
    chartNormal alpha (tailCoordinate alpha n) (field (chart alpha (tailCoordinate alpha n))) = 0 ∧
    phase (chartNormal alpha (tailCoordinate alpha n)) ∈
      Icc (endpointAngle alpha-Real.pi/6) (endpointAngle alpha+Real.pi/6) := by
  have hchart := basin_eventually_in_chart alpha (short_in_basin alpha)
  have hu := tailCoordinate_tendsto alpha
  have hr := hu (Metric.ball_mem_nhds (0 : Plane) (data alpha).radius_pos)
  have hd := hu (data alpha).analytic.eventually_analyticAt
  have hf := hu (chartNormal_field alpha)
  have hp := hu (phase_near_zero alpha)
  filter_upwards [hchart,hr,hd,hf,hp] with n hc hr hd hf hp
  refine ⟨?_,?_,hd,hf,hp⟩
  · simpa only [tailTime,tailCoordinate,← trajectory_eq_coverFlow] using hc
  · simpa only [Set.mem_preimage,Metric.mem_ball,dist_zero_right] using hr

theorem flowedChart_analyticAt (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : AnalyticAt ℝ (data alpha).graph u) :
    AnalyticAt ℝ (flowedChart alpha t) u := by
  have hc : AnalyticAt ℝ (chart alpha) u :=
    analyticAt_const.add (((basis alpha).toContinuousLinearMap.analyticAt _).comp
      (analyticAt_id.prod hu))
  exact (coverFlow_analyticAt_spatial t (chart alpha u)).comp hc

/-- At every point of the complete short orbit there are two actual analytic
manifold charts through that point whose derivative ranges span physical space.
Their seed points lie in the certified local stable/backward-stable charts. -/
theorem short_actual_transverse_charts (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane,
      a ≤ b ∧ b ≤ c ∧ ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (flowedChart false (b-a)) u ∧ AnalyticAt ℝ (flowedChart true (b-c)) v ∧
      flowedChart false (b-a) u = trajectory (-1) b ∧
      flowedChart true (b-c) v = trajectory (-1) b ∧
      LinearMap.range (fderiv ℝ (flowedChart false (b-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (flowedChart true (b-c)) v).toLinearMap = ⊤ := by
  have hb : ∀ᶠ n : ℕ in atTop, tailTime false n ≤ b := by
    have h := (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop)
      (eventually_le_atBot b)
    simpa [tailTime,time,Function.comp_def] using h
  have ha : ∀ᶠ n : ℕ in atTop, b ≤ tailTime true n := by
    have h := (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
      (eventually_ge_atTop b)
    simpa [tailTime,time] using h
  obtain ⟨i,⟨hi,hbi⟩⟩ := ((tail_good false).and hb).exists
  obtain ⟨j,⟨hj,hbj⟩⟩ := ((tail_good true).and ha).exists
  let a := tailTime false i
  let c := tailTime true j
  let u := tailCoordinate false i
  let v := tailCoordinate true j
  have hfu : chartNormal false u (field (trajectory (-1) a)) = 0 := by
    rw [hi.1]
    exact hi.2.2.2.1
  have hfv : chartNormal true v (field (trajectory (-1) c)) = 0 := by
    rw [hj.1]
    exact hj.2.2.2.1
  have hpu : phase (chartNormal false u) ∈ betaCone := hi.2.2.2.2
  have hpv : phase (chartNormal true v) ∈ alphaCone := hj.2.2.2.2
  have hsup := short_transported_planes_sup hbi hbj
    (chartNormal_ne_zero false u) (chartNormal_ne_zero true v) hfu hfv hpu hpv
  refine ⟨a,c,u,v,hbi,hbj,hi.2.1,hj.2.1,
    flowedChart_analyticAt false (b-a) hi.2.2.1,
    flowedChart_analyticAt true (b-c) hj.2.2.1,?_,?_,?_⟩
  · change coverFlow (b-a) (chart false u) = _
    rw [← hi.1]
    exact BankATransportedArgument.flow_shift (-1) a b
  · change coverFlow (b-c) (chart true v) = _
    rw [← hj.1]
    exact BankATransportedArgument.flow_shift (-1) c b
  · rw [(flowedChart_hasFDerivAt false (b-a) hi.2.2.1.differentiableAt).fderiv,
      (flowedChart_hasFDerivAt true (b-c) hj.2.2.1.differentiableAt).fderiv,
      flowedNormal_plane,flowedNormal_plane]
    simpa only [BankATransportedArgument.normal,flowedNormal,hi.1,hj.1] using hsup

end ABCFlow.BankAShortTransversality
