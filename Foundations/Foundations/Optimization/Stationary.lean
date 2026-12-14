/-
Copyright (c) 2026 Mike Arpaia. All rights reserved.
Released under the MIT license; see LICENSE-CRNT in this directory.

The Cesàro existence and minimum-ratio arguments derive from
CRNT/LinearAlgebra/PerronFrobenius.lean at
99137993e729c8add247388718a22a0e0f393dab.
-/
import Mathlib.LinearAlgebra.Matrix.Stochastic
import Mathlib.LinearAlgebra.Matrix.Irreducible.Defs
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.Sequences
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecificLimits.Basic

/-! # Normalized stationary vectors

Finite stationary existence, including reducible matrices, and irreducible
positivity and uniqueness. Reference: Seneta, *Non-negative Matrices and
Markov Chains*, second edition, Theorem 4.1. Irreducibility uses the canonical
positive-length matrix-path convention. No power convergence is asserted.
-/

namespace Foundations.Optimization
open scoped BigOperators
open Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

open Filter Topology in
/-- A finite nonempty column-stochastic matrix has a normalized stationary vector.
The compact-simplex Cesàro argument also covers reducible matrices. -/
theorem exists_stationary_col (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.colStochastic ℝ ι) :
    ∃ π : ι → ℝ, π ∈ stdSimplex ℝ ι ∧ P *ᵥ π = π := by
  classical
  -- `x ↦ P x` is continuous and preserves the standard simplex.
  have hcont : Continuous (fun x : ι → ℝ => P.mulVec x) :=
    (Matrix.mulVecLin P).continuous_of_finiteDimensional.congr fun x =>
      Matrix.mulVecLin_apply P x
  have hmap : ∀ x ∈ stdSimplex ℝ ι, P *ᵥ x ∈ stdSimplex ℝ ι := by
    rintro x ⟨hx0, hx1⟩
    exact ⟨Matrix.nonneg_mulVec_of_mem_colStochastic hP hx0,
      (Matrix.sum_mulVec_of_mem_colStochastic hP).trans hx1⟩
  -- the orbit `x k = Pᵏ x₀` from the uniform distribution, and its time-averages `c n`.
  let x₀ : ι → ℝ := fun _ => (Fintype.card ι : ℝ)⁻¹
  have hx₀ : x₀ ∈ stdSimplex ℝ ι := by
    refine ⟨fun i => by positivity, ?_⟩
    show ∑ _i : ι, (Fintype.card ι : ℝ)⁻¹ = 1
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
      mul_inv_cancel₀ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)]
  let x : ℕ → (ι → ℝ) := fun k => Nat.rec x₀ (fun _ y => P.mulVec y) k
  have hx_succ : ∀ k, x (k + 1) = P.mulVec (x k) := fun _ => rfl
  have hx_mem : ∀ k, x k ∈ stdSimplex ℝ ι := by
    intro k
    induction k with
    | zero => exact hx₀
    | succ k ih => rw [hx_succ]; exact hmap _ ih
  have hxge : ∀ k i, 0 ≤ x k i := fun k i => (hx_mem k).1 i
  have hxle : ∀ k i, x k i ≤ 1 := fun k i =>
    (Finset.single_le_sum (fun j _ => hxge k j) (Finset.mem_univ i)).trans_eq (hx_mem k).2
  let c : ℕ → (ι → ℝ) := fun n => ∑ k ∈ Finset.range (n + 1), ((n : ℝ) + 1)⁻¹ • x k
  have hc_mem : ∀ n, c n ∈ stdSimplex ℝ ι := by
    intro n
    have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    refine (convex_stdSimplex ℝ ι).sum_mem (fun k _ => by positivity) ?_ (fun k _ => hx_mem k)
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_add, Nat.cast_one,
      mul_inv_cancel₀ hpos.ne']
  -- averaging kills `P x - x`: `P (c n) - c n = (n+1)⁻¹ • (x (n+1) - x 0)`.
  have hmulVec_c : ∀ n, P.mulVec (c n)
      = ∑ k ∈ Finset.range (n + 1), ((n : ℝ) + 1)⁻¹ • x (k + 1) := by
    intro n
    rw [show P.mulVec (c n) = Matrix.mulVecLin P (c n) from (Matrix.mulVecLin_apply P (c n)).symm]
    show Matrix.mulVecLin P (∑ k ∈ Finset.range (n + 1), ((n : ℝ) + 1)⁻¹ • x k) = _
    rw [map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_smul, Matrix.mulVecLin_apply, ← hx_succ k]
  have htele : ∀ n, (∑ k ∈ Finset.range (n + 1), x (k + 1)) - ∑ k ∈ Finset.range (n + 1), x k
      = x (n + 1) - x 0 := by
    intro n
    rw [Finset.sum_range_succ (fun k => x (k + 1)) n, Finset.sum_range_succ' x n]
    abel
  have htel : ∀ n, P.mulVec (c n) - c n = ((n : ℝ) + 1)⁻¹ • (x (n + 1) - x 0) := by
    intro n
    have hc_eq : c n = ((n : ℝ) + 1)⁻¹ • ∑ k ∈ Finset.range (n + 1), x k := by
      show (∑ k ∈ Finset.range (n + 1), ((n : ℝ) + 1)⁻¹ • x k) = _
      rw [Finset.smul_sum]
    have hPc_eq : P.mulVec (c n) = ((n : ℝ) + 1)⁻¹ • ∑ k ∈ Finset.range (n + 1), x (k + 1) := by
      rw [hmulVec_c, Finset.smul_sum]
    rw [hPc_eq, hc_eq, ← smul_sub, htele n]
  -- hence `P (c n) - c n → 0`, coordinatewise.
  have hto0 : Tendsto (fun n => P.mulVec (c n) - c n) atTop (𝓝 0) := by
    rw [tendsto_pi_nhds]
    intro i
    simp only [htel]
    simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.zero_apply]
    refine squeeze_zero_norm (fun n => ?_) tendsto_one_div_add_atTop_nhds_zero_nat
    have hdiff : |x (n + 1) i - x 0 i| ≤ 1 :=
      abs_le.mpr ⟨by have := hxge (n + 1) i; have := hxle 0 i; linarith,
        by have := hxge 0 i; have := hxle (n + 1) i; linarith⟩
    have hpos : (0 : ℝ) ≤ ((n : ℝ) + 1)⁻¹ := by positivity
    simp only [Real.norm_eq_abs, abs_mul, abs_of_nonneg hpos, one_div]
    exact mul_le_of_le_one_right hpos hdiff
  -- extract a convergent subsequence of the averages and conclude it is a fixed point.
  obtain ⟨b, hb_mem, φ, hφ_mono, hφ_lim⟩ := (isCompact_stdSimplex ℝ ι).tendsto_subseq hc_mem
  have hfix : P.mulVec b = b := by
    have hcb : Tendsto (fun j => P.mulVec (c (φ j))) atTop (𝓝 (P.mulVec b)) :=
      (hcont.tendsto b).comp hφ_lim
    have hsub_b : Tendsto (fun j => P.mulVec (c (φ j)) - c (φ j)) atTop (𝓝 (P.mulVec b - b)) :=
      hcb.sub hφ_lim
    have hsub_0 : Tendsto (fun j => P.mulVec (c (φ j)) - c (φ j)) atTop (𝓝 0) :=
      hto0.comp hφ_mono.tendsto_atTop
    have h := tendsto_nhds_unique hsub_b hsub_0
    rwa [sub_eq_zero] at h
  exact ⟨b, hb_mem, hfix⟩


