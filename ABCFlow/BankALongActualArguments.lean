/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongCoordinates

/-! Unconditional actual manifold arguments in the rational long-arc
coordinate used by the finite polynomial certificate. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.BankALongActualArguments
open BankA BankALongGeometry BankALongCoordinates BankARationalProjective
open BankASaddleTimeMaps BankAInvariantManifolds BankATransportedCones

def seed : ℝ := 1/1000000
def center : ℝ := 1+Real.sqrt 2

theorem exists_beta :
    ∃ a : ℝ, ∃ u : Plane, ∃ χ : ℝ → ℝ,
      ‖u‖ < (data false).radius ∧ AnalyticAt ℝ (data false).graph u ∧
      (∀ t, translatedFlowedChart false (t-a) u = trajectory 1 t) ∧
      (∀ x : ℝ, 0 < x →
        LinearMap.range (fderiv ℝ (translatedFlowedChart false (clock x-a)) u).toLinearMap =
          normalPlane (polarNormal (χ x))) ∧
      (∀ x : ℝ, 0 < x → HasDerivAt χ
        (projectiveField (spatial x) (χ x)/(rate*x*(1+x))) x) ∧
      Real.arctan (1/4 : ℝ) ≤ χ seed ∧ χ seed ≤ Real.arctan 4 := by
  obtain ⟨a,u,ψ,_,hu,ha,hpoint,hplane,hd,hcone⟩ :=
    exists_beta_argument (clock seed) beta_seed_tail
  refine ⟨a,u,fun x => ψ (clock x),hu,ha,hpoint,?_,?_,?_⟩
  · intro x _
    exact hplane (clock x)
  · intro x hx
    exact argument_in_x hd hx
  · exact betaCone_rational hcone

theorem exists_alpha_reflected :
    ∃ c : ℝ, ∃ v : Plane, ∃ χ : ℝ → ℝ,
      ‖v‖ < (data true).radius ∧ AnalyticAt ℝ (data true).graph v ∧
      (∀ t, translatedFlowedChart true (t-c) v = trajectory 1 t) ∧
      (∀ x : ℝ, 0 < x →
        LinearMap.range
          (fderiv ℝ (translatedFlowedChart true (reflectionTime-clock x-c)) v).toLinearMap =
          normalPlane (polarNormal (-χ x))) ∧
      (∀ x : ℝ, 0 < x → HasDerivAt χ
        (projectiveField (spatial x) (χ x)/(rate*x*(1+x))) x) ∧
      Real.arctan (1/4 : ℝ) ≤ χ seed ∧ χ seed ≤ Real.arctan 4 := by
  obtain ⟨c,v,ψ,_,hv,ha,hpoint,hplane,hd,hcone⟩ :=
    exists_alpha_argument (reflectionTime-clock seed) alpha_seed_tail
  refine ⟨c,v,fun x => -ψ (reflectionTime-clock x),hv,ha,hpoint,?_,?_,?_⟩
  · intro x _
    simpa only [neg_neg] using hplane (reflectionTime-clock x)
  · intro x hx
    exact reflected_argument_in_x hd hx
  · exact betaCone_rational (alphaCone_neg hcone)

theorem center_mem : center ∈ Icc (241421356237/100000000000 : ℝ)
    (241421356238/100000000000 : ℝ) := by
  have hs := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have hn := Real.sqrt_nonneg (2 : ℝ)
  unfold center
  constructor <;> nlinarith

