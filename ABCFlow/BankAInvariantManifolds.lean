/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankASaddleTimeMaps
import ABCFlow.AnalyticStableGraph
import ABCFlow.FlowDiscreteConvergence

/-! Actual physical analytic charts at the representative Bank A saddles.
A single constructed graph supplies the chart, tangency, decay and bounded
trajectory capture. Alpha is forward stable; beta is backward stable. -/
set_option autoImplicit false
noncomputable section
open Filter
open scoped Topology BoundedContinuousFunction
namespace ABCFlow.BankAInvariantManifolds
open BankASaddleTimeMaps

def decayRate : ℝ := (|stableMultiplier| + 1)/2

theorem decayRate_bounds : |stableMultiplier| < decayRate ∧ decayRate < 1 := by
  have h := multiplier_gaps.1
  constructor <;> dsimp [decayRate] <;> linarith

structure GraphData (alpha : Bool) where
  graph : Plane → ℝ
  analytic : AnalyticAt ℝ graph 0
  zero : graph 0 = 0
  tangent : HasFDerivAt graph (0 : Plane →L[ℝ] ℝ) 0
  radius : ℝ
  constant : ℝ
  radius_pos : 0 < radius
  constant_pos : 0 < constant
  decay : ∀ u, ‖u‖ < radius →
    (∀ n, ‖(saddleMap alpha)^[n] (u,graph u)‖ ≤ constant * decayRate^n * ‖u‖) ∧
    Tendsto (fun n => (saddleMap alpha)^[n] (u,graph u)) atTop (𝓝 0)
  capture : ∀ᶠ x in 𝓝 (0 : AnalyticStableSequences.Paths Plane ℝ),
    AnalyticStableSequences.Solves Plane ℝ (saddleMap alpha) x → x.2 0 = graph (x.1 0)

theorem graphData_nonempty (alpha : Bool) : Nonempty (GraphData alpha) := by
  obtain ⟨ψ,hψa,hψ0,hψd,_,⟨r,C,hr,hC,hdec⟩,hcap⟩ :=
    AnalyticStableGraph.exists_analytic_stable_graph Plane ℝ
      stableMultiplier unstableMultiplier multiplier_gaps.1 multiplier_gaps.2
      (saddleMap_analytic alpha 0) (saddleMap_zero alpha) (saddleMap_hasFDerivAt alpha)
      decayRate_bounds.1 decayRate_bounds.2
  exact ⟨⟨ψ,hψa,hψ0,hψd,r,C,hr,hC,hdec,hcap⟩⟩

def data (alpha : Bool) : GraphData alpha := Classical.choice (graphData_nonempty alpha)

def physical (alpha : Bool) (z : Plane × ℝ) : Space := equilibrium alpha + basis alpha z
def chart (alpha : Bool) (u : Plane) : Space := physical alpha (u,(data alpha).graph u)

def planeInclusion (alpha : Bool) : Plane →L[ℝ] Space :=
  (basis alpha).toContinuousLinearMap.comp
    ((ContinuousLinearMap.id ℝ Plane).prod (0 : Plane →L[ℝ] ℝ))

@[simp] theorem physical_zero (alpha : Bool) : physical alpha 0 = equilibrium alpha := by
  simp only [physical,map_zero,add_zero]

theorem physical_continuous (alpha : Bool) : Continuous (physical alpha) :=
  continuous_const.add (basis alpha).continuous

theorem physical_saddleMap (alpha : Bool) (z : Plane × ℝ) :
    physical alpha (saddleMap alpha z) = coverFlow (time alpha) (physical alpha z) := by
  unfold physical saddleMap
  rw [ContinuousLinearEquiv.apply_symm_apply]
  abel

theorem physical_iterates (alpha : Bool) (z : Plane × ℝ) (n : ℕ) :
    physical alpha ((saddleMap alpha)^[n] z) =
      (coverFlow (time alpha))^[n] (physical alpha z) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [Function.iterate_succ_apply',physical_saddleMap,ih,Function.iterate_succ_apply']

theorem flow_iterates (t : ℝ) (x : Space) (n : ℕ) :
    (coverFlow t)^[n] x = coverFlow ((n : ℝ)*t) x := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Function.iterate_succ_apply',ih,← coverFlow.map_add]
      congr 1
      push_cast
      ring

theorem chart_analytic (alpha : Bool) : AnalyticAt ℝ (chart alpha) 0 := by
  exact analyticAt_const.add (((basis alpha).toContinuousLinearMap.analyticAt _).comp
    (analyticAt_id.prod (data alpha).analytic))

theorem chart_zero (alpha : Bool) : chart alpha 0 = equilibrium alpha := by
  change physical alpha (0,(data alpha).graph 0) = equilibrium alpha
  rw [(data alpha).zero]
  exact physical_zero alpha

