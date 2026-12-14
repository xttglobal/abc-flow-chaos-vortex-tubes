/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongCertifiedTransversality
import ABCFlow.BankABasinSaturation

/-! Literal manifold packaging for every long connection and every integer
deck translate: actual basins, locally embedded analytic rank-two charts, and
the already certified sum of their actual tangent ranges. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankALongManifoldPackaging
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAFlowInvariance
open BankALongGeometry BankASymmetryTransfer BankALongCertifiedTransversality

def deckChart (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (u : Plane) : Space :=
  symmetryChart j alpha t u + deck k

def endpoint (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) : Space :=
  lift j (equilibrium alpha + deck (deckIndex alpha)) + deck k

theorem endpoint_eq (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) :
    endpoint j k alpha =
      line j (if alpha then Real.pi/2 else 2*Real.pi) + deck k := by
  cases alpha
  · change lift j (arc 0+deck ![1,0,-1])+deck k = _
    rw [← long_start_deck,lift_arc]
    rfl
  · have hz : deck (0 : Fin 3 → ℤ) = 0 := by ext i; simp [deck]
    change lift j (arc (Real.pi/2)+deck 0)+deck k = _
    rw [hz,add_zero,lift_arc]
    rfl

theorem deckChart_basin (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ)
    {u : Plane} (hu : ‖u‖ < (data alpha).radius) :
    Tendsto (fun s => coverFlow s (deckChart j k alpha t u)) (basinFilter alpha)
      (𝓝 (endpoint j k alpha)) := by
  have h := BankABasinSaturation.basin_flow_invariant alpha (chart_flow_converges alpha hu) t
  have h' := ((lift j).continuous.continuousAt.tendsto.comp
    (h.add_const (deck (deckIndex alpha)))).add_const (deck k)
  simpa only [Function.comp_def,deckChart,symmetryChart,translatedFlowedChart,
    translatedChart,coverFlow_deck,← lift_flow,endpoint] using h'

