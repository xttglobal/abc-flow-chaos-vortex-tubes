/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ActualAreaNormalForm

/-! The nonlinear normalizing coordinates retain a positive analytic area
density. Its exact Jacobian balance follows from actual local intertwining.
The density is not silently replaced by constant Euclidean area. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open ComplexJacobian Filter
open scoped Topology

theorem jacobian_analytic {H : ℂ → ℂ} {x : ℂ} (ha : AnalyticAt ℝ H x) :
    AnalyticAt ℝ (ComplexJacobian.jacobian H) x := by
  have hc (v : ℂ) : AnalyticAt ℝ (fun y => fderiv ℝ H y v) x :=
    ((ContinuousLinearMap.apply ℝ ℂ v).analyticAt _).fun_comp ha.fderiv
  exact (((Complex.reCLM.analyticAt _).fun_comp (hc 1)).mul
    ((Complex.imCLM.analyticAt _).fun_comp (hc Complex.I))).sub
    (((Complex.imCLM.analyticAt _).fun_comp (hc 1)).mul
      ((Complex.reCLM.analyticAt _).fun_comp (hc Complex.I)))

theorem jacobian_of_tangent_identity {H : ℂ → ℂ}
    (h1 : ∀ w, fderiv ℝ H 0 w=w) : ComplexJacobian.jacobian H 0=1 := by
  simp [ComplexJacobian.jacobian,omega,h1]

theorem density_eventually_positive {H : ℂ → ℂ} (ha : AnalyticAt ℝ H 0)
    (h1 : ∀ w, fderiv ℝ H 0 w=w) : ∀ᶠ w in 𝓝 (0 : ℂ), 0<ComplexJacobian.jacobian H w := by
  have hp : (0 : ℝ)<ComplexJacobian.jacobian H 0 := by rw [jacobian_of_tangent_identity h1]; norm_num
  exact (jacobian_analytic ha).continuousAt.eventually (isOpen_Ioi.mem_nhds hp)

theorem conjugacy_density_balance {f H K : ℂ → ℂ}
    (hf : AnalyticAt ℝ f 0) (hH : AnalyticAt ℝ H 0) (hK : AnalyticAt ℝ K 0)
    (hH0 : H 0=0) (hK0 : K 0=0)
    (hdet : ∀ᶠ w in 𝓝 (0 : ℂ), (fderiv ℝ f w).toLinearMap.det=1)
    (hinter : H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H) :
    ∀ᶠ w in 𝓝 (0 : ℂ), ComplexJacobian.jacobian H (K w)*(fderiv ℝ K w).toLinearMap.det=
      ComplexJacobian.jacobian H w := by
  have htH : Tendsto H (𝓝 (0 : ℂ)) (𝓝 (0 : ℂ)) := by
    simpa only [ContinuousAt,hH0] using hH.continuousAt
  have htK : Tendsto K (𝓝 (0 : ℂ)) (𝓝 (0 : ℂ)) := by
    simpa only [ContinuousAt,hK0] using hK.continuousAt
  filter_upwards [eventually_eventuallyEq_nhds.2 hinter,hH.eventually_analyticAt,
    hK.eventually_analyticAt,htK.eventually hH.eventually_analyticAt,
    htH.eventually hf.eventually_analyticAt,htH.eventually hdet] with w he hHw hKw hHK hFH hD
  have hd := he.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_comp w hHK.differentiableAt hKw.differentiableAt,
    fderiv_comp w hFH.differentiableAt hHw.differentiableAt] at hd
  have hdets := congrArg (fun L : ℂ →L[ℝ] ℂ => L.toLinearMap.det) hd
  change ((fderiv ℝ H (K w)).toLinearMap.comp (fderiv ℝ K w).toLinearMap).det =
    ((fderiv ℝ f (H w)).toLinearMap.comp (fderiv ℝ H w).toLinearMap).det at hdets
  rw [LinearMap.det_comp,LinearMap.det_comp,hD,one_mul] at hdets
  simpa only [jacobian_eq_det] using hdets

def InvariantDensityData (H K : ℂ → ℂ) : Prop :=
  AnalyticAt ℝ (ComplexJacobian.jacobian H) 0 ∧ ComplexJacobian.jacobian H 0=1 ∧
    (∀ᶠ w in 𝓝 (0 : ℂ), 0<ComplexJacobian.jacobian H w) ∧
    (∀ᶠ w in 𝓝 (0 : ℂ), ComplexJacobian.jacobian H (K w)*(fderiv ℝ K w).toLinearMap.det=
      ComplexJacobian.jacobian H w)

theorem invariantDensityData_of_germs {f H K : ℂ → ℂ}
    (hf : AnalyticAt ℝ f 0) (hH : AnalyticAt ℝ H 0) (hK : AnalyticAt ℝ K 0)
    (hH0 : H 0=0) (hK0 : K 0=0) (hH1 : ∀ w, fderiv ℝ H 0 w=w)
    (hdet : ∀ᶠ w in 𝓝 (0 : ℂ), (fderiv ℝ f w).toLinearMap.det=1)
    (hinter : H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H) : InvariantDensityData H K :=
  ⟨jacobian_analytic hH,jacobian_of_tangent_identity hH1,density_eventually_positive hH hH1,
    conjugacy_density_balance hf hH hK hH0 hK0 hdet hinter⟩

end ABCFlow.NormalForm

