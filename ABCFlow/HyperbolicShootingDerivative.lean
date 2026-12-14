/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicOrbitShooting
import ABCFlow.HyperbolicOrbitTrace

/-! Derivative and uniqueness of the actual oblique-section shooting function.
The event germ is constructed by the analytic implicit theorem and identified
with the same continuous selected hit; no differentiable hit is assumed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicOrbit
open Set Filter
open scoped Topology

theorem physicalStart_hasDerivAt (a : ℝ) :
    HasDerivAt physicalStart (Real.pi • plusDirection) a := by
  have hs : HasDerivAt start plusDirection a := by
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa [start,plusDirection] using hasDerivAt_const a (1/4 : ℝ)
    · simpa [start,plusDirection] using! hasDerivAt_id a
    · simpa [start,plusDirection] using (hasDerivAt_id a).const_sub (1/2 : ℝ)
  exact hs.const_smul Real.pi

theorem selected_time_differentiable (τ : ℝ → ℝ) (a : ℝ)
    (hτ : ContinuousAt τ a)
    (he : ∀ᶠ b in 𝓝 a, event (coverFlow (τ b) (physicalStart b))=level)
    (hs : event (field (coverFlow (τ a) (physicalStart a))) ≠ 0) :
    DifferentiableAt ℝ τ a := by
  obtain ⟨θ,hθ,hθa,_,_,hunique⟩ := exists_analytic_event event (physicalStart a) (τ a) hs
  have hc : ContinuousAt (fun b => (physicalStart b,τ b)) a :=
    physicalStart_continuous.continuousAt.prodMk hτ
  have heq : (fun b => θ (physicalStart b)) =ᶠ[𝓝 a] τ := by
    filter_upwards [hc.eventually hunique,he] with b hb heb
    exact hb.mp (heb.trans he.self_of_nhds.symm)
  have hd := hθa.differentiableAt.comp a (physicalStart_hasDerivAt a).differentiableAt
  exact (hd.hasFDerivAt.congr_of_eventuallyEq heq.symm).differentiableAt

def shootingSlope (t a : ℝ) : ℝ :=
  let f := field (coverFlow t (physicalStart a))
  let u := flowDerivative t (physicalStart a) plusDirection
  u 0-f 0*(event u/event f)

theorem residual_hasDerivAt (τ : ℝ → ℝ) (a : ℝ)
    (hτ : ContinuousAt τ a)
    (he : ∀ᶠ b in 𝓝 a, event (coverFlow (τ b) (physicalStart b))=level)
    (hs : event (field (coverFlow (τ a) (physicalStart a))) ≠ 0) :
    HasDerivAt (residual τ) (Real.pi*shootingSlope (τ a) a) a := by
  let f := field (coverFlow (τ a) (physicalStart a))
  let u := flowDerivative (τ a) (physicalStart a) plusDirection
  have hdτ := (selected_time_differentiable τ a hτ he hs).hasDerivAt
  have hd := (coverFlow_hasStrictFDerivAt_joint (τ a,physicalStart a)).hasFDerivAt.comp_hasDerivAt a
    (hdτ.prodMk (physicalStart_hasDerivAt a))
  have hdq : HasDerivAt (fun b => coverFlow (τ b) (physicalStart b))
      ((deriv τ a) • f+Real.pi • u) a := by
    convert! hd using 1
    simp only [ContinuousLinearMap.coprod_apply,ContinuousLinearMap.toSpanSingleton_apply,
      ContinuousLinearMap.prod_apply,map_smul,flowDerivative,f,u]
  have hde := event.hasFDerivAt.comp_hasDerivAt a hdq
  have hz : HasDerivAt (fun b => event (coverFlow (τ b) (physicalStart b))) 0 a :=
    (hasDerivAt_const a level).congr_of_eventuallyEq he
  have heq := hde.unique hz
  simp only [map_add,map_smul,smul_eq_mul] at heq
  have hcoord := ((hasFDerivAt_apply 0 (coverFlow (τ a) (physicalStart a))).comp_hasDerivAt a hdq).add_const (3*Real.pi/4)
  change HasDerivAt (residual τ) ((deriv τ a)*f 0+Real.pi*u 0) a at hcoord
  have hval : (deriv τ a)*f 0+Real.pi*u 0=Real.pi*shootingSlope (τ a) a := by
    change (deriv τ a)*f 0+Real.pi*u 0=Real.pi*(u 0-f 0*(event u/event f))
    have hdt : deriv τ a = -Real.pi*event u/event f := by
      apply (eq_div_iff (show event f ≠ 0 from hs)).mpr
      linear_combination heq
    rw [hdt]
    ring
  rw [hval] at hcoord
  exact hcoord

theorem residual_strictMonoOn (τ : ℝ → ℝ) {l r : ℝ}
    (hτ : ContinuousOn τ (Icc l r))
    (he : ∀ a ∈ Icc l r, event (coverFlow (τ a) (physicalStart a))=level)
    (hs : ∀ a ∈ Icc l r, event (field (coverFlow (τ a) (physicalStart a))) ≠ 0)
    (hp : ∀ a ∈ Ioo l r, 0<shootingSlope (τ a) a) :
    StrictMonoOn (residual τ) (Icc l r) := by
  apply strictMonoOn_of_deriv_pos (convex_Icc l r) (residual_continuousOn τ hτ)
  intro a ha
  rw [interior_Icc] at ha
  have hmem := Icc_mem_nhds ha.1 ha.2
  have hd := residual_hasDerivAt τ a
    ((hτ a (Ioo_subset_Icc_self ha)).continuousAt hmem)
    (Filter.mem_of_superset hmem (fun b hb => he b hb)) (hs a (Ioo_subset_Icc_self ha))
  rw [hd.deriv]
  exact mul_pos Real.pi_pos (hp a ha)

end ABCFlow.HyperbolicOrbit
