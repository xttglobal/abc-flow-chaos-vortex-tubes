/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAShortCoordinates

/-! Actual short-orbit chart normals, transported into the rational spatial
coordinate without assuming a normal, angle, or endpoint enclosure. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankAShortActualArguments
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAFlowInvariance
open BankAChartNormals BankAChartField BankAShortTransversality
open AdjointFlowNormals BankATransportedCones BankAShortCoordinates BankAShortPolynomial

def seed : ℝ := 1/1000000

theorem exists_beta_argument (b : ℝ) :
    ∃ a : ℝ, ∃ u : Plane, ∃ ψ : ℝ → ℝ,
      a ≤ b ∧ ‖u‖ < (data false).radius ∧ AnalyticAt ℝ (data false).graph u ∧
      (∀ t, flowedChart false (t-a) u = trajectory (-1) t) ∧
      (∀ t, LinearMap.range (fderiv ℝ (flowedChart false (t-a)) u).toLinearMap =
        normalPlane (polarNormal (ψ t))) ∧
      (∀ t, HasDerivAt ψ (projectiveField (parameter (-1) t) (ψ t)) t) ∧
      ψ b ∈ betaCone := by
  have ht : ∀ᶠ n : ℕ in atTop, tailTime false n ≤ b := by
    have h := (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop) (eventually_le_atBot b)
    simpa [tailTime,time,Function.comp_def] using h
  obtain ⟨n,hn,htn⟩ := ((tail_good false).and ht).exists
  let a := tailTime false n
  let u := tailCoordinate false n
  have hf : chartNormal false u (field (trajectory (-1) a)) = 0 := by
    rw [hn.1]; exact hn.2.2.2.1
  obtain ⟨ψ,ρ,hψ,_,_,hρ,hrep,hd⟩ :=
    BankATransportedArgument.exists_actual_projective_argument (by norm_num : (-1 : ℝ) ≠ 0)
      a (chartNormal_ne_zero false u) hf
  refine ⟨a,u,ψ,htn,hn.2.1,hn.2.2.1,?_,?_,hd,?_⟩
  · intro t
    change coverFlow (t-a) (chart false u) = _
    rw [← hn.1]
    exact BankATransportedArgument.flow_shift (-1) a t
  · intro t
    rw [(flowedChart_hasFDerivAt false (t-a) hn.2.2.1.differentiableAt).fderiv,
      flowedNormal_plane]
    unfold flowedNormal
    rw [← hn.1]
    change normalPlane (BankATransportedArgument.normal (-1) a t (chartNormal false u)) = _
    rw [hrep t,normalPlane_smul (hρ t).ne']
    rfl
  · have hc := short_beta_cone_invariant (s := parameter (-1)) (a := a) (b := b)
      (fun t _ => ⟨(short_parameter_mem t).1.le,(short_parameter_mem t).2.le⟩)
      (fun t _ => hd t) (by simpa [hψ,phase,endpointAngle,u] using hn.2.2.2.2)
    exact hc ⟨htn,le_rfl⟩

theorem exists_alpha_argument (b : ℝ) :
    ∃ c : ℝ, ∃ v : Plane, ∃ ψ : ℝ → ℝ,
      b ≤ c ∧ ‖v‖ < (data true).radius ∧ AnalyticAt ℝ (data true).graph v ∧
      (∀ t, flowedChart true (t-c) v = trajectory (-1) t) ∧
      (∀ t, LinearMap.range (fderiv ℝ (flowedChart true (t-c)) v).toLinearMap =
        normalPlane (polarNormal (ψ t))) ∧
      (∀ t, HasDerivAt ψ (projectiveField (parameter (-1) t) (ψ t)) t) ∧
      ψ b ∈ alphaCone := by
  have ht : ∀ᶠ n : ℕ in atTop, b ≤ tailTime true n := by
    have h := (tendsto_natCast_atTop_atTop : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop)
      (eventually_ge_atTop b)
    simpa [tailTime,time] using h
  obtain ⟨n,hn,htn⟩ := ((tail_good true).and ht).exists
  let c := tailTime true n
  let v := tailCoordinate true n
  have hf : chartNormal true v (field (trajectory (-1) c)) = 0 := by
    rw [hn.1]; exact hn.2.2.2.1
  obtain ⟨ψ,ρ,hψ,_,_,hρ,hrep,hd⟩ :=
    BankATransportedArgument.exists_actual_projective_argument (by norm_num : (-1 : ℝ) ≠ 0)
      c (chartNormal_ne_zero true v) hf
  refine ⟨c,v,ψ,htn,hn.2.1,hn.2.2.1,?_,?_,hd,?_⟩
  · intro t
    change coverFlow (t-c) (chart true v) = _
    rw [← hn.1]
    exact BankATransportedArgument.flow_shift (-1) c t
  · intro t
    rw [(flowedChart_hasFDerivAt true (t-c) hn.2.2.1.differentiableAt).fderiv,
      flowedNormal_plane]
    unfold flowedNormal
    rw [← hn.1]
    change normalPlane (BankATransportedArgument.normal (-1) c t (chartNormal true v)) = _
    rw [hrep t,normalPlane_smul (hρ t).ne']
    rfl
  · have hdrev (t : ℝ) : HasDerivAt (fun r => ψ (-r))
        (-projectiveField (parameter (-1) (-t)) (ψ (-t))) t := by
      simpa only [Function.comp_def,neg_one_smul] using (hd (-t)).scomp t (hasDerivAt_neg t)
    have hc := short_alpha_cone_invariant
      (s := fun t => parameter (-1) (-t)) (a := -c) (b := -b)
      (fun t _ => ⟨(short_parameter_mem (-t)).1.le,(short_parameter_mem (-t)).2.le⟩)
      (fun t _ => hdrev t) (by simpa [hψ,phase,endpointAngle,v] using hn.2.2.2.2)
    simpa only [neg_neg,alphaCone] using hc ⟨neg_le_neg htn,le_rfl⟩

theorem exists_beta :
    ∃ a : ℝ, ∃ u : Plane, ∃ χ : ℝ → ℝ,
      ‖u‖ < (data false).radius ∧ AnalyticAt ℝ (data false).graph u ∧
      (∀ t, flowedChart false (t-a) u = trajectory (-1) t) ∧
      (∀ x : ℝ, 0 < x → x < 1 →
        LinearMap.range (fderiv ℝ (flowedChart false (clock x-a)) u).toLinearMap =
          normalPlane (polarNormal (χ x))) ∧
      (∀ x : ℝ, 0 < x → x < 1 → HasDerivAt χ (angleField x (χ x)) x) ∧
      Real.arctan (1/4 : ℝ) ≤ χ seed ∧ χ seed ≤ Real.arctan 4 := by
  obtain ⟨a,u,ψ,_,hu,ha,hpoint,hplane,hd,hcone⟩ := exists_beta_argument (clock seed)
  refine ⟨a,u,fun x => ψ (clock x),hu,ha,hpoint,?_,?_,?_⟩
  · intro x _ _
    exact hplane (clock x)
  · intro x hx hx1
    exact argument_in_x hd hx hx1
  · exact BankALongCoordinates.betaCone_rational hcone

theorem exists_alpha_reflected :
    ∃ c : ℝ, ∃ v : Plane, ∃ χ : ℝ → ℝ,
      ‖v‖ < (data true).radius ∧ AnalyticAt ℝ (data true).graph v ∧
      (∀ t, flowedChart true (t-c) v = trajectory (-1) t) ∧
      (∀ x : ℝ, 0 < x → x < 1 →
        LinearMap.range (fderiv ℝ (flowedChart true (reflectionTime-clock x-c)) v).toLinearMap =
          normalPlane (polarNormal (-χ x))) ∧
      (∀ x : ℝ, 0 < x → x < 1 → HasDerivAt χ (angleField x (χ x)) x) ∧
      Real.arctan (1/4 : ℝ) ≤ χ seed ∧ χ seed ≤ Real.arctan 4 := by
  obtain ⟨c,v,ψ,_,hv,ha,hpoint,hplane,hd,hcone⟩ :=
    exists_alpha_argument (reflectionTime-clock seed)
  refine ⟨c,v,fun x => -ψ (reflectionTime-clock x),hv,ha,hpoint,?_,?_,?_⟩
  · intro x _ _
    simpa only [neg_neg] using hplane (reflectionTime-clock x)
  · intro x hx hx1
    exact reflected_argument_in_x hd hx hx1
  · exact BankALongCoordinates.betaCone_rational (BankALongCoordinates.alphaCone_neg hcone)

end ABCFlow.BankAShortActualArguments
