/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticCurveFlowout
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-! Local analytic surface patches obtained by inverting a linear projection.
No claim is made about other branches of a global immersed image. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow

theorem surface_derivative_leftInverse (D : (ℝ × ℝ) →L[ℝ] Space)
    (hinj : Function.Injective D) :
    ∃ P : Space →L[ℝ] (ℝ × ℝ), P.comp D=ContinuousLinearMap.id ℝ (ℝ × ℝ) := by
  obtain ⟨P,hP⟩ := D.toLinearMap.exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr hinj)
  refine ⟨LinearMap.toContinuousLinearMap P,?_⟩
  apply ContinuousLinearMap.ext
  intro v
  exact congrArg (fun f : (ℝ × ℝ) →ₗ[ℝ] (ℝ × ℝ) => f v) hP

theorem analytic_surface_inverse_germ (F : (ℝ × ℝ) → Space) (a : ℝ × ℝ)
    (hF : AnalyticAt ℝ F a) (hinj : Function.Injective (fderiv ℝ F a)) :
    ∃ P : Space →L[ℝ] (ℝ × ℝ),
    ∃ e : OpenPartialHomeomorph (ℝ × ℝ) (ℝ × ℝ),
      P.comp (fderiv ℝ F a)=ContinuousLinearMap.id ℝ (ℝ × ℝ) ∧
      (∀ x, e x=P (F x)) ∧ a ∈ e.source ∧
      AnalyticAt ℝ (fun z => e.symm (P z)) (F a) ∧
      ∀ x ∈ e.source, e.symm (P (F x))=x := by
  obtain ⟨P,hP⟩ := surface_derivative_leftInverse (fderiv ℝ F a) hinj
  let G : (ℝ × ℝ) → (ℝ × ℝ) := fun x => P (F x)
  have hG : AnalyticAt ℝ G a := (P.analyticAt _).fun_comp hF
  have hd : fderiv ℝ G a=ContinuousLinearMap.id ℝ (ℝ × ℝ) := by
    rw [← hP]
    exact ((P.hasFDerivAt).comp a hF.differentiableAt.hasFDerivAt).fderiv
  have hstrict : HasStrictFDerivAt G
      (ContinuousLinearEquiv.refl ℝ (ℝ × ℝ) : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)) a := by
    simpa only [hd,ContinuousLinearEquiv.coe_refl] using hG.hasStrictFDerivAt
  let e := hstrict.toOpenPartialHomeomorph G
  have ha : a ∈ e.source := hstrict.mem_toOpenPartialHomeomorph_source
  have he : AnalyticAt ℝ e.symm (e a) :=
    e.analyticAt_symm' (i := ContinuousLinearEquiv.refl ℝ (ℝ × ℝ)) ha hG hd
  exact ⟨P,e,hP,fun _ => rfl,ha,he.comp_of_eq (P.analyticAt _) rfl,
    fun x hx => e.left_inv hx⟩

theorem analytic_surface_patch (F : (ℝ × ℝ) → Space) (a : ℝ × ℝ)
    (hF : AnalyticAt ℝ F a) (hinj : Function.Injective (fderiv ℝ F a)) :
    ∃ U : Set (ℝ × ℝ), ∃ V : Set Space, ∃ L : Space → (ℝ × ℝ),
      IsOpen U ∧ a ∈ U ∧ IsOpen V ∧ F a ∈ V ∧ MapsTo F U V ∧
      AnalyticOnNhd ℝ F U ∧ AnalyticOnNhd ℝ L V ∧
      (∀ x ∈ U, L (F x)=x) ∧ Topology.IsEmbedding (fun x : U => F x) := by
  obtain ⟨P,e,_,he,ha,hL,hinv⟩ := analytic_surface_inverse_germ F a hF hinj
  let L : Space → (ℝ × ℝ) := fun z => e.symm (P z)
  let V : Set Space := {z | AnalyticAt ℝ L z}
  have hVo : IsOpen V := isOpen_analyticAt ℝ L
  have hVa : F a ∈ V := hL
  have hn : ∀ᶠ x in 𝓝 a, x ∈ e.source ∧ AnalyticAt ℝ F x ∧ F x ∈ V := by
    filter_upwards [e.open_source.mem_nhds ha,hF.eventually_analyticAt,
      hF.continuousAt.eventually_mem (hVo.mem_nhds hVa)] with x hx hFx hVx
    exact ⟨hx,hFx,hVx⟩
  obtain ⟨U,hU,hUo,hUa⟩ := eventually_nhds_iff.mp hn
  have hsub : U ⊆ e.source := fun x hx => (hU x hx).1
  have hFa : AnalyticOnNhd ℝ F U := fun x hx => (hU x hx).2.1
  refine ⟨U,V,L,hUo,hUa,hVo,hVa,fun x hx => (hU x hx).2.2,hFa,
    fun _ hz => hz,fun x hx => hinv x (hsub hx),?_⟩
  have hemb : Topology.IsEmbedding (fun x : U => e x) :=
    Topology.IsEmbedding.subtypeVal.comp (e.homeomorphOfImageSubsetSource hsub rfl).isEmbedding
  have hcomp : Topology.IsEmbedding (P ∘ fun x : U => F x) := by
    convert hemb using 1
    funext x
    exact (he x).symm
  exact Topology.IsEmbedding.of_comp hFa.continuousOn.restrict P.continuous hcomp

end ABCFlow