/-- Row-convention existence, by transposing the column-convention theorem. -/
theorem exists_stationary_row (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.rowStochastic ℝ ι) :
    ∃ π : ι → ℝ, π ∈ stdSimplex ℝ ι ∧ π ᵥ* P = π := by
  obtain ⟨π, hπ, hfix⟩ := exists_stationary_col Pᵀ
    (Matrix.transpose_mem_colStochastic_iff_mem_rowStochastic.mpr hP)
  exact ⟨π, hπ, by simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hfix⟩

/-- A nonzero nonnegative fixed vector of an irreducible matrix is positive.
Seneta, Theorem 4.1; positivity propagates through positive matrix powers. -/
theorem fixed_pos_of_irreducible (P : Matrix ι ι ℝ)
    (hP : P.IsIrreducible) (v : ι → ℝ)
    (hv : ∀ i, 0 ≤ v i) (hv0 : v ≠ 0) (hfix : P *ᵥ v = v) :
    ∀ i, 0 < v i := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hv0
  have hvj : 0 < v j := (hv j).lt_of_ne (Ne.symm hj)
  have hpow : ∀ k : ℕ, (P ^ k) *ᵥ v = v := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, ← Matrix.mulVec_mulVec, hfix, ih]
  intro i
  obtain ⟨k, _, hk⟩ :=
    (Matrix.isIrreducible_iff_exists_pow_pos hP.nonneg).mp hP i j
  rw [← congrFun (hpow k) i]
  exact Finset.sum_pos'
    (fun a _ => mul_nonneg (Matrix.pow_apply_nonneg hP.nonneg k i a) (hv a))
    ⟨j, Finset.mem_univ j, mul_pos hk hvj⟩

