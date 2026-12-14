/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAShortTransversality

/-! Actual endpoint germs for the complete long representative. The beta
chart is translated to the correct lift; the alpha chart is unchanged.
No normal solution or endpoint angle is assumed. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankALongGeometry
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAFlowInvariance
open BankAChartNormals BankAChartField BankAShortTransversality
open AdjointFlowNormals BankATransportedCones

def deckIndex (alpha : Bool) : Fin 3 → ℤ := if alpha then 0 else ![1,0,-1]
def translatedChart (alpha : Bool) (u : Plane) : Space := chart alpha u + deck (deckIndex alpha)
def translatedFlowedChart (alpha : Bool) (t : ℝ) (u : Plane) : Space :=
  coverFlow t (translatedChart alpha u)
def shiftedTrajectory (alpha : Bool) (t : ℝ) : Space := trajectory 1 t - deck (deckIndex alpha)
def tailCoordinate (alpha : Bool) (n : ℕ) : Plane :=
  (coordinates alpha (shiftedTrajectory alpha (tailTime alpha n))).1

theorem coverFlow_sub_deck (x : Space) (k : Fin 3 → ℤ) (t : ℝ) :
    coverFlow t (x-deck k) = coverFlow t x-deck k := by
  have h := coverFlow_deck (x-deck k) k t
  rw [sub_add_cancel] at h
  exact eq_sub_iff_add_eq.mpr h.symm

theorem shifted_flow (alpha : Bool) (t : ℝ) :
    coverFlow t (shiftedTrajectory alpha 0) = shiftedTrajectory alpha t := by
  rw [shiftedTrajectory,coverFlow_sub_deck,← trajectory_eq_coverFlow]
  rfl

theorem shifted_basin (alpha : Bool) :
    Tendsto (fun t => coverFlow t (shiftedTrajectory alpha 0)) (basinFilter alpha)
      (𝓝 (equilibrium alpha)) := by
  simp only [shifted_flow]
  cases alpha
  · have h := long_complete_heteroclinic.2.2.1.sub_const (deck ![1,0,-1])
    rw [long_start_deck,add_sub_cancel_right] at h
    exact h
  · have hz : deck (deckIndex true) = 0 := by ext i; simp [deck,deckIndex]
    simpa only [shiftedTrajectory,hz,sub_zero,basinFilter,equilibrium,↓reduceIte] using
      long_complete_heteroclinic.2.2.2

theorem tailCoordinate_tendsto (alpha : Bool) :
    Tendsto (tailCoordinate alpha) atTop (𝓝 0) := by
  have hn : Tendsto (fun n : ℕ => (coverFlow (time alpha))^[n] (shiftedTrajectory alpha 0))
      atTop (𝓝 (equilibrium alpha)) := by
    cases alpha
    · exact (FlowDiscreteConvergence.tendsto_backward_iff_iterate coverFlow
        (flow_fixed (equilibrium_field false))).mp (shifted_basin false)
    · exact (FlowDiscreteConvergence.tendsto_flow_iff_iterate coverFlow
        (flow_fixed (equilibrium_field true))).mp (shifted_basin true)
  have hc := (coordinates_continuous alpha).continuousAt.tendsto.comp hn
  have hz : coordinates alpha (equilibrium alpha) = 0 := by simp [coordinates]
  rw [hz] at hc
  have hh := continuous_fst.continuousAt.tendsto.comp hc
  simpa only [tailCoordinate,tailTime,Function.comp_def,flow_iterates,
    shifted_flow,Prod.fst_zero] using! hh

theorem tail_good (alpha : Bool) : ∀ᶠ n : ℕ in atTop,
    trajectory 1 (tailTime alpha n) = translatedChart alpha (tailCoordinate alpha n) ∧
    ‖tailCoordinate alpha n‖ < (data alpha).radius ∧
    AnalyticAt ℝ (data alpha).graph (tailCoordinate alpha n) ∧
    chartNormal alpha (tailCoordinate alpha n)
      (field (translatedChart alpha (tailCoordinate alpha n))) = 0 ∧
    phase (chartNormal alpha (tailCoordinate alpha n)) ∈
      Icc (endpointAngle alpha-Real.pi/6) (endpointAngle alpha+Real.pi/6) := by
  have hchart := basin_eventually_in_chart alpha (shifted_basin alpha)
  have hu := tailCoordinate_tendsto alpha
  have hr := hu (Metric.ball_mem_nhds (0 : Plane) (data alpha).radius_pos)
  have hd := hu (data alpha).analytic.eventually_analyticAt
  have hf := hu (chartNormal_field alpha)
  have hp := hu (phase_near_zero alpha)
  filter_upwards [hchart,hr,hd,hf,hp] with n hc hr hd hf hp
  refine ⟨?_,?_,hd,?_,hp⟩
  · rw [shifted_flow] at hc
    exact sub_eq_iff_eq_add.mp hc
  · simpa only [Set.mem_preimage,Metric.mem_ball,dist_zero_right] using hr
  · rw [translatedChart,field_deck]
    exact hf

