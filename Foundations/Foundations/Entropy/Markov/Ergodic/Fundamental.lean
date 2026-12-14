/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Finite
import Foundations.Optimization.Stationary
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! # The actual finite Markov fundamental matrix

Walters, *An Introduction to Ergodic Theory*, finite Markov shifts.
Irreducibility makes `1-P+Π` invertible without an aperiodicity hypothesis.
-/
noncomputable section
open scoped BigOperators
open Matrix
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

/-- The actual numerical transition viewed in the matrix API. -/
def transitionMatrix (D : Data I) : Matrix I I ℝ := Matrix.of D.P

/-- The stationary rank-one matrix has the actual stationary row at every index. -/
def stationaryProjection (D : Data I) : Matrix I I ℝ := fun _ j => D.pi j

/-- The fundamental matrix uses the genuine matrix identity. -/
def fundamentalMatrix (D : Data I) : Matrix I I ℝ := 1 - transitionMatrix D + stationaryProjection D

theorem transition_one (D : Data I) : (transitionMatrix D) *ᵥ (fun _ => 1) = (fun _ => 1) := by
  ext i
  simpa [transitionMatrix, Matrix.mulVec, dotProduct] using D.hrow i

theorem stationary_left (D : Data I) : D.pi ᵥ* transitionMatrix D = D.pi := by
  ext j
  exact D.hstat j

theorem projection_mulVec (D : Data I) (x : I → ℝ) :
    stationaryProjection D *ᵥ x = (D.pi ⬝ᵥ x) • (fun _ => 1) := by
  ext i
  simp [stationaryProjection, Matrix.mulVec, dotProduct]

theorem stationary_projection (D : Data I) : D.pi ᵥ* stationaryProjection D = D.pi := by
  ext j
  simp only [Matrix.vecMul, dotProduct, stationaryProjection, ← Finset.sum_mul, D.hmass, one_mul]

theorem stationary_fundamental (D : Data I) : D.pi ᵥ* fundamentalMatrix D = D.pi := by
  rw [fundamentalMatrix, Matrix.vecMul_add, Matrix.vecMul_sub, Matrix.vecMul_one,
    stationary_left, stationary_projection]
  simp

/-- An irreducible chain has no nonzero vector in the actual fundamental kernel. -/
theorem fundamental_kernel (D : Data I) (hP : Matrix.IsIrreducible (transitionMatrix D))
    (x : I → ℝ) (hx : fundamentalMatrix D *ᵥ x = 0) : x = 0 := by
  have hz : D.pi ⬝ᵥ x = 0 := by
    have h := congrArg (fun y => D.pi ⬝ᵥ y) hx
    simpa only [dotProduct_mulVec, stationary_fundamental, dotProduct_zero] using h
  have hf : (transitionMatrix D) *ᵥ x = x := by
    rw [fundamentalMatrix, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.one_mulVec,
      projection_mulVec, hz, zero_smul, add_zero] at hx
    exact (sub_eq_zero.mp hx).symm
  obtain ⟨c, hc⟩ := Foundations.Optimization.fixed_eq_smul_of_irreducible
    (transitionMatrix D) hP (fun _ => 1) x (fun _ => by norm_num) (transition_one D) hf
  have hcz : c = 0 := by
    simpa [hc, dotProduct, ← Finset.sum_mul, D.hmass] using hz
  simp [hc, hcz]

/-- The inverse is obtained from actual injectivity in finite dimension. -/
theorem fundamental_isUnit (D : Data I) (hP : Matrix.IsIrreducible (transitionMatrix D)) :
    IsUnit (fundamentalMatrix D) := by
  apply Matrix.mulVec_injective_iff_isUnit.mp
  intro x y h
  apply sub_eq_zero.mp
  apply fundamental_kernel D hP
  rw [Matrix.mulVec_sub, h, sub_self]

end Foundations.Entropy.Markov.Ergodic
