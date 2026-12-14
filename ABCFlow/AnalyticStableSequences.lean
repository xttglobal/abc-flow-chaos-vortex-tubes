/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BoundedSequenceDichotomy
import ABCFlow.AnalyticBoundedSequences
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv

/-! Analytic parameterization of small bounded forward trajectories near a
split hyperbolic fixed point. The nonlinear sequence map is derived from the
actual analytic germ. Local invariance and convergence are subsequent steps. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology BoundedContinuousFunction
namespace ABCFlow.AnalyticStableSequences
open BoundedSequenceDichotomy

variable (E F : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

abbrev Paths := Seq E × Seq F
abbrev Data := (E × Seq E) × Seq F

def pairValue (x : Paths E F) : Seq (E × F) :=
  BoundedContinuousFunction.ofNormedAddCommGroupDiscrete
    (fun n => (x.1 n, x.2 n)) ‖x‖ (by
      intro n
      exact max_le_max (x.1.norm_coe_le_norm n) (x.2.norm_coe_le_norm n))

def pair : Paths E F →L[ℝ] Seq (E × F) :=
  LinearMap.mkContinuous
    { toFun := pairValue E F
      map_add' := fun x y => by ext n <;> rfl
      map_smul' := fun c x => by ext n <;> rfl }
    1 (fun x => by
      change ‖pairValue E F x‖ ≤ 1 * ‖x‖
      rw [one_mul]
      apply (BoundedContinuousFunction.norm_le (norm_nonneg x)).mpr
      intro n
      exact max_le_max (x.1.norm_coe_le_norm n) (x.2.norm_coe_le_norm n))

def unpair : Seq (E × F) →L[ℝ] Paths E F :=
  ((ContinuousLinearMap.fst ℝ E F).compLeftContinuousBounded ℕ).prod
    ((ContinuousLinearMap.snd ℝ E F).compLeftContinuousBounded ℕ)

@[simp] theorem pair_apply (x : Paths E F) (n : ℕ) : pair E F x n = (x.1 n,x.2 n) := rfl
@[simp] theorem unpair_fst (x : Seq (E × F)) (n : ℕ) : (unpair E F x).1 n = (x n).1 := rfl
@[simp] theorem unpair_snd (x : Seq (E × F)) (n : ℕ) : (unpair E F x).2 n = (x n).2 := rfl

def head : Seq E →L[ℝ] E :=
  (ContinuousLinearMap.fst ℝ E (Seq E)).comp (headTail E).toContinuousLinearMap

def base : Paths E F →L[ℝ] Data E F :=
  (((head E).comp (ContinuousLinearMap.fst ℝ (Seq E) (Seq F))).prod
    ((shiftLeft E).comp (ContinuousLinearMap.fst ℝ (Seq E) (Seq F)))).prod
    ((shiftLeft F).comp (ContinuousLinearMap.snd ℝ (Seq E) (Seq F)))

def forcing : Paths E F →L[ℝ] Data E F :=
  ((0 : Paths E F →L[ℝ] E).prod (ContinuousLinearMap.fst ℝ (Seq E) (Seq F))).prod
    (ContinuousLinearMap.snd ℝ (Seq E) (Seq F))

def diagonal (a b : ℝ) : E × F →L[ℝ] E × F :=
  (a • ContinuousLinearMap.fst ℝ E F).prod (b • ContinuousLinearMap.snd ℝ E F)

def parameterData : E →L[ℝ] Data E F :=
  ((ContinuousLinearMap.id ℝ E).prod (0 : E →L[ℝ] Seq E)).prod (0 : E →L[ℝ] Seq F)

def residual (N : Seq (E × F) → Seq (E × F)) (x : Paths E F) : Data E F :=
  base E F x - forcing E F (unpair E F (N (pair E F x)))

theorem residual_derivative (a b : ℝ) (ha : |a| < 1) (hb : 1 < |b|) :
    base E F - (forcing E F).comp ((unpair E F).comp
      (((diagonal E F a b).compLeftContinuousBounded ℕ).comp (pair E F))) =
        (dichotomy E F a b ha hb).toContinuousLinearMap := by
  apply ContinuousLinearMap.ext
  intro x
  apply Prod.ext
  · apply Prod.ext
    · change x.1 0 - 0 = (stable E a ha x.1).1
      simpa only [sub_zero] using (stable_head E a ha x.1).symm
    · ext n
      exact (stable_tail E a ha x.1 n).symm
  · ext n
    exact (unstable_apply F b hb x.2 n).symm

def Solves (f : E × F → E × F) (x : Paths E F) : Prop :=
  ∀ n, (x.1 (n+1), x.2 (n+1)) = f (x.1 n,x.2 n)

theorem residual_equations {N : Seq (E × F) → Seq (E × F)}
    {f : E × F → E × F} {x : Paths E F} {ξ : E}
    (hN : ∀ n, N (pair E F x) n = f (x.1 n,x.2 n)) :
    residual E F N x = parameterData E F ξ ↔ x.1 0 = ξ ∧ Solves E F f x := by
  constructor
  · intro h
    have h0 := congrArg (fun p : Data E F => p.1.1) h
    have hs (n : ℕ) := congrArg (fun p : Data E F => p.1.2 n) h
    have hu (n : ℕ) := congrArg (fun p : Data E F => p.2 n) h
    refine ⟨?_, fun n => ?_⟩
    · change x.1 0 - 0 = ξ at h0
      simpa only [sub_zero] using h0
    · apply Prod.ext
      · have hn := hs n
        change x.1 (n+1) - (N (pair E F x) n).1 = 0 at hn
        rw [hN n] at hn
        exact sub_eq_zero.mp hn
      · have hn := hu n
        change x.2 (n+1) - (N (pair E F x) n).2 = 0 at hn
        rw [hN n] at hn
        exact sub_eq_zero.mp hn
  · rintro ⟨h0, hx⟩
    apply Prod.ext
    · apply Prod.ext
      · change x.1 0 - 0 = ξ
        simpa using h0
      · ext n
        change x.1 (n+1) - (N (pair E F x) n).1 = 0
        rw [hN n]
        exact sub_eq_zero.mpr (congrArg Prod.fst (hx n))
    · ext n
      change x.2 (n+1) - (N (pair E F x) n).2 = 0
      rw [hN n]
      exact sub_eq_zero.mpr (congrArg Prod.snd (hx n))

/-- The chart gives actual bounded forward trajectories, is analytic in their
stable initial coordinate, and locally captures every small bounded trajectory. -/
theorem exists_analytic_sequence_chart {f : E × F → E × F} (a b : ℝ)
    (ha : |a| < 1) (hb : 1 < |b|) (hf : AnalyticAt ℝ f 0) (h0 : f 0 = 0)
    (hd : HasFDerivAt f (diagonal E F a b) 0) :
    ∃ X : E → Paths E F, AnalyticAt ℝ X 0 ∧ X 0 = 0 ∧
      HasFDerivAt X ((dichotomy E F a b ha hb).symm.toContinuousLinearMap.comp
        (parameterData E F)) 0 ∧
      (∀ᶠ ξ in 𝓝 0, (X ξ).1 0 = ξ ∧ Solves E F f (X ξ)) ∧
      (∀ᶠ x in 𝓝 (0 : Paths E F), Solves E F f x → x = X (x.1 0)) := by
  obtain ⟨N,r,hr,hNa,hNm,hNd⟩ := AnalyticBoundedSequences.exists_analytic_lift hf
  rw [hd.fderiv] at hNd
  have hNz : N 0 = 0 := by
    apply BoundedContinuousFunction.ext
    intro n
    have h := hNm 0 (by simpa using hr) n
    simpa [h0] using h
  let R := residual E F N
  let L := dichotomy E F a b ha hb
  have hR0 : R 0 = 0 := by simp [R, residual, hNz]
  have hRa : AnalyticAt ℝ R 0 :=
    by
      convert!
        ((base E F).analyticAt 0).sub (((forcing E F).analyticAt _).comp
          (((unpair E F).analyticAt _).comp
            (hNa.comp_of_eq ((pair E F).analyticAt 0) (map_zero _)))) using 1
  have hRd : HasFDerivAt R L.toContinuousLinearMap 0 := by
    have hh := (base E F).hasFDerivAt.sub ((forcing E F).hasFDerivAt.comp 0
      ((unpair E F).hasFDerivAt.comp 0 (hNd.comp 0 (pair E F).hasFDerivAt)))
    convert! hh using 1
    exact (residual_derivative E F a b ha hb).symm
  have hs : HasStrictFDerivAt R L.toContinuousLinearMap 0 := by
    simpa only [hRd.fderiv] using hRa.hasStrictFDerivAt
  let inv := hs.localInverse R L 0
  have hInv0 : inv 0 = 0 := by simpa only [hR0] using hs.localInverse_apply_image
  have hInva : AnalyticAt ℝ inv 0 := by
    have hh := (hs.toOpenPartialHomeomorph R).analyticAt_symm'
      hs.mem_toOpenPartialHomeomorph_source hRa hRd.fderiv
    simpa only [inv, HasStrictFDerivAt.localInverse_def,
      HasStrictFDerivAt.toOpenPartialHomeomorph_coe, hR0] using hh
  let X := fun ξ => inv (parameterData E F ξ)
  have hXa : AnalyticAt ℝ X 0 := by
    exact hInva.comp_of_eq ((parameterData E F).analyticAt 0) (map_zero _)
  have hX0 : X 0 = 0 := by simp only [X, ContinuousLinearMap.map_zero, hInv0]
  have hXd : HasFDerivAt X (L.symm.toContinuousLinearMap.comp (parameterData E F)) 0 := by
    have hi : HasFDerivAt inv L.symm.toContinuousLinearMap 0 := by
      simpa only [hR0] using hs.to_localInverse.hasFDerivAt
    have hi' : HasFDerivAt inv L.symm.toContinuousLinearMap (parameterData E F 0) :=
      by simpa only [map_zero] using hi
    exact hi'.comp 0 (parameterData E F).hasFDerivAt
  have hmatch : ∀ᶠ x in 𝓝 (0 : Paths E F),
      ∀ n, N (pair E F x) n = f (x.1 n,x.2 n) := by
    have hp : ∀ᶠ x in 𝓝 (0 : Paths E F), pair E F x ∈ Metric.eball 0 r :=
      by
        have ht : Tendsto (pair E F) (𝓝 0) (𝓝 0) :=
          by simpa only [ContinuousAt, map_zero] using (pair E F).continuous.continuousAt (x := 0)
        exact ht (Metric.eball_mem_nhds _ hr)
    exact hp.mono fun x hx n => hNm _ hx n
  refine ⟨X, hXa, hX0, hXd, ?_, ?_⟩
  · have hi : ∀ᶠ y in 𝓝 (0 : Data E F), R (inv y) = y := by
      simpa only [hR0] using hs.eventually_right_inverse
    have hpi : ∀ᶠ ξ in 𝓝 (0 : E), R (X ξ) = parameterData E F ξ :=
      by
        have ht : Tendsto (parameterData E F) (𝓝 0) (𝓝 0) :=
          by simpa only [ContinuousAt, map_zero] using (parameterData E F).continuous.continuousAt (x := 0)
        exact ht hi
    have hm : ∀ᶠ ξ in 𝓝 (0 : E), ∀ n, N (pair E F (X ξ)) n =
        f ((X ξ).1 n,(X ξ).2 n) := by
      exact (show Tendsto X (𝓝 0) (𝓝 0) by simpa only [ContinuousAt, hX0] using hXa.continuousAt) hmatch
    filter_upwards [hpi,hm] with ξ hi hm
    exact (residual_equations E F hm).mp hi
  · have hi := hs.eventually_left_inverse
    filter_upwards [hi,hmatch] with x hi hm hx
    have he := (residual_equations E F hm).mpr ⟨rfl,hx⟩
    exact (show inv (R x) = x from hi).symm.trans (congrArg inv he)

end ABCFlow.AnalyticStableSequences
