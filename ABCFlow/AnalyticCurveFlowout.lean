/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointAnalyticFlow
import ABCFlow.JointFlow

/-! Literal analytic curve flow-outs and rank two from section transversality. -/
set_option autoImplicit false
noncomputable section
open Filter
open scoped Topology
namespace ABCFlow

def curveFlowout (j : ℝ → Space) (p : ℝ × ℝ) : Space := coverFlow p.1 (j p.2)

def transverseColumns (w v : Space) : (ℝ × ℝ) →L[ℝ] Space :=
  (ContinuousLinearMap.toSpanSingleton ℝ w).coprod (ContinuousLinearMap.toSpanSingleton ℝ v)

theorem transverseColumns_injective (ℓ : Space →L[ℝ] ℝ) (w v : Space)
    (hv : v ≠ 0) (hℓv : ℓ v=0) (hw : ℓ w ≠ 0) :
    Function.Injective (transverseColumns w v) := by
  intro p q he
  change p.1 • w+p.2 • v=q.1 • w+q.2 • v at he
  have hn := congrArg ℓ he
  simp only [map_add,map_smul,hℓv,smul_eq_mul,mul_zero,add_zero] at hn
  have hfirst : p.1=q.1 := mul_right_cancel₀ hw hn
  rw [hfirst] at he
  have hsecond : p.2=q.2 := (smul_left_injective ℝ hv) (add_left_cancel he)
  exact Prod.ext hfirst hsecond

theorem curve_normal_tangent (j : ℝ → Space) (ℓ : Space →L[ℝ] ℝ)
    (u : ℝ) (v : Space) (hj : HasDerivAt j v u)
    (hlevel : ∀ᶠ s in 𝓝 u, ℓ (j s)=ℓ (j u)) : ℓ v=0 := by
  have hn := ℓ.hasFDerivAt.comp_hasDerivAt u hj
  have hc : HasDerivAt (fun s => ℓ (j s)) 0 u :=
    (hasDerivAt_const u (ℓ (j u))).congr_of_eventuallyEq hlevel
  exact hn.unique hc

theorem curveFlowout_analyticAt (j : ℝ → Space) (t u : ℝ) (hj : AnalyticAt ℝ j u) :
    AnalyticAt ℝ (curveFlowout j) (t,u) := by
  have hg : AnalyticAt ℝ (fun p : ℝ × ℝ => (p.1,j p.2)) (t,u) :=
    analyticAt_fst.prod (hj.comp analyticAt_snd)
  exact (coverFlow_analyticAt_joint t (j u)).comp_of_eq hg rfl

theorem shiftedCurveFlowout_hasFDerivAt (j : ℝ → Space) (t u : ℝ) (v : Space)
    (hj : HasDerivAt j v u) :
    HasFDerivAt (fun p : ℝ × ℝ => coverFlow (p.1-t) (j p.2))
      (transverseColumns (field (j u)) v) (t,u) := by
  have hg := (hasFDerivAt_fst (𝕜 := ℝ) (p := (t,u))).sub_const t
  have hg' := hg.prodMk (hj.hasFDerivAt.comp (t,u) hasFDerivAt_snd)
  have hf := (coverFlow_hasStrictFDerivAt_joint (t-t,j u)).hasFDerivAt.comp (t,u) hg'
  have hJ : transverseColumns (field (j u)) v =
      ((ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow (t-t) (j u)))).coprod
        (fderiv ℝ (coverFlow (t-t)) (j u))).comp
      ((ContinuousLinearMap.fst ℝ ℝ ℝ).prod
        ((ContinuousLinearMap.toSpanSingleton ℝ v).comp (ContinuousLinearMap.snd ℝ ℝ ℝ))) := by
    apply ContinuousLinearMap.ext
    intro p
    simp [transverseColumns,Flow.map_zero,ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.coprod_apply,ContinuousLinearMap.prod_apply,
      ContinuousLinearMap.toSpanSingleton_apply]
  rw [hJ]
  exact hf

theorem curveFlowout_fderiv_injective (j : ℝ → Space) (ℓ : Space →L[ℝ] ℝ)
    (t u : ℝ) (v : Space) (hj : HasDerivAt j v u) (hv : v ≠ 0)
    (hℓv : ℓ v=0) (htrans : ℓ (field (j u)) ≠ 0) :
    Function.Injective (fderiv ℝ (curveFlowout j) (t,u)) := by
  have hg : DifferentiableAt ℝ (fun p : ℝ × ℝ => (p.1,j p.2)) (t,u) :=
    differentiableAt_fst.prodMk (hj.differentiableAt.comp (t,u) differentiableAt_snd)
  have ho : DifferentiableAt ℝ (fun q : ℝ × Space => coverFlow q.1 q.2) (t,j u) :=
    (coverFlow_hasStrictFDerivAt_joint (t,j u)).differentiableAt
  have hΦ : DifferentiableAt ℝ (curveFlowout j) (t,u) := by
    exact ho.comp (t,u) hg
  have hi := (coverFlow_differentiable (-t) (curveFlowout j (t,u))).hasFDerivAt.comp
    (t,u) hΦ.hasFDerivAt
  have hid : (fun p : ℝ × ℝ => coverFlow (-t) (curveFlowout j p))=
      (fun p : ℝ × ℝ => coverFlow (p.1-t) (j p.2)) := by
    funext p
    simp only [curveFlowout,← Flow.map_add,sub_eq_add_neg,add_comm]
  change HasFDerivAt (fun p : ℝ × ℝ => coverFlow (-t) (curveFlowout j p)) _ (t,u) at hi
  rw [hid] at hi
  have he := hi.unique (shiftedCurveFlowout_hasFDerivAt j t u v hj)
  intro p q hpq
  apply transverseColumns_injective ℓ (field (j u)) v hv hℓv htrans
  rw [← he]
  exact congrArg (fderiv ℝ (coverFlow (-t)) (curveFlowout j (t,u))) hpq

end ABCFlow

