/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Optimization.Perron.Existence
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! # Finite Parry transition and edge algebra

Row stochasticity, normalized stationary mass, both edge marginals and the
finite logarithmic identity. General weighted matrices retain the logarithmic
entry correction; only zero-one matrices remove it. No path measure,
ergodicity, entropy theorem or return-system lift is supplied by finite sums.
-/

namespace Foundations.Optimization
open scoped BigOperators
open Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

noncomputable def parryTransition (A : Matrix ι ι ℝ) (ρ : ℝ) (r : ι → ℝ) : Matrix ι ι ℝ :=
  fun i j => A i j * r j / (ρ * r i)
def parryMass (r l : ι → ℝ) : ι → ℝ := fun i => l i * r i
noncomputable def parryEdge (A : Matrix ι ι ℝ) (ρ : ℝ) (r l : ι → ℝ) : Matrix ι ι ℝ :=
  fun i j => l i * A i j * r j / ρ

theorem parry_rowStochastic (A : Matrix ι ι ℝ) (hA : ∀ i j, 0 ≤ A i j)
    {ρ : ℝ} (hρ : 0 < ρ) (r : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) : parryTransition A ρ r ∈ Matrix.rowStochastic ℝ ι := by
  rw [Matrix.mem_rowStochastic_iff_sum]
  refine ⟨fun i j => div_nonneg (mul_nonneg (hA i j) (hr j).le) (mul_pos hρ (hr i)).le,
    fun i => ?_⟩
  simp only [parryTransition, ← Finset.sum_div]
  have hh := congrFun her i
  change (∑ j, A i j * r j) = ρ * r i at hh
  rw [hh, div_self (mul_pos hρ (hr i)).ne']

theorem parry_edge_left_marginal (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r l : ι → ℝ) (her : A *ᵥ r = ρ • r) :
    ∀ i, ∑ j, parryEdge A ρ r l i j = parryMass r l i := by
  intro i
  simp only [parryEdge, mul_assoc, ← Finset.sum_div, ← Finset.mul_sum]
  have hh := congrFun her i
  change (∑ j, A i j * r j) = ρ * r i at hh
  rw [hh]
  dsimp [parryMass]
  field_simp

theorem parry_edge_right_marginal (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r l : ι → ℝ) (hel : l ᵥ* A = ρ • l) :
    ∀ j, ∑ i, parryEdge A ρ r l i j = parryMass r l j := by
  intro j
  simp only [parryEdge, ← Finset.sum_div, ← Finset.sum_mul]
  have hh := congrFun hel j
  change (∑ i, l i * A i j) = ρ * l j at hh
  rw [hh]
  dsimp [parryMass]
  field_simp

theorem parry_edge_eq_mass_transition (A : Matrix ι ι ℝ) {ρ : ℝ}
    (r l : ι → ℝ) (hr : ∀ i, 0 < r i) (i j : ι) :
    parryEdge A ρ r l i j = parryMass r l i * parryTransition A ρ r i j := by
  dsimp [parryEdge, parryMass, parryTransition]
  by_cases hρ : ρ = 0
  · simp [hρ]
  · field_simp [hρ, (hr i).ne']

theorem parry_stationary (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r l : ι → ℝ) (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i)
    (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1) :
    parryMass r l ∈ stdSimplex ℝ ι ∧
      parryMass r l ᵥ* parryTransition A ρ r = parryMass r l := by
  refine ⟨⟨fun i => (mul_pos (hl i) (hr i)).le, hpair⟩, ?_⟩
  ext j
  change (∑ i, parryMass r l i * parryTransition A ρ r i j) = _
  simp_rw [← parry_edge_eq_mass_transition A r l hr]
  exact parry_edge_right_marginal A hρ r l hel j

theorem parry_edge_total (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r l : ι → ℝ) (her : A *ᵥ r = ρ • r) (hpair : l ⬝ᵥ r = 1) :
    ∑ i, ∑ j, parryEdge A ρ r l i j = 1 := by
  simp_rw [parry_edge_left_marginal A hρ r l her]
  exact hpair

theorem parry_edge_pos_iff (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r l : ι → ℝ) (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i) (i j : ι) :
    0 < parryEdge A ρ r l i j ↔ 0 < A i j := by
  simp only [parryEdge, div_pos_iff_of_pos_right hρ,
    mul_pos_iff_of_pos_right (hr j), mul_pos_iff_of_pos_left (hl i)]

theorem parry_transition_pos_iff (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r : ι → ℝ) (hr : ∀ i, 0 < r i) (i j : ι) :
    0 < parryTransition A ρ r i j ↔ 0 < A i j := by
  simp only [parryTransition, div_pos_iff_of_pos_right (mul_pos hρ (hr i)),
    mul_pos_iff_of_pos_right (hr j)]

theorem parry_log_identity (A : Matrix ι ι ℝ) (hA : ∀ i j, 0 ≤ A i j)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1) :
    -(∑ i, ∑ j, parryEdge A ρ r l i j * Real.log (parryTransition A ρ r i j)) =
      Real.log ρ - ∑ i, ∑ j, parryEdge A ρ r l i j * Real.log (A i j) := by
  have hpoint (i j : ι) :
      parryEdge A ρ r l i j * Real.log (parryTransition A ρ r i j) =
      parryEdge A ρ r l i j *
        (Real.log (A i j) + Real.log (r j) - Real.log ρ - Real.log (r i)) := by
    by_cases hz : A i j = 0
    · simp [parryEdge, hz]
    · have hp : 0 < A i j := (hA i j).lt_of_ne (Ne.symm hz)
      rw [parryTransition, Real.log_div (mul_pos hp (hr j)).ne' (mul_pos hρ (hr i)).ne',
        Real.log_mul hp.ne' (hr j).ne', Real.log_mul hρ.ne' (hr i).ne']
      ring
  have hleft : (∑ i, ∑ j, parryEdge A ρ r l i j * Real.log (r i)) =
      ∑ i, parryMass r l i * Real.log (r i) := by
    simp_rw [← Finset.sum_mul, parry_edge_left_marginal A hρ r l her]
  have hright : (∑ i, ∑ j, parryEdge A ρ r l i j * Real.log (r j)) =
      ∑ j, parryMass r l j * Real.log (r j) := by
    rw [Finset.sum_comm]
    simp_rw [← Finset.sum_mul, parry_edge_right_marginal A hρ r l hel]
  have hconst : (∑ i, ∑ j, parryEdge A ρ r l i j * Real.log ρ) = Real.log ρ := by
    simp_rw [← Finset.sum_mul]
    rw [parry_edge_total A hρ r l her hpair, one_mul]
  simp_rw [hpoint, mul_sub, mul_add, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  rw [hleft, hright, hconst]
  ring

theorem parry_log_identity_zero_one (A : Matrix ι ι ℝ)
    (hA : ∀ i j, A i j = 0 ∨ A i j = 1)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1) :
    -(∑ i, ∑ j, parryEdge A ρ r l i j * Real.log (parryTransition A ρ r i j)) =
      Real.log ρ := by
  have hn (i j : ι) : 0 ≤ A i j := by rcases hA i j with h | h <;> simp [h]
  rw [parry_log_identity A hn hρ r l hr her hel hpair]
  have hz (i j : ι) : Real.log (A i j) = 0 := by rcases hA i j with h | h <;> simp [h]
  simp [hz]
theorem irreducible_row_exists_pos (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    (i : ι) : ∃ j, 0 < A i j := by
  obtain ⟨ρ, r, hρ, hr, her, _⟩ := exists_positive_right_eigenvector A hA
  have hp : 0 < ∑ j, A i j * r j := by
    change 0 < (A *ᵥ r) i
    rw [her]
    exact mul_pos hρ (hr i)
  obtain ⟨j, _, hj⟩ := (Finset.sum_pos_iff_of_nonneg
    (fun j _ => mul_nonneg (hA.nonneg i j) (hr j).le)).mp hp
  exact ⟨j, (mul_pos_iff_of_pos_right (hr j)).mp hj⟩

theorem irreducible_column_exists_pos (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    (j : ι) : ∃ i, 0 < A i j :=
  irreducible_row_exists_pos Aᵀ hA.transpose j

theorem perron_ge_one_of_zero_one (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1) {ρ : ℝ}
    (r : ι → ℝ) (hr : ∀ i, 0 < r i) (her : A *ᵥ r = ρ • r) : 1 ≤ ρ := by
  classical
  obtain ⟨i, _, hmin⟩ := Finset.exists_min_image Finset.univ r Finset.univ_nonempty
  obtain ⟨j, hj⟩ := irreducible_row_exists_pos A hA i
  have ha : A i j = 1 := (h01 i j).resolve_left hj.ne'
  have hle := Finset.single_le_sum
    (s := Finset.univ) (f := fun j => A i j * r j)
    (fun j _ => mul_nonneg (hA.nonneg i j) (hr j).le) (Finset.mem_univ j)
  have he := congrFun her i
  change (∑ j, A i j * r j) = ρ * r i at he
  rw [ha, one_mul, he] at hle
  have hh : 1 * r i ≤ ρ * r i := by
    simpa using (hmin j (Finset.mem_univ j)).trans hle
  exact (mul_le_mul_iff_left₀ (hr i)).mp hh

end Foundations.Optimization
