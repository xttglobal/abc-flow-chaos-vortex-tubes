/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A bounded continuous solution of the scalar equation needed to lift
contracting return directions through a variable return time. This module
does not assume or assert any ABC enclosure or physical hyperbolic splitting.
-/

set_option autoImplicit false
namespace ABCFlow.ContractingCohomology
noncomputable section
open scoped BoundedContinuousFunction

variable {X : Type*} [TopologicalSpace X]

def transform (T : C(X, X)) (a b f : X →ᵇ ℝ) : X →ᵇ ℝ :=
  b + a * f.compContinuous T

theorem transform_contracting (T : C(X, X)) (a b : X →ᵇ ℝ)
    {q : NNReal} (hq : q < 1) (ha : ∀ x, |a x| ≤ q) :
    ContractingWith q (transform T a b) := by
  refine ⟨hq, LipschitzWith.of_dist_le_mul fun f g => ?_⟩
  apply (BoundedContinuousFunction.dist_le (mul_nonneg q.coe_nonneg dist_nonneg)).mpr
  intro x
  change |(b x + a x * f (T x)) - (b x + a x * g (T x))| ≤ (q : ℝ) * dist f g
  rw [show (b x + a x * f (T x)) - (b x + a x * g (T x)) =
    a x * (f (T x) - g (T x)) by ring, abs_mul]
  exact mul_le_mul (ha x)
    (by simpa only [Real.dist_eq] using BoundedContinuousFunction.dist_coe_le_dist (f := f) (g := g) (T x))
    (abs_nonneg _) q.coe_nonneg

/-- Existence and uniqueness hold on any topological base; boundedness is
part of the function space, not an unstated compactness assumption. -/
theorem exists_unique_solution (T : C(X, X)) (a b : X →ᵇ ℝ)
    {q : NNReal} (hq : q < 1) (ha : ∀ x, |a x| ≤ q) :
    ∃! f : X →ᵇ ℝ, ∀ x, f x = b x + a x * f (T x) := by
  let hc := transform_contracting T a b hq ha
  let f := hc.fixedPoint (transform T a b)
  refine ⟨f, ?_, ?_⟩
  · intro x
    exact (congrArg (fun g : X →ᵇ ℝ => g x) hc.fixedPoint_isFixedPt).symm
  · intro g hg
    apply hc.fixedPoint_unique
    ext x
    exact (hg x).symm

theorem solution_norm_bound (T : C(X, X)) (a b f : X →ᵇ ℝ)
    {q : NNReal} (hq : q < 1) (ha : ∀ x, |a x| ≤ q)
    (hf : ∀ x, f x = b x + a x * f (T x)) :
    ‖f‖ ≤ ‖b‖ / (1 - (q : ℝ)) := by
  have hq' : (q : ℝ) < 1 := hq
  have hn : ‖f‖ ≤ ‖b‖ + (q : ℝ) * ‖f‖ := by
    apply (BoundedContinuousFunction.norm_le (by positivity)).mpr
    intro x
    rw [hf x]
    calc
      ‖b x + a x * f (T x)‖ ≤ ‖b x‖ + ‖a x * f (T x)‖ := norm_add_le _ _
      _ = ‖b x‖ + |a x| * ‖f (T x)‖ := by rw [norm_mul, Real.norm_eq_abs (a x)]
      _ ≤ ‖b‖ + (q : ℝ) * ‖f‖ := add_le_add (b.norm_coe_le_norm x)
        (mul_le_mul (ha x) (f.norm_coe_le_norm (T x)) (norm_nonneg _) q.coe_nonneg)
  rw [le_div_iff₀ (sub_pos.mpr hq')]
  nlinarith

/-- The unique height correction makes a triangular transport invariant.
For a Poincare map, b is the return-time derivative in the chosen direction. -/
theorem corrected_direction_invariant
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (T : X → X) (A : X → E →L[ℝ] E) (J F : X → E) (a b f : X → ℝ)
    (hJ : ∀ x, A x (J x) = a x • J (T x) - b x • F (T x))
    (hF : ∀ x, A x (F x) = F (T x))
    (hf : ∀ x, f x = b x + a x * f (T x)) (x : X) :
    A x (J x + f x • F x) = a x • (J (T x) + f (T x) • F (T x)) := by
  calc
    A x (J x + f x • F x) = a x • J (T x) + (f x - b x) • F (T x) := by
      rw [map_add, map_smul, hJ, hF, sub_smul]
      abel
    _ = a x • (J (T x) + f (T x) • F (T x)) := by
      rw [show f x - b x = a x * f (T x) by linarith [hf x], smul_add, mul_smul]

def multiplier (T : X → X) (a : X → ℝ) : ℕ → X → ℝ
  | 0, _ => 1
  | n + 1, x => a x * multiplier T a n (T x)

theorem multiplier_bound (T : X → X) (a : X → ℝ) {q : ℝ}
    (hq : 0 ≤ q) (ha : ∀ x, |a x| ≤ q) (n : ℕ) (x : X) :
    |multiplier T a n x| ≤ q ^ n := by
  induction n generalizing x with
  | zero => simp [multiplier]
  | succ n ih =>
    simpa only [multiplier, abs_mul, pow_succ, mul_comm] using
      mul_le_mul (ha x) (ih (T x)) (abs_nonneg _) hq

def transport {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (T : X → X) (A : X → E →L[ℝ] E) : ℕ → X → E → E
  | 0, _, v => v
  | n + 1, x, v => transport T A n (T x) (A x v)

theorem transport_invariant_direction
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (T : X → X) (A : X → E →L[ℝ] E) (L : X → E) (a : X → ℝ)
    (hL : ∀ x, A x (L x) = a x • L (T x)) (n : ℕ) (x : X) (r : ℝ) :
    transport T A n x (r • L x) = (r * multiplier T a n x) • L (T^[n] x) := by
  induction n generalizing x r with
  | zero => simp [transport, multiplier]
  | succ n ih =>
    rw [transport, map_smul, hL, smul_smul, ih]
    simp only [multiplier, Function.iterate_succ_apply, mul_assoc]

/-- A uniform bound on the lifted vector field gives the expected geometric
estimate, with an explicit prefactor. Physical-time conversion is separate. -/
theorem transport_norm_bound
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (T : X → X) (A : X → E →L[ℝ] E) (L : X → E) (a : X → ℝ)
    (hL : ∀ x, A x (L x) = a x • L (T x)) {q M : ℝ}
    (hq : 0 ≤ q) (ha : ∀ x, |a x| ≤ q) (hM : ∀ x, ‖L x‖ ≤ M)
    (n : ℕ) (x : X) (r : ℝ) :
    ‖transport T A n x (r • L x)‖ ≤ |r| * q ^ n * M := by
  rw [transport_invariant_direction T A L a hL, norm_smul, Real.norm_eq_abs, abs_mul]
  exact mul_le_mul
    (mul_le_mul_of_nonneg_left (multiplier_bound T a hq ha n x) (abs_nonneg r))
    (hM _) (norm_nonneg _) (mul_nonneg (abs_nonneg r) (pow_nonneg hq n))

end
end ABCFlow.ContractingCohomology