/-- Any proved finite certificate with a positive finite terminal slope
interval closes actual transversality at the exact middle physical point.
The certificate is an explicit proof input here; the manifold and argument
construction are unconditional. -/
theorem midpoint_transverse_of_certificate (L U : ℝ) (hL : 0 < L)
    (certificate : ∀ χ : ℝ → ℝ,
      (∀ x : ℝ, 0 < x → HasDerivAt χ
        (projectiveField (spatial x) (χ x)/(rate*x*(1+x))) x) →
      Real.arctan (1/4 : ℝ) ≤ χ seed → χ seed ≤ Real.arctan 4 →
      χ center ∈ Icc (Real.arctan L) (Real.arctan U)) :
    ∃ a c : ℝ, ∃ u v : Plane,
      ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (translatedFlowedChart false (clock center-a)) u ∧
      AnalyticAt ℝ (translatedFlowedChart true (clock center-c)) v ∧
      translatedFlowedChart false (clock center-a) u = arc (5*Real.pi/4) ∧
      translatedFlowedChart true (clock center-c) v = arc (5*Real.pi/4) ∧
      LinearMap.range (fderiv ℝ (translatedFlowedChart false (clock center-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (translatedFlowedChart true (clock center-c)) v).toLinearMap = ⊤ := by
  obtain ⟨a,u,p,hu,hua,hup,hut,hpd,hp0,hp1⟩ := exists_beta
  obtain ⟨c,v,q,hv,hva,hvp,hvt,hqd,hq0,hq1⟩ := exists_alpha_reflected
  have hp := certificate p hpd hp0 hp1
  have hq := certificate q hqd hq0 hq1
  have hc : 0 < center := by unfold center; positivity
  have ht : trajectory 1 (clock center) = arc (5*Real.pi/4) := by
    change arc (parameter 1 (clock (1+Real.sqrt 2))) = _
    rw [midpoint_parameter]
  refine ⟨a,c,u,v,hu,hv,translatedFlowedChart_analyticAt false _ hua,
    translatedFlowedChart_analyticAt true _ hva,(hup _).trans ht,(hvp _).trans ht,?_⟩
  have hvt' := hvt center hc
  have hcfix : reflectionTime-clock center = clock center := midpoint_clock_fixed
  rw [hcfix] at hvt'
  rw [hut center hc,hvt']
  apply reduced_normalPlanes_sup
  have hpos : 0 < p center+q center := by
    have hl := Real.arctan_pos.mpr hL
    linarith [hp.1,hq.1]
  have hpi : p center+q center < Real.pi := by
    have hu' := Real.arctan_lt_pi_div_two U
    linarith [hp.2,hq.2]
  have hs := Real.sin_pos_of_pos_of_lt_pi hpos hpi
  simp only [Real.sin_neg,Real.cos_neg]
  rw [show Real.cos (p center)* -Real.sin (q center)-Real.sin (p center)*Real.cos (q center) =
    -Real.sin (p center+q center) by rw [Real.sin_add]; ring]
  exact neg_ne_zero.mpr hs.ne'

theorem actual_flow_preserves_transversality {f g : Plane → Space} {u v : Plane} {x : Space}
    (hf : AnalyticAt ℝ f u) (hg : AnalyticAt ℝ g v) (hfu : f u = x) (hgv : g v = x)
    (hs : LinearMap.range (fderiv ℝ f u).toLinearMap ⊔
      LinearMap.range (fderiv ℝ g v).toLinearMap = ⊤) (t : ℝ) :
    LinearMap.range (fderiv ℝ (coverFlow t ∘ f) u).toLinearMap ⊔
      LinearMap.range (fderiv ℝ (coverFlow t ∘ g) v).toLinearMap = ⊤ := by
  have hdf := (coverFlow_differentiable t (f u)).hasFDerivAt.comp u hf.differentiableAt.hasFDerivAt
  have hdg := (coverFlow_differentiable t (g v)).hasFDerivAt.comp v hg.differentiableAt.hasFDerivAt
  rw [hdf.fderiv,hdg.fderiv,hfu,hgv]
  change LinearMap.range ((flowDerivative t x).toLinearMap.comp (fderiv ℝ f u).toLinearMap) ⊔
    LinearMap.range ((flowDerivative t x).toLinearMap.comp (fderiv ℝ g v).toLinearMap) = ⊤
  rw [LinearMap.range_comp,LinearMap.range_comp,← Submodule.map_sup,hs,Submodule.map_top]
  apply LinearMap.range_eq_top.mpr
  intro w
  refine ⟨AdjointFlowNormals.backwardDerivative t x w,?_⟩
  exact congrArg (fun D : Space →L[ℝ] Space => D w) (AdjointFlowNormals.forward_backward t x)

theorem all_time_transverse_of_certificate (L U : ℝ) (hL : 0 < L)
    (certificate : ∀ χ : ℝ → ℝ,
      (∀ x : ℝ, 0 < x → HasDerivAt χ
        (projectiveField (spatial x) (χ x)/(rate*x*(1+x))) x) →
      Real.arctan (1/4 : ℝ) ≤ χ seed → χ seed ≤ Real.arctan 4 →
      χ center ∈ Icc (Real.arctan L) (Real.arctan U)) (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane,
      ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (translatedFlowedChart false (b-a)) u ∧
      AnalyticAt ℝ (translatedFlowedChart true (b-c)) v ∧
      translatedFlowedChart false (b-a) u = trajectory 1 b ∧
      translatedFlowedChart true (b-c) v = trajectory 1 b ∧
      LinearMap.range (fderiv ℝ (translatedFlowedChart false (b-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (translatedFlowedChart true (b-c)) v).toLinearMap = ⊤ := by
  obtain ⟨a,c,u,v,hu,hv,hua,hva,hup,hvp,hs⟩ :=
    midpoint_transverse_of_certificate L U hL certificate
  have he (alpha : Bool) (a : ℝ) :
      coverFlow (b-clock center) ∘ translatedFlowedChart alpha (clock center-a) =
        translatedFlowedChart alpha (b-a) := by
    funext w
    simp only [Function.comp_def,translatedFlowedChart,← Flow.map_add]
    congr 1
    ring
  have ht : trajectory 1 (clock center) = arc (5*Real.pi/4) := by
    change arc (parameter 1 (clock (1+Real.sqrt 2))) = _
    rw [midpoint_parameter]
  have hpoint : coverFlow (b-clock center) (arc (5*Real.pi/4)) = trajectory 1 b := by
    rw [← ht]
    exact BankATransportedArgument.flow_shift 1 (clock center) b
  have hfa : AnalyticAt ℝ
      (coverFlow (b-clock center) ∘ translatedFlowedChart false (clock center-a)) u :=
    (coverFlow_analyticAt_spatial (b-clock center) _).comp hua
  have hga : AnalyticAt ℝ
      (coverFlow (b-clock center) ∘ translatedFlowedChart true (clock center-c)) v :=
    (coverFlow_analyticAt_spatial (b-clock center) _).comp hva
  have hsup := actual_flow_preserves_transversality hua hva hup hvp hs (b-clock center)
  rw [he,he] at hsup
  refine ⟨a,c,u,v,hu,hv,?_,?_,?_,?_,hsup⟩
  · simpa only [he] using hfa
  · simpa only [he] using hga
  · rw [← he false a]
    exact (congrArg (coverFlow (b-clock center)) hup).trans hpoint
  · rw [← he true c]
    exact (congrArg (coverFlow (b-clock center)) hvp).trans hpoint

end ABCFlow.BankALongActualArguments
