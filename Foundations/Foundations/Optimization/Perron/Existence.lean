/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Optimization.StationaryDrift
import Mathlib.Topology.Order.Compact

/-! # Positive finite Perron data

Compact subeigenvalue maximization, positive right and left eigenvectors, sum
normalization and dual normalization. The matrix assumptions use positive-length
irreducibility.
-/

namespace Foundations.Optimization
open scoped BigOperators
open Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

def powerSum (A : Matrix ι ι ℝ) (N : ℕ) : Matrix ι ι ℝ :=
  ∑ k ∈ Finset.range (N + 1), A ^ k

theorem exists_positive_powerSum (A : Matrix ι ι ℝ) (hA : A.IsIrreducible) :
    ∃ N : ℕ, ∀ i j, 0 < powerSum A N i j := by
  classical
  choose k hk hpos using (Matrix.isIrreducible_iff_exists_pow_pos hA.nonneg).mp hA
  let N := Finset.univ.sup (fun p : ι × ι => k p.1 p.2)
  refine ⟨N, fun i j => ?_⟩
  have hle : k i j ≤ N := Finset.le_sup (f := fun p : ι × ι => k p.1 p.2)
    (Finset.mem_univ (i, j))
  simp only [powerSum, Matrix.sum_apply]
  exact Finset.sum_pos' (fun n _ => Matrix.pow_apply_nonneg hA.nonneg n i j)
    ⟨k i j, Finset.mem_range.mpr (Nat.lt_succ_of_le hle), hpos i j⟩

