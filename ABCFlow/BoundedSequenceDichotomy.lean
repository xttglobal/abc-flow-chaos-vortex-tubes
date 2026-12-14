/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
import Mathlib.Analysis.Normed.Operator.NormedSpace
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic

/-! The bounded-sequence hyperbolic difference operator. Its inverse is a
genuine continuous linear equivalence, constructed from convergent Neumann
series. This is the linear analytic-implicit-function boundary for invariant
manifolds; no nonlinear manifold is assumed or concluded here. -/
set_option autoImplicit false
noncomputable section
open scoped BoundedContinuousFunction
namespace ABCFlow.BoundedSequenceDichotomy

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
abbrev Seq := ℕ →ᵇ E

def tail (x : Seq E) : Seq E :=
  x.compContinuous ⟨Nat.succ, continuous_of_discreteTopology⟩

def insert (a : E) (x : Seq E) : Seq E :=
  BoundedContinuousFunction.ofNormedAddCommGroupDiscrete
    (fun n => match n with | 0 => a | n+1 => x n) (max ‖a‖ ‖x‖) (by
      intro n
      cases n with
      | zero => exact le_max_left _ _
      | succ n => exact (x.norm_coe_le_norm n).trans (le_max_right _ _))

@[simp] theorem tail_apply (x : Seq E) (n : ℕ) : tail E x n = x (n+1) := rfl
@[simp] theorem insert_zero (a : E) (x : Seq E) : insert E a x 0 = a := rfl
@[simp] theorem insert_succ (a : E) (x : Seq E) (n : ℕ) : insert E a x (n+1) = x n := rfl

theorem tail_norm (x : Seq E) : ‖tail E x‖ ≤ ‖x‖ :=
  BoundedContinuousFunction.norm_compContinuous_le _ _

theorem insert_norm (a : E) (x : Seq E) : ‖insert E a x‖ ≤ max ‖a‖ ‖x‖ := by
  apply (BoundedContinuousFunction.norm_le (by positivity)).mpr
  intro n
  cases n with
  | zero => exact le_max_left _ _
  | succ n => exact (x.norm_coe_le_norm n).trans (le_max_right _ _)

def headTailLinear : Seq E ≃ₗ[ℝ] E × Seq E where
  toFun x := (x 0, tail E x)
  invFun p := insert E p.1 p.2
  left_inv x := by ext n; cases n <;> rfl
  right_inv p := by
    apply Prod.ext
    · rfl
    · ext n; rfl
  map_add' x y := by
    apply Prod.ext
    · rfl
    · ext n; rfl
  map_smul' c x := by
    apply Prod.ext
    · rfl
    · ext n; rfl

def headTail : Seq E ≃L[ℝ] E × Seq E :=
  (headTailLinear E).toContinuousLinearEquivOfBounds 1 1
    (fun x => by
      change max ‖x 0‖ ‖tail E x‖ ≤ 1 * ‖x‖
      rw [one_mul]
      exact max_le (x.norm_coe_le_norm 0) (tail_norm E x))
    (fun p => by
      change ‖insert E p.1 p.2‖ ≤ 1 * ‖p‖
      simpa only [one_mul, Prod.norm_def] using insert_norm E p.1 p.2)