theorem chart_derivative (alpha : Bool) : HasFDerivAt (chart alpha) (planeInclusion alpha) 0 := by
  have h := ((basis alpha).toContinuousLinearMap.hasFDerivAt.comp (0 : Plane)
    ((hasFDerivAt_id (0 : Plane)).prodMk (data alpha).tangent)).const_add (equilibrium alpha)
  exact h

theorem chart_injective (alpha : Bool) : Function.Injective (chart alpha) := by
  intro u v h
  have hp : (u,(data alpha).graph u) = (v,(data alpha).graph v) := by
    apply (basis alpha).injective
    exact add_left_cancel h
  exact congrArg Prod.fst hp

theorem planeInclusion_injective (alpha : Bool) : Function.Injective (planeInclusion alpha) := by
  intro u v h
  have hp : (u,(0 : ℝ)) = (v,(0 : ℝ)) := (basis alpha).injective h
  exact congrArg Prod.fst hp

def normal (alpha : Bool) : Space := if alpha then BankA.alphaNormal else BankA.betaNormal

theorem planeInclusion_range (alpha : Bool) :
    LinearMap.range (planeInclusion alpha).toLinearMap = BankA.normalPlane (normal alpha) := by
  ext v
  constructor
  · rintro ⟨u,rfl⟩
    change BankA.normalPair (normal alpha) (basis alpha (u,0)) = 0
    cases alpha <;> simp [normal,BankA.normalPair,BankA.alphaNormal,BankA.betaNormal,
      basis_apply,sign,Fin.sum_univ_succ] <;> ring
  · intro hv
    refine ⟨![v 0,v 2],?_⟩
    change basis alpha (![v 0,v 2],0) = v
    change BankA.normalPair (normal alpha) v = 0 at hv
    cases alpha <;>
      simp [normal,BankA.normalPair,BankA.alphaNormal,BankA.betaNormal,
        Fin.sum_univ_succ] at hv <;>
      ext i <;> fin_cases i <;> simp [basis_apply,sign] <;> linarith

def physicalConstant (alpha : Bool) : ℝ :=
  (‖(basis alpha).toContinuousLinearMap‖ + 1) * (data alpha).constant

theorem physicalConstant_pos (alpha : Bool) : 0 < physicalConstant alpha :=
  mul_pos (by positivity) (data alpha).constant_pos

theorem chart_integer_decay (alpha : Bool) {u : Plane} (hu : ‖u‖ < (data alpha).radius)
    (n : ℕ) :
    ‖coverFlow ((n : ℝ)*time alpha) (chart alpha u) - equilibrium alpha‖ ≤
      physicalConstant alpha * decayRate^n * ‖u‖ := by
  have he : coverFlow ((n : ℝ)*time alpha) (chart alpha u) =
      physical alpha ((saddleMap alpha)^[n] (u,(data alpha).graph u)) := by
    rw [← flow_iterates]
    exact (physical_iterates alpha (u,(data alpha).graph u) n).symm
  rw [he]
  simp only [physical,add_sub_cancel_left]
  have hb := ((data alpha).decay u hu).1 n
  calc
    ‖basis alpha ((saddleMap alpha)^[n] (u,(data alpha).graph u))‖ ≤
        ‖(basis alpha).toContinuousLinearMap‖ *
          ‖(saddleMap alpha)^[n] (u,(data alpha).graph u)‖ :=
      (basis alpha).toContinuousLinearMap.le_opNorm _
    _ ≤ (‖(basis alpha).toContinuousLinearMap‖ + 1) *
          ((data alpha).constant * decayRate^n * ‖u‖) :=
      mul_le_mul (by linarith) hb (norm_nonneg _) (by positivity)
    _ = physicalConstant alpha * decayRate^n * ‖u‖ := by unfold physicalConstant; ring

def basinFilter (alpha : Bool) : Filter ℝ := if alpha then atTop else atBot

theorem chart_flow_converges (alpha : Bool) {u : Plane} (hu : ‖u‖ < (data alpha).radius) :
    Tendsto (fun t => coverFlow t (chart alpha u)) (basinFilter alpha) (𝓝 (equilibrium alpha)) := by
  have hn : Tendsto (fun n : ℕ => (coverFlow (time alpha))^[n] (chart alpha u))
      atTop (𝓝 (equilibrium alpha)) := by
    have h := (physical_continuous alpha).continuousAt.tendsto.comp (((data alpha).decay u hu).2)
    simpa only [physical_zero,Function.comp_def,physical_iterates,chart] using h
  have hfix := flow_fixed (equilibrium_field alpha)
  cases alpha
  · exact (FlowDiscreteConvergence.tendsto_backward_iff_iterate coverFlow hfix).mpr hn
  · exact (FlowDiscreteConvergence.tendsto_flow_iff_iterate coverFlow hfix).mpr hn

end ABCFlow.BankAInvariantManifolds
