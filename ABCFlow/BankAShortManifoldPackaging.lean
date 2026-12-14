/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongManifoldPackaging
import ABCFlow.BankAAllShortTransversality

/-! Actual locally embedded rank-two stable/unstable manifold patches for
every short trajectory and every integer deck translate. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankAShortManifoldPackaging
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAChartNormals
open BankALongGeometry BankASymmetryTransfer BankALongCertifiedTransversality
open BankAAllShortTransversality

def deckChart (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (u : Plane) : Space :=
  transportedChart j alpha t u + deck k

def endpoint (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) : Space :=
  lift j (equilibrium alpha)+deck k

theorem endpoint_eq (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) :
    endpoint j k alpha = line j (if alpha then Real.pi/2 else 0)+deck k := by
  cases alpha
  · change lift j (arc 0)+deck k = _
    rw [lift_arc]
    rfl
  · change lift j (arc (Real.pi/2))+deck k = _
    rw [lift_arc]
    rfl

theorem deckChart_basin (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ)
    {u : Plane} (hu : ‖u‖ < (data alpha).radius) :
    Tendsto (fun s => coverFlow s (deckChart j k alpha t u)) (basinFilter alpha)
      (𝓝 (endpoint j k alpha)) := by
  simpa only [deckChart,coverFlow_deck,endpoint] using
    (transportedChart_basin j alpha t hu).add_const (deck k)

def displacement (j : Fin 12) (alpha : Bool) : Space :=
  linearWord (words j) (deck (deckIndex alpha))

theorem lift_add (j : Fin 12) (x y : Space) :
    lift j (x+y) = lift j x+linearWord (words j) y := by
  rw [lift_eq,lift_eq,word_affine (words j) (x+y),word_affine (words j) x,map_add]
  abel

theorem long_chart_eq (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (u : Plane) :
    BankALongManifoldPackaging.deckChart j k alpha t u =
      deckChart j k alpha t u+displacement j alpha := by
  unfold BankALongManifoldPackaging.deckChart symmetryChart translatedFlowedChart translatedChart
  rw [coverFlow_deck,lift_add]
  unfold deckChart transportedChart flowedChart displacement
  abel

def recover (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (x : Space) : Plane :=
  BankALongManifoldPackaging.recover j k alpha t (x+displacement j alpha)

theorem recover_chart (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) (u : Plane) :
    recover j k alpha t (deckChart j k alpha t u) = u := by
  unfold recover
  rw [← long_chart_eq]
  exact BankALongManifoldPackaging.recover_chart j k alpha t u

theorem recover_continuous (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ) :
    Continuous (recover j k alpha t) :=
  (BankALongManifoldPackaging.recover_continuous j k alpha t).comp
    (continuous_id.add continuous_const)

theorem recover_differentiable (j : Fin 12) (k : Fin 3 → ℤ) (alpha : Bool) (t : ℝ)
    (x : Space) : DifferentiableAt ℝ (recover j k alpha t) x :=
  (BankALongManifoldPackaging.recover_differentiable j k alpha t _).comp x
    (differentiableAt_id.add_const _)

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
  refine ⟨Function.LeftInverse.injective (recover_chart j k alpha t),V,hVo,huV,?_,?_⟩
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

theorem all_short_manifold_transversality (j : Fin 12) (k : Fin 3 → ℤ) (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane,
      a ≤ b ∧ b ≤ c ∧
      ManifoldPatch j k false (b-a) u ∧ ManifoldPatch j k true (b-c) v ∧
      deckChart j k false (b-a) u = line j (parameter (-1) b)+deck k ∧
      deckChart j k true (b-c) v = line j (parameter (-1) b)+deck k ∧
      LinearMap.range (fderiv ℝ (deckChart j k false (b-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (deckChart j k true (b-c)) v).toLinearMap = ⊤ := by
  obtain ⟨a,c,u,v,hab,hbc,hu,hv,hua,hva,hup,hvp,hs⟩ := all_short_actual_transverse_charts j b
  have hau : AnalyticAt ℝ (deckChart j k false (b-a)) u := hua.add analyticAt_const
  have hav : AnalyticAt ℝ (deckChart j k true (b-c)) v := hva.add analyticAt_const
  refine ⟨a,c,u,v,hab,hbc,manifoldPatch j k false (b-a) hu hau,
    manifoldPatch j k true (b-c) hv hav,?_,?_,?_⟩
  · exact congrArg (fun x => x+deck k) hup
  · exact congrArg (fun x => x+deck k) hvp
  · have hdu := hua.differentiableAt.hasFDerivAt.add_const (deck k)
    have hdv := hva.differentiableAt.hasFDerivAt.add_const (deck k)
    rw [show fderiv ℝ (deckChart j k false (b-a)) u = _ from hdu.fderiv,
      show fderiv ℝ (deckChart j k true (b-c)) v = _ from hdv.fderiv]
    exact hs

end ABCFlow.BankAShortManifoldPackaging
