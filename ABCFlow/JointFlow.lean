/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SpatialFlow
import Mathlib.Analysis.Calculus.FDeriv.Partial

/-!
# Joint C¹ regularity in physical time and initial state

Uniform convergence of the spatial derivative series on smaller time
intervals proves continuity of the spatial partial derivative. Together
with the actual ODE this gives the joint derivative. The flow law extends
the local result to every physical time.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter Set
open scoped Topology

private def timeStrip (r : ℝ) : Set (ℝ × Space) := {p | |p.1| < r}

private theorem timeStrip_open (r : ℝ) : IsOpen (timeStrip r) :=
  isOpen_lt continuous_fst.abs continuous_const

theorem coverFlow_coordinate_fderiv_continuousAt_small (i : Fin 3) (p : ℝ × Space)
    (hp : |p.1| < 1 / 2) :
    ContinuousAt (fun q : ℝ × Space => fderiv ℝ (fun x => coverFlow q.1 x i) q.2) p := by
  obtain ⟨r, hpr, hr⟩ := exists_between hp
  have hrpos : 0 ≤ r := (abs_nonneg _).trans hpr.le
  have hgeo : 2 * r < 1 := by linarith
  have hc : ContinuousOn (fun q : ℝ × Space =>
      ∑' n, q.1 ^ n • fderiv ℝ (fun x => TimeTaylor.coefficient n x i) q.2)
      (timeStrip r) := by
    apply continuousOn_tsum (fun n =>
      ((continuous_fst.pow n).smul
        (((position_coefficient_contDiff n i 1).continuous_fderiv (by simp)).comp
          continuous_snd)).continuousOn)
      (summable_geometric_of_lt_one (by positivity) hgeo)
    intro n q hq
    change ‖q.1 ^ n • fderiv ℝ (fun x => TimeTaylor.coefficient n x i) q.2‖ ≤ _
    have hb := TimeTaylor.coefficient_term_fderiv_norm_le n q.2 i q.1
    rw [fderiv_mul_const (position_coefficient_differentiable n i q.2)] at hb
    exact hb.trans (pow_le_pow_left₀ (by positivity) (by
      have hqr : |q.1| < r := hq
      linarith) n)
  have hnh : timeStrip r ∈ 𝓝 p := (timeStrip_open r).mem_nhds hpr
  apply (hc.continuousAt hnh).congr_of_eventuallyEq
  filter_upwards [hnh] with q hq
  exact (coverFlow_coordinate_hasFDerivAt_small
    ((show |q.1| < r from hq).trans hr) q.2 i).fderiv

private noncomputable def coordinateJointDerivative (i : Fin 3) (p : ℝ × Space) :
    (ℝ × Space) →L[ℝ] ℝ :=
  (ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow p.1 p.2) i)).coprod
    (fderiv ℝ (fun x => coverFlow p.1 x i) p.2)

private theorem coordinateTimeDerivative_continuous (i : Fin 3) :
    Continuous (fun p : ℝ × Space =>
      ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow p.1 p.2) i)) := by
  exact (ContinuousLinearMap.toSpanSingletonCLE : ℝ ≃L[ℝ] (ℝ →L[ℝ] ℝ)).continuous.comp
    ((continuous_apply i).comp
      (field_continuous.comp (coverFlow.continuous continuous_fst continuous_snd)))

theorem coverFlow_coordinate_hasStrictFDerivAt_joint_small (i : Fin 3) (p : ℝ × Space)
    (hp : |p.1| < 1 / 2) :
    HasStrictFDerivAt (fun q : ℝ × Space => coverFlow q.1 q.2 i)
      (coordinateJointDerivative i p) p := by
  exact hasStrictFDerivAt_uncurry_coprod
    (f := fun t x => coverFlow t x i)
    (f₁ := fun t x => ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow t x) i))
    (f₂ := fun t x => fderiv ℝ (fun y => coverFlow t y i) x)
    (Eventually.of_forall fun q => (coverFlow_coordinate_hasDerivAt q.2 q.1 i).hasFDerivAt)
    (Eventually.of_forall fun q =>
      ((differentiable_pi.mp (coverFlow_differentiable q.1)) i q.2).hasFDerivAt)
    (coordinateTimeDerivative_continuous i).continuousAt
    (coverFlow_coordinate_fderiv_continuousAt_small i p hp)