def recover (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (x : Space) : Plane :=
  (coordinates alpha
    (coverFlow (-t) ((lift j).symm (x-deck k))-deck (deckIndex alpha))).1

theorem recover_chart (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (u : Plane) :
    recover j k alpha t (deckChart j k alpha t u) = u := by
  unfold recover deckChart symmetryChart translatedFlowedChart translatedChart
  rw [add_sub_cancel_right,Homeomorph.symm_apply_apply,← coverFlow.map_add,
    neg_add_cancel,coverFlow.map_zero,id_eq,add_sub_cancel_right]
  simp only [chart,coordinates_physical]

theorem recover_continuous (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) :
    Continuous (recover j k alpha t) :=
  ((coordinates_continuous alpha).comp
    (((coverFlow.continuous_toFun (-t)).comp
      ((lift j).symm.continuous.comp (continuous_id.sub continuous_const))).sub continuous_const)).fst

theorem lift_symm_differentiable (j : Fin 12) (x : Space) :
    DifferentiableAt ℝ (lift j).symm x := by
  change DifferentiableAt ℝ (fun y => (linearEquiv (words j)).symm
    (y + -(word (words j) 0-deck (translations j)))) x
  exact (linearEquiv (words j)).symm.differentiableAt.comp x
    (differentiableAt_id.add_const _)

theorem recover_differentiable (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ)
    (x : Space) : DifferentiableAt ℝ (recover j k alpha t) x := by
  have hi := (lift_symm_differentiable j (x-deck k)).comp x
    (differentiableAt_id.sub_const (deck k))
  have hf := (coverFlow_differentiable (-t) ((lift j).symm (x-deck k))).comp x hi
  have hc := (basis alpha).symm.differentiableAt.comp x
    ((hf.sub_const (deck (deckIndex alpha))).sub_const (equilibrium alpha))
  exact hc.fst

theorem deckChart_injective (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) :
    Function.Injective (deckChart j k alpha t) :=
  Function.LeftInverse.injective (recover_chart j k alpha t)

theorem deckChart_derivative_injective (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ)
    {u : Plane} (hu : DifferentiableAt ℝ (deckChart j k alpha t) u) :
    Function.Injective (fderiv ℝ (deckChart j k alpha t) u) := by
  have hd := (recover_differentiable j k alpha t (deckChart j k alpha t u)).hasFDerivAt.comp u
    hu.hasFDerivAt
  have he : recover j k alpha t ∘ deckChart j k alpha t = id := by
    funext v
    exact recover_chart j k alpha t v
  rw [he] at hd
  have hh := hd.unique (hasFDerivAt_id u)
  intro v w hvw
  have hv := congrArg (fderiv ℝ (recover j k alpha t) (deckChart j k alpha t u)) hvw
  change ((fderiv ℝ (recover j k alpha t) (deckChart j k alpha t u)).comp
    (fderiv ℝ (deckChart j k alpha t) u)) v =
      ((fderiv ℝ (recover j k alpha t) (deckChart j k alpha t u)).comp
    (fderiv ℝ (deckChart j k alpha t) u)) w at hv
  simpa only [hh,ContinuousLinearMap.id_apply] using hv

def ManifoldPatch (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (u : Plane) : Prop :=
  Function.Injective (deckChart j k alpha t) ∧
    ∃ V : Set Plane, IsOpen V ∧ u ∈ V ∧
      Topology.IsEmbedding (fun w : V => deckChart j k alpha t w) ∧
      ∀ w ∈ V, AnalyticAt ℝ (deckChart j k alpha t) w ∧
        Function.Injective (fderiv ℝ (deckChart j k alpha t) w) ∧
        Module.finrank ℝ (LinearMap.range (fderiv ℝ (deckChart j k alpha t) w).toLinearMap) = 2 ∧
        Tendsto (fun s => coverFlow s (deckChart j k alpha t w)) (basinFilter alpha)
          (𝓝 (endpoint j k alpha))

theorem manifoldPatch (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : ‖u‖ < (data alpha).radius) (ha : AnalyticAt ℝ (deckChart j k alpha t) u) :
    ManifoldPatch j k alpha t u := by
  have hr : {w : Plane | ‖w‖ < (data alpha).radius} ∈ 𝓝 u :=
    (isOpen_lt continuous_norm continuous_const).mem_nhds hu
  obtain ⟨V,hV,hVo,huV⟩ := mem_nhds_iff.mp (ha.eventually_analyticAt.and hr)
  have hc : ContinuousOn (deckChart j k alpha t) V := by
    intro w hw
    exact (hV hw).1.continuousAt.continuousWithinAt
  refine ⟨deckChart_injective j k alpha t,V,hVo,huV,?_,?_⟩
  · apply Topology.IsEmbedding.of_comp (continuousOn_iff_continuous_restrict.mp hc)
      (recover_continuous j k alpha t)
    have he : recover j k alpha t ∘ (fun w : V => deckChart j k alpha t w) =
        (Subtype.val : V → Plane) := by
      funext w
      exact recover_chart j k alpha t w
    change Topology.IsEmbedding (recover j k alpha t ∘ (fun w : V => deckChart j k alpha t w))
    rw [he]
    exact Topology.IsEmbedding.subtypeVal
  · intro w hw
    have hinj := deckChart_derivative_injective j k alpha t (hV hw).1.differentiableAt
    refine ⟨(hV hw).1,hinj,?_,deckChart_basin j k alpha t (hV hw).2⟩
    rw [LinearMap.finrank_range_of_inj hinj]
    simp [Plane]

theorem all_long_manifold_transversality (j : Fin 12) (k : Fin 3 → ℤ) (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane,
      ManifoldPatch j k false (b-a) u ∧ ManifoldPatch j k true (b-c) v ∧
      deckChart j k false (b-a) u = line j (parameter 1 b)+deck k ∧
      deckChart j k true (b-c) v = line j (parameter 1 b)+deck k ∧
      LinearMap.range (fderiv ℝ (deckChart j k false (b-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (deckChart j k true (b-c)) v).toLinearMap = ⊤ := by
  obtain ⟨a,c,u,v,hu,hv,hua,hva,hup,hvp,hs⟩ := all_long_actual_transverse_charts j b
  have hau : AnalyticAt ℝ (deckChart j k false (b-a)) u := hua.add analyticAt_const
  have hav : AnalyticAt ℝ (deckChart j k true (b-c)) v := hva.add analyticAt_const
  refine ⟨a,c,u,v,manifoldPatch j k false (b-a) hu hau,
    manifoldPatch j k true (b-c) hv hav,?_,?_,?_⟩
  · exact congrArg (fun x => x+deck k) hup
  · exact congrArg (fun x => x+deck k) hvp
  · have hdu := hua.differentiableAt.hasFDerivAt.add_const (deck k)
    have hdv := hva.differentiableAt.hasFDerivAt.add_const (deck k)
    rw [show fderiv ℝ (deckChart j k false (b-a)) u = _ from hdu.fderiv,
      show fderiv ℝ (deckChart j k true (b-c)) v = _ from hdv.fderiv]
    exact hs

end ABCFlow.BankALongManifoldPackaging
