/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NormalFormJetConjugacy
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-! An actual analytic inverse near zero for the polynomial coordinate change.
Inverse identities hold on neighborhoods, not only at the fixed point. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Filter
open scoped Topology

theorem polynomialMap_analytic (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (w : ℂ) :
    AnalyticAt ℝ (polynomialMap z Q D) w := by
  have hs : AnalyticAt ℝ (star : ℂ → ℂ) w := Complex.conjCLE.analyticAt w
  unfold polynomialMap quadraticPoly cubicPoly
  fun_prop

theorem analytic_tangent_identity_inverse {H : ℂ → ℂ}
    (ha : AnalyticAt ℝ H 0) (h0 : H 0=0) (h1 : ∀ w, fderiv ℝ H 0 w=w) :
    ∃ I : ℂ → ℂ, I 0=0 ∧ AnalyticAt ℝ I 0 ∧
      (∀ w, fderiv ℝ I 0 w=w) ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w) ∧ (∀ᶠ w in 𝓝 (0 : ℂ), H (I w)=w) := by
  let e : ℂ ≃L[ℝ] ℂ := ContinuousLinearEquiv.refl ℝ ℂ
  have he : fderiv ℝ H 0=(e : ℂ →L[ℝ] ℂ) := by ext w; exact h1 w
  have hd : HasStrictFDerivAt H (e : ℂ →L[ℝ] ℂ) 0 := by
    rw [← he]
    exact ha.hasStrictFDerivAt
  let g := hd.toOpenPartialHomeomorph H
  have hi : AnalyticAt ℝ (hd.localInverse H e 0) 0 := by
    have hi' : AnalyticAt ℝ (hd.localInverse H e 0) (H 0) :=
      g.analyticAt_symm' hd.mem_toOpenPartialHomeomorph_source ha hd.hasFDerivAt.fderiv
    simpa only [h0] using hi'
  have hdi : fderiv ℝ (hd.localInverse H e 0) 0=(e.symm : ℂ →L[ℝ] ℂ) := by
    simpa only [h0] using hd.to_localInverse.hasFDerivAt.fderiv
  exact ⟨hd.localInverse H e 0,by simpa only [h0] using hd.localInverse_apply_image,hi,
    fun w => by rw [hdi]; rfl, hd.eventually_left_inverse,
    by simpa only [h0] using hd.eventually_right_inverse⟩

theorem analytic_conjugated_germ {f H : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (h0 : f 0=0) (hf : ∀ w, fderiv ℝ f 0 w=z*w)
    (hH : AnalyticAt ℝ H 0) (hH0 : H 0=0) (hH1 : ∀ w, fderiv ℝ H 0 w=w) :
    ∃ I : ℂ → ℂ, I 0=0 ∧ AnalyticAt ℝ I 0 ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w) ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), H (I w)=w) ∧
      let K := I ∘ (f ∘ H)
      K 0=0 ∧ AnalyticAt ℝ K 0 ∧ (∀ w, fderiv ℝ K 0 w=z*w) ∧
        H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H := by
  obtain ⟨I,hI0,hIa,hI1,hIl,hIr⟩ := analytic_tangent_identity_inverse hH hH0 hH1
  have hFH0 : (f ∘ H) 0=0 := by simp [Function.comp_def,hH0,h0]
  have hFH : AnalyticAt ℝ (f ∘ H) 0 := ha.comp_of_eq hH hH0
  have hK : AnalyticAt ℝ (I ∘ (f ∘ H)) 0 := hIa.comp_of_eq hFH hFH0
  have hFd : ∀ w, fderiv ℝ (f ∘ H) 0 w=z*w := by
    intro w
    rw [fderiv_comp 0 (by simpa only [hH0] using ha.differentiableAt) hH.differentiableAt]
    simp only [ContinuousLinearMap.comp_apply,hH0,hH1,hf]
  refine ⟨I,hI0,hIa,hIl,hIr,?_,hK,?_,?_⟩
  · simp [Function.comp_def,hH0,h0,hI0]
  · intro w
    rw [fderiv_comp 0 (by simpa only [hFH0] using hIa.differentiableAt) hFH.differentiableAt]
    simp only [ContinuousLinearMap.comp_apply,hFH0,hI1,hFd]
  · have ht : Tendsto (f ∘ H) (𝓝 (0 : ℂ)) (𝓝 (0 : ℂ)) := by
      simpa only [ContinuousAt,hFH0] using hFH.continuousAt
    exact ht.eventually hIr

end ABCFlow.NormalForm

