/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-! Local openness from a differentiable left inverse of an analytic map.
The equality of real dimensions is explicit; no topological invariance of
domain, global inverse, or determinant certificate is assumed. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem fderiv_injective_of_eventually_leftInverse {f : E → F} {g : F → E} {x : E}
    (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g (f x))
    (hleft : ∀ᶠ y in 𝓝 x, g (f y) = y) : Function.Injective (fderiv ℝ f x) := by
  have hcomp := hg.hasFDerivAt.comp x hf.hasFDerivAt
  have hid : HasFDerivAt (g ∘ f) (ContinuousLinearMap.id ℝ E) x :=
    (hasFDerivAt_id x).congr_of_eventuallyEq hleft
  have hBA : (fderiv ℝ g (f x)).comp (fderiv ℝ f x) =
      ContinuousLinearMap.id ℝ E := hcomp.unique hid
  have hBA_apply (v : E) : fderiv ℝ g (f x) (fderiv ℝ f x v) = v := by
    have h := congrArg (fun A : E →L[ℝ] E => A v) hBA
    simpa only [ContinuousLinearMap.comp_apply,ContinuousLinearMap.id_apply] using h
  exact (show Function.LeftInverse (fderiv ℝ g (f x)) (fderiv ℝ f x) from hBA_apply).injective

variable [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]

theorem analytic_openPartialHomeomorph_of_leftInverse {f : E → F} {g : F → E} {x : E}
    (hrank : Module.finrank ℝ E = Module.finrank ℝ F)
    (hf : AnalyticAt ℝ f x) (hg : DifferentiableAt ℝ g (f x))
    (hleft : ∀ᶠ y in 𝓝 x, g (f y) = y) :
    ∃ e : OpenPartialHomeomorph E F, (e : E → F) = f ∧ x ∈ e.source := by
  letI : CompleteSpace E := FiniteDimensional.complete ℝ E
  have hinj := fderiv_injective_of_eventually_leftInverse hf.differentiableAt hg hleft
  let A : E ≃L[ℝ] F :=
    (LinearEquiv.ofInjectiveOfFinrankEq (fderiv ℝ f x).toLinearMap hinj hrank).toContinuousLinearEquiv
  have hA : (A : E →L[ℝ] F) = fderiv ℝ f x := by
    apply ContinuousLinearMap.ext
    intro v
    rfl
  have hs : HasStrictFDerivAt f (A : E →L[ℝ] F) x := by
    rw [hA]
    exact hf.hasStrictFDerivAt
  exact ⟨hs.toOpenPartialHomeomorph f,rfl,hs.mem_toOpenPartialHomeomorph_source⟩

theorem analytic_map_nhds_of_leftInverse {f : E → F} {g : F → E} {x : E}
    (hrank : Module.finrank ℝ E = Module.finrank ℝ F)
    (hf : AnalyticAt ℝ f x) (hg : DifferentiableAt ℝ g (f x))
    (hleft : ∀ᶠ y in 𝓝 x, g (f y) = y) :
    Filter.map f (𝓝 x) = 𝓝 (f x) := by
  letI : CompleteSpace E := FiniteDimensional.complete ℝ E
  letI : CompleteSpace F := FiniteDimensional.complete ℝ F
  have hinj := fderiv_injective_of_eventually_leftInverse hf.differentiableAt hg hleft
  let A := LinearEquiv.ofInjectiveOfFinrankEq (fderiv ℝ f x).toLinearMap hinj hrank
  have hsurj : Function.Surjective (fderiv ℝ f x).toLinearMap := A.surjective
  exact hf.hasStrictFDerivAt.map_nhds_eq_of_surj (LinearMap.range_eq_top.mpr hsurj)

theorem analytic_image_nhds_of_leftInverse {f : E → F} {g : F → E} {x : E}
    (hrank : Module.finrank ℝ E = Module.finrank ℝ F)
    (hf : AnalyticAt ℝ f x) (hg : DifferentiableAt ℝ g (f x))
    (hleft : ∀ᶠ y in 𝓝 x, g (f y) = y) {U : Set E} (hU : U ∈ 𝓝 x) :
    f '' U ∈ 𝓝 (f x) := by
  rw [← analytic_map_nhds_of_leftInverse hrank hf hg hleft]
  exact Filter.image_mem_map hU

end ABCFlow