def shiftLeft : Seq E →L[ℝ] Seq E :=
  LinearMap.mkContinuous
    { toFun := tail E
      map_add' := fun x y => by ext n; rfl
      map_smul' := fun c x => by ext n; rfl }
    1 (fun x => by
      change ‖tail E x‖ ≤ 1 * ‖x‖
      simpa only [one_mul] using tail_norm E x)

def shiftRight : Seq E →L[ℝ] Seq E :=
  LinearMap.mkContinuous
    { toFun := insert E 0
      map_add' := fun x y => by ext n; cases n <;> simp [insert]
      map_smul' := fun c x => by ext n; cases n <;> simp [insert] }
    1 (fun x => by
      change ‖insert E 0 x‖ ≤ 1 * ‖x‖
      simpa only [norm_zero, max_eq_right (norm_nonneg x), one_mul] using insert_norm E 0 x)

@[simp] theorem shiftLeft_apply (x : Seq E) (n : ℕ) : shiftLeft E x n = x (n+1) := rfl
@[simp] theorem shiftRight_zero (x : Seq E) : shiftRight E x 0 = 0 := rfl
@[simp] theorem shiftRight_succ (x : Seq E) (n : ℕ) : shiftRight E x (n+1) = x n := rfl

theorem shiftLeft_norm : ‖shiftLeft E‖ ≤ 1 := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
  intro x
  change ‖tail E x‖ ≤ 1 * ‖x‖
  simpa only [one_mul] using tail_norm E x

theorem shiftRight_norm : ‖shiftRight E‖ ≤ 1 := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
  intro x
  change ‖insert E 0 x‖ ≤ 1 * ‖x‖
  simpa only [norm_zero, max_eq_right (norm_nonneg x), one_mul] using insert_norm E 0 x

variable [CompleteSpace E]

def neumann (a : ℝ) (T : Seq E →L[ℝ] Seq E) (ha : |a| < 1) (hT : ‖T‖ ≤ 1) :
    Seq E ≃L[ℝ] Seq E :=
  ContinuousLinearEquiv.unitsEquiv ℝ (Seq E) (Units.oneSub (a • T) (by
    calc
      ‖a • T‖ = |a| * ‖T‖ := by rw [norm_smul, Real.norm_eq_abs]
      _ ≤ |a| * 1 := mul_le_mul_of_nonneg_left hT (abs_nonneg a)
      _ < 1 := by simpa only [mul_one] using ha))

theorem neumann_apply (a : ℝ) (T : Seq E →L[ℝ] Seq E) (ha : |a| < 1) (hT : ‖T‖ ≤ 1)
    (x : Seq E) : neumann E a T ha hT x = x - a • T x := rfl

def stable (a : ℝ) (ha : |a| < 1) : Seq E ≃L[ℝ] E × Seq E :=
  (neumann E a (shiftRight E) ha (shiftRight_norm E)).trans (headTail E)

theorem stable_head (a : ℝ) (ha : |a| < 1) (x : Seq E) : (stable E a ha x).1 = x 0 := by
  change (neumann E a (shiftRight E) ha (shiftRight_norm E) x) 0 = x 0
  rw [neumann_apply]
  simp

theorem stable_tail (a : ℝ) (ha : |a| < 1) (x : Seq E) (n : ℕ) :
    (stable E a ha x).2 n = x (n+1) - a • x n := by
  change (neumann E a (shiftRight E) ha (shiftRight_norm E) x) (n+1) = _
  rw [neumann_apply]
  rfl

theorem expanding_ne_zero (a : ℝ) (ha : 1 < |a|) : a ≠ 0 := by
  intro h
  norm_num [h] at ha

theorem inverse_contracts (a : ℝ) (ha : 1 < |a|) : |a⁻¹| < 1 := by
  rw [abs_inv]
  exact (inv_lt_one₀ (lt_trans zero_lt_one ha)).mpr ha

def unstable (a : ℝ) (ha : 1 < |a|) : Seq E ≃L[ℝ] Seq E :=
  (Units.mk0 (-a) (neg_ne_zero.mpr (expanding_ne_zero a ha))) •
    neumann E a⁻¹ (shiftLeft E) (inverse_contracts a ha) (shiftLeft_norm E)

theorem unstable_apply (a : ℝ) (ha : 1 < |a|) (x : Seq E) (n : ℕ) :
    unstable E a ha x n = x (n+1) - a • x n := by
  have hn := expanding_ne_zero a ha
  change (-a) • (neumann E a⁻¹ (shiftLeft E) (inverse_contracts a ha) (shiftLeft_norm E) x) n = _
  rw [neumann_apply]
  change (-a) • (x n - a⁻¹ • x (n+1)) = _
  simp [smul_sub, smul_smul, hn]
  abel

variable (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

def dichotomy (a b : ℝ) (ha : |a| < 1) (hb : 1 < |b|) :
    (Seq E × Seq F) ≃L[ℝ] ((E × Seq E) × Seq F) :=
  (stable E a ha).prodCongr (unstable F b hb)

theorem dichotomy_equations (a b : ℝ) (ha : |a| < 1) (hb : 1 < |b|)
    (x : Seq E × Seq F) :
    (dichotomy E F a b ha hb x).1.1 = x.1 0 ∧
    (∀ n, (dichotomy E F a b ha hb x).1.2 n = x.1 (n+1) - a • x.1 n) ∧
    (∀ n, (dichotomy E F a b ha hb x).2 n = x.2 (n+1) - b • x.2 n) :=
  ⟨stable_head E a ha x.1, stable_tail E a ha x.1, unstable_apply F b hb x.2⟩

theorem exists_unique_bounded_solution (a b : ℝ) (ha : |a| < 1) (hb : 1 < |b|)
    (ξ : E) (g : Seq E) (h : Seq F) :
    ∃! x : Seq E × Seq F, x.1 0 = ξ ∧
      (∀ n, x.1 (n+1) - a • x.1 n = g n) ∧
      (∀ n, x.2 (n+1) - b • x.2 n = h n) := by
  let L := dichotomy E F a b ha hb
  have equiv_condition (x : Seq E × Seq F) : L x = ((ξ,g),h) ↔
      x.1 0 = ξ ∧ (∀ n, x.1 (n+1) - a • x.1 n = g n) ∧
      (∀ n, x.2 (n+1) - b • x.2 n = h n) := by
    have he := dichotomy_equations E F a b ha hb x
    change (L x).1.1 = x.1 0 ∧
      (∀ n, (L x).1.2 n = x.1 (n+1) - a • x.1 n) ∧
      (∀ n, (L x).2 n = x.2 (n+1) - b • x.2 n) at he
    constructor
    · intro hx
      rw [hx] at he
      exact ⟨he.1.symm, fun n => (he.2.1 n).symm, fun n => (he.2.2 n).symm⟩
    · rintro ⟨h0, hg, hh⟩
      apply Prod.ext
      · apply Prod.ext
        · exact he.1.trans h0
        · ext n
          exact (he.2.1 n).trans (hg n)
      · ext n
        exact (he.2.2 n).trans (hh n)
  refine ⟨L.symm ((ξ,g),h), (equiv_condition _).mp (L.apply_symm_apply _), ?_⟩
  intro y hy
  apply L.injective
  rw [(equiv_condition y).mpr hy, L.apply_symm_apply]

end ABCFlow.BoundedSequenceDichotomy