theorem translatedChart_hasFDerivAt (alpha : Bool) {u : Plane}
    (hu : DifferentiableAt ℝ (data alpha).graph u) :
    HasFDerivAt (translatedChart alpha) (chartTangent alpha u) u :=
  (chart_hasFDerivAt alpha hu).add_const _

theorem translatedFlowedChart_analyticAt (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : AnalyticAt ℝ (data alpha).graph u) :
    AnalyticAt ℝ (translatedFlowedChart alpha t) u := by
  have hc : AnalyticAt ℝ (translatedChart alpha) u :=
    (analyticAt_const.add (((basis alpha).toContinuousLinearMap.analyticAt _).comp
      (analyticAt_id.prod hu))).add analyticAt_const
  exact (coverFlow_analyticAt_spatial t (translatedChart alpha u)).comp hc

theorem translatedFlowedChart_plane (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : DifferentiableAt ℝ (data alpha).graph u) :
    LinearMap.range (fderiv ℝ (translatedFlowedChart alpha t) u).toLinearMap =
      normalPlane (row (transport t (translatedChart alpha u) (chartNormal alpha u))) := by
  have hd := (coverFlow_differentiable t (translatedChart alpha u)).hasFDerivAt.comp u
    (translatedChart_hasFDerivAt alpha hu)
  have hd' : HasFDerivAt (translatedFlowedChart alpha t)
      ((flowDerivative t (translatedChart alpha u)).comp (chartTangent alpha u)) u := hd
  have hk : LinearMap.range
      ((flowDerivative t (translatedChart alpha u)).comp (chartTangent alpha u)).toLinearMap =
      LinearMap.ker (transport t (translatedChart alpha u) (chartNormal alpha u)).toLinearMap := by
    rw [transported_kernel,← chart_range_eq_kernel]
    exact LinearMap.range_comp _ _
  rw [hd'.fderiv,hk]
  ext v
  change transport t (translatedChart alpha u) (chartNormal alpha u) v = 0 ↔
    normalPair (row (transport t (translatedChart alpha u) (chartNormal alpha u))) v = 0
  rw [row_pairing]

theorem long_parameter_antitone : Antitone (parameter 1) := by
  intro a b hab
  have he : Real.exp (-rate*b) ≤ Real.exp (-rate*a) :=
    Real.exp_le_exp.mpr (by nlinarith [rate_pos])
  have ha := Real.arctan_strictMono.monotone (sub_le_sub_right he 1)
  simpa only [parameter,one_mul,add_comm] using
    add_le_add_left (mul_le_mul_of_nonneg_left ha (by norm_num : (0 : ℝ) ≤ 2)) Real.pi

/-- The actual beta germ gives a global real argument, in the endpoint cone
at any prescribed point of the proved long beta tail. -/
theorem exists_beta_argument (b : ℝ) (hb : 2*Real.pi-1/2 ≤ parameter 1 b) :
    ∃ a : ℝ, ∃ u : Plane, ∃ ψ : ℝ → ℝ,
      a ≤ b ∧ ‖u‖ < (data false).radius ∧
      AnalyticAt ℝ (data false).graph u ∧
      (∀ t, translatedFlowedChart false (t-a) u = trajectory 1 t) ∧
      (∀ t, LinearMap.range (fderiv ℝ (translatedFlowedChart false (t-a)) u).toLinearMap =
        normalPlane (polarNormal (ψ t))) ∧
      (∀ t, HasDerivAt ψ (projectiveField (parameter 1 t) (ψ t)) t) ∧
      ψ b ∈ betaCone := by
  have ht : ∀ᶠ n : ℕ in atTop, tailTime false n ≤ b := by
    have h := (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop) (eventually_le_atBot b)
    simpa [tailTime,time,Function.comp_def] using h
  obtain ⟨n,hn,htn⟩ := ((tail_good false).and ht).exists
  let a := tailTime false n
  let u := tailCoordinate false n
  have hf : chartNormal false u (field (trajectory 1 a)) = 0 := by
    rw [hn.1]; exact hn.2.2.2.1
  obtain ⟨ψ,ρ,hψ,_,_,hρ,hrep,hd⟩ :=
    BankATransportedArgument.exists_actual_projective_argument (by norm_num : (1 : ℝ) ≠ 0)
      a (chartNormal_ne_zero false u) hf
  refine ⟨a,u,ψ,htn,hn.2.1,hn.2.2.1,?_,?_,hd,?_⟩
  · intro t
    change coverFlow (t-a) (translatedChart false u) = _
    rw [← hn.1]
    exact BankATransportedArgument.flow_shift 1 a t
  · intro t
    rw [translatedFlowedChart_plane false (t-a) hn.2.2.1.differentiableAt,← hn.1]
    change normalPlane (BankATransportedArgument.normal 1 a t (chartNormal false u)) = _
    rw [hrep t,normalPlane_smul (hρ t).ne']
    rfl
  · have hc := long_beta_cone_invariant
      (s := parameter 1) (a := a) (b := b)
      (fun t ht => ⟨hb.trans (long_parameter_antitone ht.2),(long_parameter_mem t).2.le⟩)
      (fun t _ => hd t) (by simpa [hψ,phase,endpointAngle,u] using hn.2.2.2.2)
    exact hc ⟨htn,le_rfl⟩

/-- The alpha germ has the same actual global argument, with its cone
propagated in reverse physical time along the long alpha tail. -/
theorem exists_alpha_argument (b : ℝ) (hb : parameter 1 b ≤ Real.pi/2+1/2) :
    ∃ c : ℝ, ∃ v : Plane, ∃ ψ : ℝ → ℝ,
      b ≤ c ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (data true).graph v ∧
      (∀ t, translatedFlowedChart true (t-c) v = trajectory 1 t) ∧
      (∀ t, LinearMap.range (fderiv ℝ (translatedFlowedChart true (t-c)) v).toLinearMap =
        normalPlane (polarNormal (ψ t))) ∧
      (∀ t, HasDerivAt ψ (projectiveField (parameter 1 t) (ψ t)) t) ∧
      ψ b ∈ alphaCone := by
  have ht : ∀ᶠ n : ℕ in atTop, b ≤ tailTime true n := by
    have h := (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
      (eventually_ge_atTop b)
    simpa [tailTime,time] using h
  obtain ⟨n,hn,htn⟩ := ((tail_good true).and ht).exists
  let c := tailTime true n
  let v := tailCoordinate true n
  have hf : chartNormal true v (field (trajectory 1 c)) = 0 := by
    rw [hn.1]; exact hn.2.2.2.1
  obtain ⟨ψ,ρ,hψ,_,_,hρ,hrep,hd⟩ :=
    BankATransportedArgument.exists_actual_projective_argument (by norm_num : (1 : ℝ) ≠ 0)
      c (chartNormal_ne_zero true v) hf
  refine ⟨c,v,ψ,htn,hn.2.1,hn.2.2.1,?_,?_,hd,?_⟩
  · intro t
    change coverFlow (t-c) (translatedChart true v) = _
    rw [← hn.1]
    exact BankATransportedArgument.flow_shift 1 c t
  · intro t
    rw [translatedFlowedChart_plane true (t-c) hn.2.2.1.differentiableAt,← hn.1]
    change normalPlane (BankATransportedArgument.normal 1 c t (chartNormal true v)) = _
    rw [hrep t,normalPlane_smul (hρ t).ne']
    rfl
  · have hdrev (t : ℝ) : HasDerivAt (fun r => ψ (-r))
        (-projectiveField (parameter 1 (-t)) (ψ (-t))) t := by
      simpa only [Function.comp_def,neg_one_smul] using (hd (-t)).scomp t (hasDerivAt_neg t)
    have hc := long_alpha_cone_invariant
      (s := fun t => parameter 1 (-t)) (a := -c) (b := -b)
      (fun t ht => ⟨(long_parameter_mem (-t)).1.le,
        (long_parameter_antitone (by linarith [ht.2] : b ≤ -t)).trans hb⟩)
      (fun t _ => hdrev t) (by simpa [hψ,phase,endpointAngle,v] using hn.2.2.2.2)
    simpa only [neg_neg,alphaCone] using hc ⟨neg_le_neg htn,le_rfl⟩

end ABCFlow.BankALongGeometry
