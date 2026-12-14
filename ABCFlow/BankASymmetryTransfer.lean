/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankASymmetryArcs
import ABCFlow.BankAEuclideanAngle
import ABCFlow.BankABasinSaturation

/-! Exact signed-permutation transport of the actual saddle manifolds.
The ambient ODE norm remains the sup norm; Euclidean angles use an explicit
L2 linear isometry of the very same coordinate transformation. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankASymmetryTransfer
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAChartNormals

def generator (b : Bool) : Space →L[ℝ] Space :=
  if b then ContinuousLinearMap.pi ![ContinuousLinearMap.proj 2,
    ContinuousLinearMap.proj 1, -ContinuousLinearMap.proj 0]
  else ContinuousLinearMap.pi ![ContinuousLinearMap.proj 2,
    ContinuousLinearMap.proj 0, ContinuousLinearMap.proj 1]

def linearWord : List Bool → Space →L[ℝ] Space
  | [] => ContinuousLinearMap.id ℝ Space
  | b :: w => (generator b).comp (linearWord w)

theorem generator_surjective (b : Bool) : Function.Surjective (generator b) := by
  intro x
  cases b
  · refine ⟨![x 1,x 2,x 0], ?_⟩
    ext i; fin_cases i <;> simp [generator]
  · refine ⟨![-x 2,x 1,x 0], ?_⟩
    ext i; fin_cases i <;> simp [generator]

theorem linearWord_surjective (w : List Bool) : Function.Surjective (linearWord w) := by
  induction w with
  | nil => exact Function.surjective_id
  | cons b w ih => exact (generator_surjective b).comp ih

def linearEquiv (w : List Bool) : Space ≃L[ℝ] Space :=
  (LinearEquiv.ofBijective (linearWord w).toLinearMap
    ⟨LinearMap.injective_iff_surjective.mpr (linearWord_surjective w),
      linearWord_surjective w⟩).toContinuousLinearEquiv

theorem word_affine (w : List Bool) (x : Space) :
    word w x = linearWord w x + word w 0 := by
  induction w with
  | nil => simp [word,linearWord]
  | cons b w ih =>
    cases b <;> ext i <;> fin_cases i <;>
      simp [word,linearWord,generator,rotate,turn,ih] <;> ring

theorem linearWord_pair (w : List Bool) (x y : Space) :
    normalPair (linearWord w x) (linearWord w y) = normalPair x y := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    have hg (u v : Space) : normalPair (generator b u) (generator b v) = normalPair u v := by
      cases b <;> simp [normalPair,generator,Fin.sum_univ_succ] <;> ring
    change normalPair (generator b (linearWord w x)) (generator b (linearWord w y)) = _
    rw [hg,ih]

def euclideanLinear (w : List Bool) : EuclideanSpace ℝ (Fin 3) →ₗ[ℝ] EuclideanSpace ℝ (Fin 3) where
  toFun x := WithLp.toLp 2 (linearWord w (WithLp.ofLp x))
  map_add' x y := by ext i; simp
  map_smul' a x := by ext i; simp

theorem euclideanLinear_inner (w : List Bool) (x y : EuclideanSpace ℝ (Fin 3)) :
    inner ℝ (euclideanLinear w x) (euclideanLinear w y) = inner ℝ x y := by
  simpa [euclideanLinear,PiLp.inner_apply,normalPair,mul_comm] using
    linearWord_pair w (WithLp.ofLp x) (WithLp.ofLp y)

def euclideanIsometry (w : List Bool) : EuclideanSpace ℝ (Fin 3) →ₗᵢ[ℝ] EuclideanSpace ℝ (Fin 3) :=
  (euclideanLinear w).isometryOfInner (euclideanLinear_inner w)

def lift (j : Fin 12) : Space ≃ₜ Space :=
  (linearEquiv (words j)).toHomeomorph.trans
    (Homeomorph.addRight (word (words j) 0 - deck (translations j)))

theorem lift_eq (j : Fin 12) (x : Space) :
    lift j x = word (words j) x - deck (translations j) := by
  change linearWord (words j) x + (word (words j) 0 - deck (translations j)) = _
  rw [word_affine (words j) x]
  abel

theorem lift_arc (j : Fin 12) (s : ℝ) : lift j (arc s) = line j s := by
  rw [lift_eq,word_arc,add_sub_cancel_right]

