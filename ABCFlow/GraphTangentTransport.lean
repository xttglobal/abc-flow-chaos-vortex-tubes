/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Tactic

/-! Tangent spaces and normal covectors of a differentiable graph, and their
transport under an actual differentiable map preserving that graph locally.
These identities connect invariant graph theorems to variational equations. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.GraphTangentTransport

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

def tangent (D : E →L[ℝ] F) : E →L[ℝ] E × F := (ContinuousLinearMap.id ℝ E).prod D

def normal (D : E →L[ℝ] F) : E × F →L[ℝ] F :=
  ContinuousLinearMap.snd ℝ E F - D.comp (ContinuousLinearMap.fst ℝ E F)

@[simp] theorem tangent_apply (D : E →L[ℝ] F) (v : E) : tangent D v = (v,D v) := rfl
@[simp] theorem normal_apply (D : E →L[ℝ] F) (v : E × F) : normal D v = v.2 - D v.1 := rfl

theorem tangent_injective (D : E →L[ℝ] F) : Function.Injective (tangent D) :=
  fun _ _ h => congrArg Prod.fst h

theorem range_tangent_eq_ker_normal (D : E →L[ℝ] F) :
    LinearMap.range (tangent D).toLinearMap = LinearMap.ker (normal D).toLinearMap := by
  ext v
  constructor
  · rintro ⟨u,rfl⟩
    change D u - D u = 0
    exact sub_self _
  · intro hv
    change v.2 - D v.1 = 0 at hv
    refine ⟨v.1,?_⟩
    exact Prod.ext rfl (sub_eq_zero.mp hv).symm

theorem normal_ne_zero (D : E →L[ℝ] ℝ) : normal D ≠ 0 := by
  intro h
  have hh := congrArg (fun L : E × ℝ →L[ℝ] ℝ => L (0,1)) h
  simpa [normal_apply] using hh

theorem hasFDerivAt_graph {ψ : E → F} {ξ : E} {D : E →L[ℝ] F}
    (hψ : HasFDerivAt ψ D ξ) : HasFDerivAt (fun x => (x,ψ x)) (tangent D) ξ :=
  (hasFDerivAt_id ξ).prodMk hψ

/-- Differentiating actual local graph invariance gives the tangent transport
identity. The induced map and its derivative are derived from the ambient map. -/
theorem tangent_transport_identity {ψ : E → F} {ξ : E} {T : E × F → E × F}
    {D D' : E →L[ℝ] F} {A : E × F →L[ℝ] E × F}
    (hψ : HasFDerivAt ψ D ξ)
    (hψ' : HasFDerivAt ψ D' ((T (ξ,ψ ξ)).1))
    (hT : HasFDerivAt T A (ξ,ψ ξ))
    (hinv : ∀ᶠ x in 𝓝 ξ, T (x,ψ x) = ((T (x,ψ x)).1,ψ ((T (x,ψ x)).1))) :
    A.comp (tangent D) = (tangent D').comp
      ((ContinuousLinearMap.fst ℝ E F).comp (A.comp (tangent D))) := by
  let G := fun x => (x,ψ x)
  let g := fun x => (T (G x)).1
  have hG : HasFDerivAt G (tangent D) ξ := hasFDerivAt_graph hψ
  have hTG : HasFDerivAt (fun x => T (G x)) (A.comp (tangent D)) ξ := hT.comp ξ hG
  have hg : HasFDerivAt g ((ContinuousLinearMap.fst ℝ E F).comp
      (A.comp (tangent D))) ξ := (ContinuousLinearMap.fst ℝ E F).hasFDerivAt.comp ξ hTG
  have hGg : HasFDerivAt (fun x => (g x,ψ (g x))) ((tangent D').comp
      ((ContinuousLinearMap.fst ℝ E F).comp (A.comp (tangent D)))) ξ :=
    (hasFDerivAt_graph hψ').comp ξ hg
  have he : (fun x => T (G x)) =ᶠ[𝓝 ξ] (fun x => (g x,ψ (g x))) := hinv
  exact hTG.unique (hGg.congr_of_eventuallyEq he)

theorem transported_tangent_annihilated {ψ : E → F} {ξ : E} {T : E × F → E × F}
    {D D' : E →L[ℝ] F} {A : E × F →L[ℝ] E × F}
    (hψ : HasFDerivAt ψ D ξ) (hψ' : HasFDerivAt ψ D' ((T (ξ,ψ ξ)).1))
    (hT : HasFDerivAt T A (ξ,ψ ξ))
    (hinv : ∀ᶠ x in 𝓝 ξ, T (x,ψ x) = ((T (x,ψ x)).1,ψ ((T (x,ψ x)).1)))
    (v : E) : normal D' (A (tangent D v)) = 0 := by
  have he := congrArg (fun L : E →L[ℝ] E × F => L v)
    (tangent_transport_identity hψ hψ' hT hinv)
  change A (tangent D v) = tangent D' _ at he
  rw [he]
  simp

/-- Forward and inverse tangent identities give equality of the transported
tangent planes, without a dimension-counting assumption. -/
theorem transported_tangent_range_eq (A : (E × F) ≃L[ℝ] (E × F))
    (D D' : E →L[ℝ] F) (K K' : E →L[ℝ] E)
    (hforward : ∀ v, A (tangent D v) = tangent D' (K v))
    (hbackward : ∀ v, A.symm (tangent D' v) = tangent D (K' v)) :
    Set.range (fun v => A (tangent D v)) = Set.range (tangent D') := by
  ext z
  constructor
  · rintro ⟨v,rfl⟩
    exact ⟨K v,(hforward v).symm⟩
  · rintro ⟨v,rfl⟩
    refine ⟨K' v,?_⟩
    change A (tangent D (K' v)) = tangent D' v
    rw [← hbackward v,A.apply_symm_apply]

end ABCFlow.GraphTangentTransport
