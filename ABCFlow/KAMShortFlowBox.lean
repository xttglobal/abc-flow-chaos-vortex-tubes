/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TorusLocalVolume
import ABCFlow.KAMFlowoutFlux
import ABCFlow.KAMReturnGerm
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-! One short product flow box around the retained transverse section point.
Physical time is unchanged; spatial pi scaling and one projection cube are explicit. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM

theorem sectionPair_cons (t : ℝ) (u : Plane) : sectionPair (Fin.cons t u)=u := by
  ext i
  fin_cases i <;> rfl

theorem cons_sectionPair (q : Space) : Fin.cons (q 0) (sectionPair q)=q := by
  ext i
  fin_cases i <;> rfl

theorem flowout_analyticAt (c : Core) (q : Space) : AnalyticAt ℝ (flowout c) q := by
  have hg : AnalyticAt ℝ (fun x : Space => (x 0,chart c (sectionPair x))) q :=
    ((ContinuousLinearMap.proj 0 : Space →L[ℝ] ℝ).analyticAt q).prod
      ((chart_analyticAt c _).fun_comp (sectionPair.analyticAt q))
  exact (scaledFlow_analyticAt_joint (q 0) (chart c (sectionPair q))).comp_of_eq hg rfl

theorem analytic_injective_nhds_of_det {f : Space → Space} {q : Space}
    (hf : AnalyticAt ℝ f q) (hd : (fderiv ℝ f q).toLinearMap.det ≠ 0) :
    ∃ U : Set Space, IsOpen U ∧ q ∈ U ∧ InjOn f U := by
  have hu : IsUnit (fderiv ℝ f q).toLinearMap.det := isUnit_iff_ne_zero.mpr hd
  let A : Space ≃L[ℝ] Space := (LinearMap.equivOfIsUnitDet hu).toContinuousLinearEquiv
  have hA : (A : Space →L[ℝ] Space)=fderiv ℝ f q := by
    apply ContinuousLinearMap.ext
    intro v
    change (LinearMap.equivOfIsUnitDet hu) v=(fderiv ℝ f q) v
    exact LinearMap.equivOfIsUnitDet_apply hu v
  have hs : HasStrictFDerivAt f (A : Space →L[ℝ] Space) q := by
    rw [hA]
    exact hf.hasStrictFDerivAt
  let e := hs.toOpenPartialHomeomorph f
  exact ⟨e.source,e.open_source,hs.mem_toOpenPartialHomeomorph_source,e.injOn⟩

structure ShortFlowBox (c : Core) (m : Plane) where
  duration : ℝ
  duration_pos : 0 < duration
  domain : Set Plane
  domain_nhds : domain ∈ 𝓝 m
  densityFloor : ℝ
  densityFloor_pos : 0 < densityFloor
  cubeOrigin : Space
  injective : InjOn (flowout c)
    {q | q 0 ∈ Icc (-duration) duration ∧ sectionPair q ∈ domain}
  density_bound : ∀ u ∈ domain, densityFloor ≤ density c u
  cube_bound : ∀ q, q 0 ∈ Icc (-duration) duration → sectionPair q ∈ domain →
    Real.pi • flowout c q ∈ fundamentalCube cubeOrigin

theorem shortFlowBox_exists (c : Core) (m : Plane) (hm : 0 < density c m) :
    Nonempty (ShortFlowBox c m) := by
  let q0 : Space := Fin.cons 0 m
  have hdet : (fderiv ℝ (flowout c) q0).toLinearMap.det ≠ 0 := by
    rw [flowout_det,sectionPair_cons]
    exact hm.ne'
  obtain ⟨V,hVo,hV0,hinj⟩ := analytic_injective_nhds_of_det (flowout_analyticAt c q0) hdet
  let a : Space := fun i => (Real.pi • chart c m) i-Real.pi
  have hcenter : flowout c q0=chart c m := by simp [flowout,q0,sectionPair_cons]
  have hcube : ∀ᶠ q in 𝓝 q0, Real.pi • flowout c q ∈ fundamentalCube a :=
    ((flowout_analyticAt c q0).continuousAt.const_smul Real.pi).eventually_mem
      (by
        change fundamentalCube a ∈ 𝓝 (Real.pi • flowout c q0)
        rw [hcenter]
        exact fundamentalCube_mem_nhds _)
  let J : ℝ × Plane → Space := fun p => Fin.cons p.1 p.2
  have hJ : Continuous J := (Fin.consEquivL ℝ (fun _ : Fin 3 => ℝ)).continuous
  have hJt : Tendsto J (𝓝 (0,m)) (𝓝 q0) := hJ.continuousAt
  have hV : ∀ᶠ p : ℝ × Plane in 𝓝 (0,m), J p ∈ V :=
    hJ.continuousAt.eventually_mem (hVo.mem_nhds hV0)
  have hC : ∀ᶠ p : ℝ × Plane in 𝓝 (0,m), Real.pi • flowout c (J p) ∈ fundamentalCube a :=
    hJt.eventually hcube
  have hfloor : {u : Plane | density c m / 2 < density c u} ∈ 𝓝 m :=
    (isOpen_lt continuous_const (density_contDiff c 0).continuous).mem_nhds
      (show density c m / 2 < density c m by linarith)
  have hdensity : ∀ᶠ p : ℝ × Plane in 𝓝 (0,m), density c m / 2 < density c p.2 :=
    (continuous_snd.continuousAt : Tendsto (fun p : ℝ × Plane => p.2)
      (𝓝 (0,m)) (𝓝 m)).eventually_mem hfloor
  have hn : ∀ᶠ p : ℝ × Plane in 𝓝 (0,m),
      J p ∈ V ∧ density c m / 2 < density c p.2 ∧ Real.pi • flowout c (J p) ∈ fundamentalCube a := by
    filter_upwards [hV,hdensity,hC] with p hp hd hc
    exact ⟨hp,hd,hc⟩
  rw [nhds_prod_eq] at hn
  obtain ⟨I,hI,U,hU,hIU⟩ := mem_prod_iff.mp hn
  obtain ⟨ε,hε,hεI⟩ := Metric.mem_nhds_iff.mp hI
  have htime : ∀ t ∈ Icc (-(ε/2)) (ε/2), t ∈ I := by
    intro t ht
    apply hεI
    rw [Metric.mem_ball,Real.dist_eq,sub_zero]
    have habs : |t| ≤ ε/2 := abs_le.mpr ht
    linarith
  have hslab : {q : Space | q 0 ∈ Icc (-(ε/2)) (ε/2) ∧ sectionPair q ∈ U} ⊆ V := by
    intro q hq
    have h := (hIU (a := (q 0,sectionPair q)) ⟨htime _ hq.1,hq.2⟩).1
    simpa only [J,cons_sectionPair] using h
  refine ⟨⟨ε/2,by linarith,U,hU,density c m/2,half_pos hm,a,hinj.mono hslab,?_,?_⟩⟩
  · intro u hu
    exact (hIU (a := (0,u)) ⟨mem_of_mem_nhds hI,hu⟩).2.1.le
  · intro q hq hu
    have h := (hIU (a := (q 0,sectionPair q)) ⟨htime _ hq,hu⟩).2.2
    simpa only [J,cons_sectionPair] using h

end ABCFlow.KAM
