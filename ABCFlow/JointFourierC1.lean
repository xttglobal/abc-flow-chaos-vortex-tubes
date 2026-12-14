/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointFourierSolution

/-! Joint complex C1 regularity of the explicit solution from a continuous
summable series of actual joint derivatives. No separate-to-joint inference. -/
set_option autoImplicit false
noncomputable section
open scoped Topology

namespace ABCFlow.Cohomological

theorem jointTermDerivative_continuousOn {a : ℤ → ℂ → ℂ} {P : Set ℂ}
    (ha : ∀ k, AnalyticOnNhd ℂ (a k) P) (ω σ : ℝ) (k : ℤ) :
    ContinuousOn (jointTermDerivative a ω k) (strip σ×ˢP) := by
  have haS : ContinuousOn (fun p : ℂ × ℂ => a k p.2) (strip σ×ˢP) :=
    (ha k).continuousOn.comp' continuous_snd.continuousOn (fun _ hp => hp.2)
  have ha'S : ContinuousOn (fun p : ℂ × ℂ => deriv (a k) p.2) (strip σ×ˢP) :=
    (ha k).deriv.continuousOn.comp' continuous_snd.continuousOn (fun _ hp => hp.2)
  have hq := haS.div_const (divisor ω k)
  have hq' := ha'S.div_const (divisor ω k)
  have hm : ContinuousOn (fun p : ℂ × ℂ => mode k p.1) (strip σ×ˢP) :=
    ((mode_differentiable k).continuous.comp continuous_fst).continuousOn
  have hm' : ContinuousOn (fun p : ℂ × ℂ => modeDerivative k p.1) (strip σ×ˢP) :=
    hm.const_mul (Complex.I*(k : ℂ))
  have hπz : ContinuousOn (fun _ : ℂ × ℂ => ContinuousLinearMap.fst ℂ ℂ ℂ)
      (strip σ×ˢP) := continuousOn_const
  have hπy : ContinuousOn (fun _ : ℂ × ℂ => ContinuousLinearMap.snd ℂ ℂ ℂ)
      (strip σ×ˢP) := continuousOn_const
  exact (hq.smul (hm'.smul hπz)).add (hm.smul (hq'.smul hπy))

theorem joint_solution_contDiffOn {a : ℤ → ℂ → ℂ} {P : Set ℂ}
    {ω r σ K D C : ℝ} (hP : IsOpen P) (hPc : IsPreconnected P)
    (hσ : σ<r) (hK : 0≤K) (hD : 0≤D) (hC : 0≤C)
    (ha : ∀ k, AnalyticOnNhd ℂ (a k) P)
    (hb : ∀ k y, y∈P → ‖a k y‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hb' : ∀ k y, y∈P → ‖deriv (a k) y‖≤D*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2) :
    ContDiffOn ℂ 1 (fun p : ℂ × ℂ => solution (fun k => a k p.2) ω p.1)
      (strip σ×ˢP) := by
  have hu := ((polynomial_exponential_integer_summable 3 (sub_pos.mpr hσ)).mul_left (K*C)).add
    ((polynomial_exponential_integer_summable 2 (sub_pos.mpr hσ)).mul_left (D*C))
  have hbound := fun k (q : ℂ × ℂ) (hq : q∈strip σ×ˢP) => jointTermDerivative_bound hK hD hC
    (fun j => hb j q.2 hq.2) (fun j => hb' j q.2 hq.2) hd hq.1.le k
  have hcont : ContinuousOn (fun p => ∑' k : ℤ, jointTermDerivative a ω k p)
      (strip σ×ˢP) := continuousOn_tsum (jointTermDerivative_continuousOn ha ω σ) hu hbound
  have hderiv : ∀ p∈strip σ×ˢP,
      HasFDerivAt (fun q : ℂ × ℂ => solution (fun k => a k q.2) ω q.1)
        (∑' k : ℤ, jointTermDerivative a ω k p) p := by
    intro p hp
    exact hasFDerivAt_tsum_of_isPreconnected hu ((strip_open σ).prod hP)
      ((strip_preconnected σ).prod hPc)
      (fun k q hq => jointTerm_hasFDerivAt (ω := ω) (p := q) ((ha k q.2 hq.2).differentiableAt))
      hbound hp (quotient_summable hK hC hσ (fun k => hb k p.2 hp.2) hd hp.1.le) hp
  exact (contDiffOn_succ_iff_hasFDerivWithinAt_of_uniqueDiffOn
    (𝕜 := ℂ) (n := 0) ((strip_open σ).prod hP).uniqueDiffOn).2
      ⟨by simp,_,contDiffOn_zero.mpr hcont,fun p hp => (hderiv p hp).hasFDerivWithinAt⟩

theorem actual_joint_solution_contDiffOn {f : (ℂ × ℂ) → ℂ}
    {r K C ω : ℝ} {P : Set ℂ} (hr : 0<r) (hP : IsOpen P)
    (hf : ContDiffOn ℂ 1 f (strip r×ˢP))
    (hp : ∀ y∈P, ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ),y)=f (z,y))
    (hb : ∀ z∈strip r, ∀ y∈P, ‖f (z,y)‖≤K) (hC : 0≤C)
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2) :
    ContDiffOn ℂ 1
      (fun p : ℂ × ℂ => solution (fourierInputCoeff (fun z => f (z,p.2))) ω p.1)
      (strip r×ˢP) := by
  intro p hpoint
  have hK : 0≤K := (norm_nonneg (f p)).trans (hb p.1 hpoint.1 p.2 hpoint.2)
  obtain ⟨σ,hzσ,hσ⟩ := exists_between (show |p.1.im|<r from hpoint.1)
  obtain ⟨ε,hε,hεP⟩ := Metric.mem_nhds_iff.mp (hP.mem_nhds hpoint.2)
  let η : ℝ := ε/3
  have hη : 0<η := by dsimp [η]; linarith
  have hbig : Metric.closedBall p.2 (2*η)⊆P :=
    (Metric.closedBall_subset_ball (by dsimp [η]; linarith : 2*η<ε)).trans hεP
  have hsmall : Metric.ball p.2 η⊆P :=
    (Metric.ball_subset_closedBall.trans (Metric.closedBall_subset_closedBall (by linarith))).trans hbig
  have hdisc (y : ℂ) (hy : y∈Metric.ball p.2 η) : Metric.closedBall y η⊆P := by
    apply Set.Subset.trans _ hbig
    apply Metric.closedBall_subset_closedBall'
    have hh : dist y p.2<η := hy
    linarith
  have hlocal := joint_solution_contDiffOn
    (a := fun k y => fourierInputCoeff (fun z => f (z,y)) k)
    Metric.isOpen_ball (convex_ball p.2 η).isPreconnected hσ hK (div_nonneg hK hη.le) hC
    (fun k => (actual_coefficient_parameter_analytic hr hP hf k).mono hsmall)
    (fun k y hy => actual_coefficient_uniform_decay hr hf hp hb k (hsmall hy))
    (fun k y hy => actual_coefficient_parameter_deriv_bound hr hη hP (hdisc y hy) hf hp hb k) hd
  have hn : strip σ×ˢMetric.ball p.2 η∈𝓝 p :=
    ((strip_open σ).prod Metric.isOpen_ball).mem_nhds ⟨hzσ,Metric.mem_ball_self hη⟩
  exact (hlocal.contDiffAt hn).contDiffWithinAt

end ABCFlow.Cohomological