theorem coverFlow_coordinate_contDiffAt_joint_small (i : Fin 3) (p : ℝ × Space)
    (hp : |p.1| < 1 / 2) :
    ContDiffAt ℝ 1 (fun q : ℝ × Space => coverFlow q.1 q.2 i) p := by
  rw [contDiffAt_one_iff]
  refine ⟨coordinateJointDerivative i, timeStrip (1 / 2),
    (timeStrip_open _).mem_nhds hp, ?_, ?_⟩
  · intro q hq
    exact ((coordinateTimeDerivative_continuous i).continuousAt.continuousLinearMapCoprod
      (coverFlow_coordinate_fderiv_continuousAt_small i q hq)).continuousWithinAt
  · intro q hq
    exact (coverFlow_coordinate_hasStrictFDerivAt_joint_small i q hq).hasFDerivAt

theorem coverFlow_contDiffAt_joint_small (p : ℝ × Space) (hp : |p.1| < 1 / 2) :
    ContDiffAt ℝ 1 (fun q : ℝ × Space => coverFlow q.1 q.2) p :=
  contDiffAt_pi.mpr fun i => coverFlow_coordinate_contDiffAt_joint_small i p hp

/-- Joint C¹ regularity of the already constructed physical-time flow. -/
theorem coverFlow_contDiff_joint_one :
    ContDiff ℝ 1 (fun p : ℝ × Space => coverFlow p.1 p.2) := by
  rw [contDiff_iff_contDiffAt]
  intro p
  have hg : ContDiffAt ℝ 1 (fun q : ℝ × Space => (q.1 - p.1, coverFlow p.1 q.2)) p :=
    (contDiffAt_fst.sub contDiffAt_const).prodMk
      ((coverFlow_contDiff_one p.1).contDiffAt.comp p contDiffAt_snd)
  have h := (coverFlow_contDiffAt_joint_small (p.1 - p.1, coverFlow p.1 p.2) (by simp)).comp p
    (show ContDiffAt ℝ 1 (fun q : ℝ × Space => (q.1 - p.1, coverFlow p.1 q.2)) p from hg)
  convert! h using 1
  funext q
  simp only [Function.comp_apply]
  rw [← Flow.map_add, sub_add_cancel]

theorem coverFlow_fderiv_continuous_joint :
    Continuous (fun p : ℝ × Space => fderiv ℝ (coverFlow p.1) p.2) := by
  have hc : ContDiff ℝ 1 (Function.uncurry (fun p : ℝ × Space => coverFlow p.1)) :=
    coverFlow_contDiff_joint_one.comp ((contDiff_fst.fst).prodMk contDiff_snd)
  exact (hc.fderiv (n := 0) contDiff_snd (by simp)).continuous

/-- The joint derivative splits into the ODE velocity and the spatial
derivative of the flow. -/
theorem coverFlow_hasStrictFDerivAt_joint (p : ℝ × Space) :
    HasStrictFDerivAt (fun q : ℝ × Space => coverFlow q.1 q.2)
      ((ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow p.1 p.2))).coprod
        (fderiv ℝ (coverFlow p.1) p.2)) p := by
  apply hasStrictFDerivAt_uncurry_coprod
    (f := fun t x => coverFlow t x)
    (f₁ := fun t x => ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow t x)))
    (f₂ := fun t x => fderiv ℝ (coverFlow t) x)
    (Eventually.of_forall fun q => (coverFlow_hasDerivAt q.2 q.1).hasFDerivAt)
    (Eventually.of_forall fun q => (coverFlow_differentiable q.1 q.2).hasFDerivAt)
    ?_ coverFlow_fderiv_continuous_joint.continuousAt
  exact ((ContinuousLinearMap.toSpanSingletonCLE : Space ≃L[ℝ] (ℝ →L[ℝ] Space)).continuous.comp
    (field_continuous.comp (coverFlow.continuous continuous_fst continuous_snd))).continuousAt

end ABCFlow