theorem powerSum_commutes (A : Matrix ι ι ℝ) (N : ℕ) :
    A * powerSum A N = powerSum A N * A := by
  simp only [powerSum, Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun k _ => (pow_succ' A k).symm.trans (pow_succ A k)

theorem positive_mulVec (Q : Matrix ι ι ℝ) (hQ : ∀ i j, 0 < Q i j)
    (x : ι → ℝ) (hx : ∀ i, 0 ≤ x i) (hx0 : x ≠ 0) :
    ∀ i, 0 < (Q *ᵥ x) i := by
  intro i
  exact dotProduct_pos_of_nonneg_ne_zero (Q i) x (hQ i) hx hx0

def SubEigen (A : Matrix ι ι ℝ) (t : ℝ) (x : ι → ℝ) : Prop :=
  ∀ i, t * x i ≤ (A *ᵥ x) i

def subEigenSet (A : Matrix ι ι ℝ) : Set (ℝ × (ι → ℝ)) :=
  {p | 0 ≤ p.1 ∧ p.2 ∈ stdSimplex ℝ ι ∧ SubEigen A p.1 p.2}

theorem subEigen_le_total (A : Matrix ι ι ℝ) {t : ℝ} {x : ι → ℝ}
    (hAn : ∀ i j, 0 ≤ A i j) (hx : x ∈ stdSimplex ℝ ι)
    (hsub : SubEigen A t x) : t ≤ ∑ i, ∑ j, A i j := by
  have hxle (j : ι) : x j ≤ 1 :=
    (Finset.single_le_sum (fun i _ => hx.1 i) (Finset.mem_univ j)).trans_eq hx.2
  calc
    t = ∑ i, t * x i := by rw [← Finset.mul_sum, hx.2, mul_one]
    _ ≤ ∑ i, (A *ᵥ x) i := Finset.sum_le_sum fun i _ => hsub i
    _ ≤ ∑ i, ∑ j, A i j := Finset.sum_le_sum fun i _ =>
      Finset.sum_le_sum fun j _ => mul_le_of_le_one_right (hAn i j) (hxle j)

theorem isCompact_subEigen_set (A : Matrix ι ι ℝ) (hAn : ∀ i j, 0 ≤ A i j) :
    IsCompact (subEigenSet A) := by
  have hc : IsClosed (subEigenSet A) := by
    apply IsClosed.inter (isClosed_le continuous_const continuous_fst)
    apply IsClosed.inter ((isCompact_stdSimplex ℝ ι).isClosed.preimage continuous_snd)
    change IsClosed {p : ℝ × (ι → ℝ) | ∀ i, p.1 * p.2 i ≤ (A *ᵥ p.2) i}
    simp only [Set.setOf_forall]
    exact isClosed_iInter fun i => isClosed_le
      (continuous_fst.mul ((continuous_apply i).comp continuous_snd))
      (by simp only [Matrix.mulVec, dotProduct]; fun_prop)
  apply (isCompact_Icc.prod (isCompact_stdSimplex ℝ ι)).of_isClosed_subset hc
  intro p hp
  exact ⟨⟨hp.1, subEigen_le_total A hAn hp.2.1 hp.2.2⟩, hp.2.1⟩

theorem exists_maximal_subEigen (A : Matrix ι ι ℝ) (hAn : ∀ i j, 0 ≤ A i j) :
    ∃ (t : ℝ) (x : ι → ℝ), 0 ≤ t ∧ x ∈ stdSimplex ℝ ι ∧ SubEigen A t x ∧
      ∀ (s : ℝ) (y : ι → ℝ), 0 ≤ s → y ∈ stdSimplex ℝ ι → SubEigen A s y → s ≤ t := by
  let x : ι → ℝ := fun _ => (Fintype.card ι : ℝ)⁻¹
  have hx : x ∈ stdSimplex ℝ ι := by
    refine ⟨fun i => by positivity, ?_⟩
    simp [x, Fintype.card_ne_zero]
  have hne : (subEigenSet A).Nonempty := by
    refine ⟨(0, x), le_rfl, hx, fun i => ?_⟩
    simp only [zero_mul]
    exact Finset.sum_nonneg fun j _ => mul_nonneg (hAn i j) (hx.1 j)
  obtain ⟨p, hp, hmax⟩ := (isCompact_subEigen_set A hAn).exists_isMaxOn hne
    continuous_fst.continuousOn
  exact ⟨p.1, p.2, hp.1, hp.2.1, hp.2.2, fun s y hs hy hsy => hmax (show (s, y) ∈ subEigenSet A from ⟨hs, hy, hsy⟩)⟩

theorem nonneg_eigen_pos (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {t : ℝ} {x : ι → ℝ} (ht : 0 ≤ t) (hx : ∀ i, 0 ≤ x i) (hx0 : x ≠ 0)
    (heig : A *ᵥ x = t • x) : 0 < t ∧ ∀ i, 0 < x i := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hx0
  have hxj : 0 < x j := (hx j).lt_of_ne (Ne.symm hj)
  have hpow : ∀ k : ℕ, (A ^ k) *ᵥ x = t ^ k • x := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, ← Matrix.mulVec_mulVec, heig, Matrix.mulVec_smul, ih,
        smul_smul, pow_succ']
  have hp (i : ι) : 0 < t ∧ 0 < x i := by
    obtain ⟨k, hk, hki⟩ := (Matrix.isIrreducible_iff_exists_pow_pos hA.nonneg).mp hA i j
    have hpos : 0 < ((A ^ k) *ᵥ x) i := Finset.sum_pos'
      (fun a _ => mul_nonneg (Matrix.pow_apply_nonneg hA.nonneg k i a) (hx a))
      ⟨j, Finset.mem_univ j, mul_pos hki hxj⟩
    rw [hpow] at hpos
    change 0 < t ^ k * x i at hpos
    have ht0 : t ≠ 0 := by
      intro hz
      simp [hz, zero_pow hk.ne'] at hpos
    exact ⟨ht.lt_of_ne (Ne.symm ht0), (mul_pos_iff.mp hpos).resolve_right
      (fun h => (not_lt_of_ge (pow_nonneg ht k)) h.1) |>.2⟩
  exact ⟨(hp j).1, fun i => (hp i).2⟩

theorem maximal_subEigen_isEigen (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {t : ℝ} {x : ι → ℝ} (ht : 0 ≤ t) (hx : x ∈ stdSimplex ℝ ι)
    (hsub : SubEigen A t x)
    (hmax : ∀ s y, 0 ≤ s → y ∈ stdSimplex ℝ ι → SubEigen A s y → s ≤ t) :
    A *ᵥ x = t • x := by
  classical
  have hx0 : x ≠ 0 := by intro h; have := hx.2; simp [h] at this
  obtain ⟨N, hQ⟩ := exists_positive_powerSum A hA
  let Q := powerSum A N
  let d := A *ᵥ x - t • x
  have hd : ∀ i, 0 ≤ d i := fun i => sub_nonneg.mpr (hsub i)
  by_contra hne
  have hd0 : d ≠ 0 := by simpa [d, sub_eq_zero] using hne
  let y := Q *ᵥ x
  have hy : ∀ i, 0 < y i := positive_mulVec Q hQ x hx.1 hx0
  have hQd : ∀ i, 0 < (Q *ᵥ d) i := positive_mulVec Q hQ d hd hd0
  have hid : A *ᵥ y - t • y = Q *ᵥ d := by
    simp only [y, d, Matrix.mulVec_sub, Matrix.mulVec_smul]
    rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, powerSum_commutes]
  obtain ⟨i₀, -, hmin⟩ := Finset.exists_min_image Finset.univ
    (fun i => (Q *ᵥ d) i / y i) Finset.univ_nonempty
  let ε := (Q *ᵥ d) i₀ / y i₀
  have he : 0 < ε := div_pos (hQd i₀) (hy i₀)
  have hnew (i : ι) : (t + ε) * y i ≤ (A *ᵥ y) i := by
    have hle := (le_div_iff₀ (hy i)).mp (hmin i (Finset.mem_univ i))
    have hi := congrFun hid i
    change (A *ᵥ y) i - t * y i = (Q *ᵥ d) i at hi
    change ε * y i ≤ (Q *ᵥ d) i at hle
    nlinarith
  let c := ∑ i, y i
  have hc : 0 < c := Finset.sum_pos (fun i _ => hy i) Finset.univ_nonempty
  have hn : c⁻¹ • y ∈ stdSimplex ℝ ι := by
    refine ⟨fun i => mul_nonneg (inv_nonneg.mpr hc.le) (hy i).le, ?_⟩
    simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]
    exact inv_mul_cancel₀ hc.ne'
  have hs : SubEigen A (t + ε) (c⁻¹ • y) := by
    intro i
    rw [Matrix.mulVec_smul]
    change (t + ε) * (c⁻¹ * y i) ≤ c⁻¹ * (A *ᵥ y) i
    nlinarith [mul_le_mul_of_nonneg_left (hnew i) (inv_nonneg.mpr hc.le)]
  have := hmax (t + ε) (c⁻¹ • y) (by linarith) hn hs
  linarith

theorem exists_positive_right_eigenvector (A : Matrix ι ι ℝ) (hA : A.IsIrreducible) :
    ∃ (ρ : ℝ) (r : ι → ℝ), 0 < ρ ∧ (∀ i, 0 < r i) ∧
      A *ᵥ r = ρ • r ∧ ∑ i, r i = 1 := by
  obtain ⟨t, x, ht, hx, hs, hm⟩ := exists_maximal_subEigen A hA.nonneg
  have he := maximal_subEigen_isEigen A hA ht hx hs hm
  have hx0 : x ≠ 0 := by intro hz; have := hx.2; simp [hz] at this
  obtain ⟨htp, hxp⟩ := nonneg_eigen_pos A hA ht hx.1 hx0 he
  exact ⟨t, x, htp, hxp, he, hx.2⟩


theorem left_right_eigenvalue_eq (A : Matrix ι ι ℝ) {r l : ι → ℝ} {ρ σ : ℝ}
    (hpair : l ⬝ᵥ r ≠ 0) (hr : A *ᵥ r = ρ • r) (hl : l ᵥ* A = σ • l) : σ = ρ := by
  have h := Matrix.dotProduct_mulVec l A r
  rw [hr, hl, dotProduct_smul, smul_dotProduct] at h
  exact (mul_right_cancel₀ hpair h).symm

theorem exists_positive_eigenvectors (A : Matrix ι ι ℝ) (hA : A.IsIrreducible) :
    ∃ (ρ : ℝ) (r l : ι → ℝ), 0 < ρ ∧ (∀ i, 0 < r i) ∧ (∀ i, 0 < l i) ∧
      A *ᵥ r = ρ • r ∧ l ᵥ* A = ρ • l ∧ ∑ i, r i = 1 ∧ l ⬝ᵥ r = 1 := by
  obtain ⟨ρ, r, hρ, hr, her, hsum⟩ := exists_positive_right_eigenvector A hA
  obtain ⟨σ, l, hσ, hl, hel, _⟩ := exists_positive_right_eigenvector Aᵀ hA.transpose
  have hel' : l ᵥ* A = σ • l := by
    simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hel
  have hr0 : r ≠ 0 := by intro hz; have := hsum; simp [hz] at this
  have hp : 0 < l ⬝ᵥ r := dotProduct_pos_of_nonneg_ne_zero l r hl (fun i => (hr i).le) hr0
  have heq := left_right_eigenvalue_eq A hp.ne' her hel'
  subst σ
  refine ⟨ρ, r, (l ⬝ᵥ r)⁻¹ • l, hρ, hr, fun i => mul_pos (inv_pos.mpr hp) (hl i),
    her, ?_, hsum, ?_⟩
  · rw [Matrix.smul_vecMul, hel', smul_comm]
  · rw [smul_dotProduct]
    exact inv_mul_cancel₀ hp.ne'

end Foundations.Optimization