theorem lift_flow (j : Fin 12) (x : Space) (t : ℝ) :
    lift j (coverFlow t x) = coverFlow t (lift j x) := by
  rw [lift_eq,lift_eq,word_coverFlow]
  have h := coverFlow_deck (word (words j) x - deck (translations j)) (translations j) t
  rw [sub_add_cancel] at h
  exact sub_eq_iff_eq_add.mpr h

theorem lift_hasFDerivAt (j : Fin 12) (x : Space) :
    HasFDerivAt (lift j) (linearWord (words j)) x := by
  change HasFDerivAt (fun x => linearWord (words j) x +
    (word (words j) 0 - deck (translations j))) _ x
  exact (linearWord (words j)).hasFDerivAt.add_const _

theorem lift_analyticAt (j : Fin 12) (x : Space) : AnalyticAt ℝ (lift j) x :=
  ((linearWord (words j)).analyticAt x).add analyticAt_const

theorem lift_basin_iff (j : Fin 12) (alpha : Bool) (x : Space) :
    Tendsto (fun t => coverFlow t (lift j x)) (basinFilter alpha)
      (𝓝 (lift j (equilibrium alpha))) ↔
    Tendsto (fun t => coverFlow t x) (basinFilter alpha) (𝓝 (equilibrium alpha)) := by
  constructor
  · intro hx
    have h := (lift j).symm.continuous.continuousAt.tendsto.comp hx
    simpa only [Function.comp_def,← lift_flow,Homeomorph.symm_apply_apply] using h
  · intro hx
    have h := (lift j).continuous.continuousAt.tendsto.comp hx
    simpa only [Function.comp_def,lift_flow] using h

def transportedChart (j : Fin 12) (alpha : Bool) (t : ℝ) (u : Plane) : Space :=
  lift j (flowedChart alpha t u)

theorem transported_basin_iff (j : Fin 12) (alpha : Bool) (x : Space) :
    Tendsto (fun t => coverFlow t x) (basinFilter alpha)
      (𝓝 (lift j (equilibrium alpha))) ↔
    ∃ (n : ℕ) (u : Plane), ‖u‖ < (data alpha).radius ∧
      x = transportedChart j alpha (-((n : ℝ)*time alpha)) u := by
  have hb := lift_basin_iff j alpha ((lift j).symm x)
  rw [(lift j).apply_symm_apply] at hb
  rw [hb, BankABasinSaturation.basin_iff_saturation]
  constructor
  · rintro ⟨n,u,hu,hx⟩
    refine ⟨n,u,hu,?_⟩
    simpa only [transportedChart,flowedChart,Homeomorph.apply_symm_apply] using congrArg (lift j) hx
  · rintro ⟨n,u,hu,hx⟩
    refine ⟨n,u,hu,(lift j).injective ?_⟩
    simpa only [transportedChart,flowedChart,Homeomorph.apply_symm_apply] using hx

theorem transportedChart_analyticAt (j : Fin 12) (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : AnalyticAt ℝ (flowedChart alpha t) u) :
    AnalyticAt ℝ (transportedChart j alpha t) u := (lift_analyticAt j _).comp hu

theorem transportedChart_derivative (j : Fin 12) (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : DifferentiableAt ℝ (flowedChart alpha t) u) :
    fderiv ℝ (transportedChart j alpha t) u =
      (linearWord (words j)).comp (fderiv ℝ (flowedChart alpha t) u) :=
  ((lift_hasFDerivAt j _).comp u hu.hasFDerivAt).fderiv

theorem map_normalPlane (w : List Bool) (n : Space) :
    Submodule.map (linearWord w).toLinearMap (normalPlane n) = normalPlane (linearWord w n) := by
  ext v
  constructor
  · rintro ⟨u,hu,rfl⟩
    change normalPair (linearWord w n) (linearWord w u) = 0
    rw [linearWord_pair]
    exact hu
  · intro hv
    obtain ⟨u,rfl⟩ := linearWord_surjective w v
    refine ⟨u,?_,rfl⟩
    change normalPair n u = 0
    change normalPair (linearWord w n) (linearWord w u) = 0 at hv
    rwa [linearWord_pair] at hv

end ABCFlow.BankASymmetryTransfer