/-- Every real fixed vector is a scalar multiple of a positive fixed vector.
The minimum-ratio argument gives geometric uniqueness, not algebraic simplicity. -/
theorem fixed_eq_smul_of_irreducible (P : Matrix ι ι ℝ)
    (hP : P.IsIrreducible) (a v : ι → ℝ)
    (ha : ∀ i, 0 < a i) (hfa : P *ᵥ a = a) (hfv : P *ᵥ v = v) :
    ∃ t : ℝ, v = t • a := by
  classical
  obtain ⟨c₀, -, hmin⟩ := Finset.exists_min_image Finset.univ (fun c => v c / a c)
    ⟨Classical.arbitrary ι, Finset.mem_univ _⟩
  refine ⟨v c₀ / a c₀, ?_⟩
  set t := v c₀ / a c₀ with ht
  set w := v - t • a with hw
  have hwnn : ∀ c, 0 ≤ w c := by
    intro c
    have hle : t ≤ v c / a c := hmin c (Finset.mem_univ c)
    rw [le_div_iff₀ (ha c)] at hle
    simp only [hw, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    linarith
  have hwfix : P *ᵥ w = w := by
    rw [hw, Matrix.mulVec_sub, Matrix.mulVec_smul, hfv, hfa]
  have hwc0 : w c₀ = 0 := by
    simp only [hw, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, ht]
    rw [div_mul_cancel₀ (v c₀) (ha c₀).ne', sub_self]
  have hw0 : w = 0 := by
    by_contra hne
    have hpos := fixed_pos_of_irreducible P hP w hwnn hne hwfix c₀
    rw [hwc0] at hpos
    exact lt_irrefl 0 hpos
  exact sub_eq_zero.mp hw0

/-- Normalized stationary vectors of an irreducible matrix have positive coordinates. -/
theorem stationary_col_pos (P : Matrix ι ι ℝ)
    (hirr : P.IsIrreducible) (π : ι → ℝ)
    (hπ : π ∈ stdSimplex ℝ ι) (hfix : P *ᵥ π = π) :
    ∀ i, 0 < π i := by
  apply fixed_pos_of_irreducible P hirr π hπ.1 _ hfix
  intro hzero
  have hsum := hπ.2
  simp [hzero] at hsum

/-- An irreducible stochastic matrix has exactly one normalized stationary vector.
Seneta, *Non-negative Matrices and Markov Chains*, Theorem 4.1. -/
theorem exists_unique_stationary_col (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.colStochastic ℝ ι) (hirr : P.IsIrreducible) :
    ∃! π : ι → ℝ, π ∈ stdSimplex ℝ ι ∧ P *ᵥ π = π := by
  obtain ⟨π, hπ, hfix⟩ := exists_stationary_col P hP
  refine ⟨π, ⟨hπ, hfix⟩, ?_⟩
  rintro v ⟨hv, hfv⟩
  obtain ⟨t, ht⟩ := fixed_eq_smul_of_irreducible P hirr π v
    (stationary_col_pos P hirr π hπ hfix) hfix hfv
  have hsum := hv.2
  rw [ht] at hsum
  simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, hπ.2, mul_one] at hsum
  simpa only [hsum, one_smul] using ht

/-- Row-convention positivity for any nonzero nonnegative fixed vector. -/
theorem fixed_row_pos_of_irreducible (P : Matrix ι ι ℝ)
    (hP : P.IsIrreducible) (v : ι → ℝ)
    (hv : ∀ i, 0 ≤ v i) (hv0 : v ≠ 0) (hfix : v ᵥ* P = v) :
    ∀ i, 0 < v i := by
  apply fixed_pos_of_irreducible Pᵀ hP.transpose v hv hv0
  simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hfix

/-- Row-convention geometric uniqueness, allowing signed real fixed vectors. -/
theorem fixed_row_eq_smul_of_irreducible (P : Matrix ι ι ℝ)
    (hP : P.IsIrreducible) (a v : ι → ℝ)
    (ha : ∀ i, 0 < a i) (hfa : a ᵥ* P = a) (hfv : v ᵥ* P = v) :
    ∃ t : ℝ, v = t • a := by
  apply fixed_eq_smul_of_irreducible Pᵀ hP.transpose a v ha
  · simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hfa
  · simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hfv

/-- Positive coordinates of the normalized stationary vector in row convention. -/
theorem stationary_row_pos (P : Matrix ι ι ℝ)
    (hirr : P.IsIrreducible) (π : ι → ℝ)
    (hπ : π ∈ stdSimplex ℝ ι) (hfix : π ᵥ* P = π) :
    ∀ i, 0 < π i := by
  apply stationary_col_pos Pᵀ hirr.transpose π hπ
  simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hfix

/-- Unique normalized stationarity in row convention, by transpose. -/
theorem exists_unique_stationary_row (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.rowStochastic ℝ ι) (hirr : P.IsIrreducible) :
    ∃! π : ι → ℝ, π ∈ stdSimplex ℝ ι ∧ π ᵥ* P = π := by
  simpa only [← Matrix.vecMul_transpose, transpose_transpose] using
    exists_unique_stationary_col Pᵀ
      (Matrix.transpose_mem_colStochastic_iff_mem_rowStochastic.mpr hP) hirr.transpose

end Foundations.Optimization
