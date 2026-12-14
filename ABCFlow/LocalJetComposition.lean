/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum

/-! Evaluated second and third chain rules with local regularity only.
All tensors are actual derivatives; directions retain their displayed order. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.LocalJet
open Filter
open scoped Topology ContDiff

variable {E F G : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

def second (f : E → F) (x u v : E) : F := fderiv ℝ (fderiv ℝ f) x u v
def third (f : E → F) (x w u v : E) : F :=
  fderiv ℝ (fderiv ℝ (fderiv ℝ f)) x w u v

theorem second_eq_iterated (f : E → F) (x u v : E) :
    second f x u v = iteratedFDeriv ℝ 2 f x ![u,v] := by
  rw [iteratedFDeriv_two_apply]
  rfl

theorem third_eq_iterated (f : E → F) (x w u v : E) :
    third f x w u v = iteratedFDeriv ℝ 3 f x ![w,u,v] := by
  rw [iteratedFDeriv_succ_apply_right, iteratedFDeriv_two_apply]
  rfl

theorem first_fderiv {f : E → F} {x : E} (hf : ContDiffAt ℝ 2 f x) (u v : E) :
    fderiv ℝ (fun y => fderiv ℝ f y v) x u = second f x u v := by
  have hd := ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt
  rw [(hd.clm_apply (hasFDerivAt_const v x)).fderiv]
  simp [second]

theorem second_fderiv {f : E → F} {x : E} (hf : ContDiffAt ℝ 3 f x) (w u v : E) :
    fderiv ℝ (fun y => second f y u v) x w = third f x w u v := by
  have hd := (((hf.fderiv_right (m := 2) (by norm_num)).fderiv_right (m := 1)
    (by norm_num)).differentiableAt (by simp)).hasFDerivAt
  change fderiv ℝ (fun y => fderiv ℝ (fderiv ℝ f) y u v) x w = _
  rw [((hd.clm_apply (hasFDerivAt_const u x)).clm_apply (hasFDerivAt_const v x)).fderiv]
  simp [third]

theorem second_comp {f : F → G} {g : E → F} {x : E}
    (hf : ContDiffAt ℝ 2 f (g x)) (hg : ContDiffAt ℝ 2 g x) (u v : E) :
    second (f ∘ g) x u v =
      second f (g x) (fderiv ℝ g x u) (fderiv ℝ g x v) +
        fderiv ℝ f (g x) (second g x u v) := by
  have he : fderiv ℝ (f ∘ g) =ᶠ[𝓝 x]
      (fun y => (fderiv ℝ f (g y)).comp (fderiv ℝ g y)) := by
    filter_upwards [hg.eventually (by simp), hg.continuousAt.eventually (hf.eventually (by simp))] with y hgy hfy
    exact fderiv_comp y (hfy.differentiableAt (by simp)) (hgy.differentiableAt (by simp))
  have hDf := ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt.comp x
    (hg.differentiableAt (by simp)).hasFDerivAt
  have hDg := ((hg.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt
  have hp := hDf.clm_comp hDg
  change HasFDerivAt (fun y => (fderiv ℝ f (g y)).comp (fderiv ℝ g y)) _ x at hp
  rw [second, he.fderiv_eq, hp.fderiv]
  simp only [second, Function.comp_apply, add_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.compL_apply, ContinuousLinearMap.flip_apply]
  abel

theorem third_comp {f : F → G} {g : E → F} {x : E}
    (hf : ContDiffAt ℝ 3 f (g x)) (hg : ContDiffAt ℝ 3 g x) (w u v : E) :
    third (f ∘ g) x w u v =
      third f (g x) (fderiv ℝ g x w) (fderiv ℝ g x u) (fderiv ℝ g x v) +
      second f (g x) (second g x w u) (fderiv ℝ g x v) +
      second f (g x) (fderiv ℝ g x u) (second g x w v) +
      second f (g x) (fderiv ℝ g x w) (second g x u v) +
      fderiv ℝ f (g x) (third g x w u v) := by
  have he : (fun y => second (f ∘ g) y u v) =ᶠ[𝓝 x]
      (fun y => second f (g y) (fderiv ℝ g y u) (fderiv ℝ g y v) +
        fderiv ℝ f (g y) (second g y u v)) := by
    filter_upwards [hg.eventually (by simp), hg.continuousAt.eventually (hf.eventually (by simp))] with y hgy hfy
    exact second_comp (hfy.of_le (by norm_num)) (hgy.of_le (by norm_num)) u v
  have hDg := ((hg.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt
  have hDf := ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt.comp x
    (hg.differentiableAt (by simp)).hasFDerivAt
  have hDDf := (((hf.fderiv_right (m := 2) (by norm_num)).fderiv_right (m := 1)
    (by norm_num)).differentiableAt (by simp)).hasFDerivAt.comp x
    (hg.differentiableAt (by simp)).hasFDerivAt
  have hDDg := (((hg.fderiv_right (m := 2) (by norm_num)).fderiv_right (m := 1)
    (by norm_num)).differentiableAt (by simp)).hasFDerivAt
  have hU := hDg.clm_apply (hasFDerivAt_const u x)
  have hV := hDg.clm_apply (hasFDerivAt_const v x)
  have hUV := (hDDg.clm_apply (hasFDerivAt_const u x)).clm_apply (hasFDerivAt_const v x)
  have hp := ((hDDf.clm_apply hU).clm_apply hV).add (hDf.clm_apply hUV)
  change HasFDerivAt (fun y => second f (g y) (fderiv ℝ g y u) (fderiv ℝ g y v) +
    fderiv ℝ f (g y) (second g y u v)) _ x at hp
  rw [← second_fderiv (hf.comp x hg), he.fderiv_eq, hp.fderiv]
  simp only [second, third, Function.comp_apply, add_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.flip_apply, zero_apply, map_zero, zero_add]
  abel

theorem iterated_second_comp {f : F → G} {g : E → F} {x : E}
    (hf : ContDiffAt ℝ 2 f (g x)) (hg : ContDiffAt ℝ 2 g x) (u v : E) :
    iteratedFDeriv ℝ 2 (f ∘ g) x ![u,v] =
      iteratedFDeriv ℝ 2 f (g x) ![fderiv ℝ g x u, fderiv ℝ g x v] +
      fderiv ℝ f (g x) (iteratedFDeriv ℝ 2 g x ![u,v]) := by
  simpa only [second_eq_iterated] using second_comp hf hg u v

theorem iterated_third_comp {f : F → G} {g : E → F} {x : E}
    (hf : ContDiffAt ℝ 3 f (g x)) (hg : ContDiffAt ℝ 3 g x) (w u v : E) :
    iteratedFDeriv ℝ 3 (f ∘ g) x ![w,u,v] =
      iteratedFDeriv ℝ 3 f (g x) ![fderiv ℝ g x w, fderiv ℝ g x u, fderiv ℝ g x v] +
      iteratedFDeriv ℝ 2 f (g x) ![iteratedFDeriv ℝ 2 g x ![w,u], fderiv ℝ g x v] +
      iteratedFDeriv ℝ 2 f (g x) ![fderiv ℝ g x u, iteratedFDeriv ℝ 2 g x ![w,v]] +
      iteratedFDeriv ℝ 2 f (g x) ![fderiv ℝ g x w, iteratedFDeriv ℝ 2 g x ![u,v]] +
      fderiv ℝ f (g x) (iteratedFDeriv ℝ 3 g x ![w,u,v]) := by
  simpa only [second_eq_iterated, third_eq_iterated] using third_comp hf hg w u v

end ABCFlow.LocalJet

