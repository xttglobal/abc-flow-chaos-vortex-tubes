/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Optimization.Perron.Existence
import Foundations.Optimization.Perron.Simplicity
import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Analysis.Normed.Algebra.Spectrum

/-! # Perron eigenlines, multiplicity and actual spectral radius

Raw irreducible matrices have normalized positive left/right eigenvectors,
actual real and complex characteristic-root multiplicity one, weak complex-root
domination and the actual spectral radius. The Parry measure of the renewal
graph (Section 3.6 of the paper) uses finite Perron weights. Physical matrix
identification and the analytic and measure-theoretic conclusions are separate.
-/

namespace Foundations.Optimization
open scoped BigOperators
open Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

theorem irreducible_pos_smul (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {c : ℝ} (hc : 0 < c) : (c • A).IsIrreducible := by
  apply (Matrix.isIrreducible_iff_exists_pow_pos
    (fun i j => mul_nonneg hc.le (hA.nonneg i j))).mpr
  intro i j
  obtain ⟨k, hk, hpos⟩ := (Matrix.isIrreducible_iff_exists_pow_pos hA.nonneg).mp hA i j
  refine ⟨k, hk, ?_⟩
  change 0 < ((c • A) ^ k) i j
  rw [smul_pow]
  exact mul_pos (pow_pos hc k) hpos

theorem eigen_eq_smul_of_irreducible (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r v : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hev : A *ᵥ v = ρ • v) :
    ∃ t : ℝ, v = t • r := by
  apply fixed_eq_smul_of_irreducible (ρ⁻¹ • A) (irreducible_pos_smul A hA (inv_pos.mpr hρ)) r v hr
  · rw [Matrix.smul_mulVec, her, smul_smul, inv_mul_cancel₀ hρ.ne', one_smul]
  · rw [Matrix.smul_mulVec, hev, smul_smul, inv_mul_cancel₀ hρ.ne', one_smul]

def dotFunctional (l : ι → ℝ) : (ι → ℝ) →ₗ[ℝ] ℝ where
  toFun v := l ⬝ᵥ v
  map_add' := dotProduct_add l
  map_smul' := fun c v => dotProduct_smul c l v

theorem real_perron_rootMultiplicity (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r ≠ 0) :
    Polynomial.rootMultiplicity ρ A.charpoly = 1 := by
  have hr0 : r ≠ 0 := by
    intro hz
    have := hr (Classical.arbitrary ι)
    simp [hz] at this
  have h := simple_root_of_eigenline_and_dual A.mulVecLin ρ r hr0 her
    (fun v hv => eigen_eq_smul_of_irreducible A hA hρ r v hr her hv)
    (dotFunctional l) (fun v => by
      change l ⬝ᵥ (A *ᵥ v) = ρ * (l ⬝ᵥ v)
      rw [Matrix.dotProduct_mulVec, hel, smul_dotProduct]; rfl) hpair
  simpa only [Matrix.charpoly_mulVecLin] using h.2

theorem complex_perron_rootMultiplicity (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r ≠ 0) :
    Polynomial.rootMultiplicity (ρ : ℂ) (A.map (algebraMap ℝ ℂ)).charpoly = 1 := by
  rw [Matrix.charpoly_map]
  change Polynomial.rootMultiplicity ((algebraMap ℝ ℂ) ρ) (A.charpoly.map (algebraMap ℝ ℂ)) = 1
  rw [← Polynomial.eq_rootMultiplicity_map (algebraMap ℝ ℂ).injective]
  exact real_perron_rootMultiplicity A hA hρ r l hr her hel hpair

theorem norm_eigenvalue_le_of_positive_right (A : Matrix ι ι ℝ)
    (hA : ∀ i j, 0 ≤ A i j) {ρ : ℝ} (r : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) {z : ℂ} (v : ι → ℂ) (hv : v ≠ 0)
    (hev : A.map (algebraMap ℝ ℂ) *ᵥ v = z • v) : ‖z‖ ≤ ρ := by
  classical
  obtain ⟨i, -, hmax⟩ := Finset.exists_max_image Finset.univ
    (fun i => ‖v i‖ / r i) Finset.univ_nonempty
  let M := ‖v i‖ / r i
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hv
  have hM : 0 < M := lt_of_lt_of_le (div_pos (norm_pos_iff.mpr hj) (hr j))
    (hmax j (Finset.mem_univ j))
  have hbound (j : ι) : ‖v j‖ ≤ M * r j :=
    (div_le_iff₀ (hr j)).mp (hmax j (Finset.mem_univ j))
  have hi : ‖v i‖ = M * r i := (div_mul_cancel₀ _ (hr i).ne').symm
  have hnorm : ‖z‖ * ‖v i‖ ≤ ρ * ‖v i‖ := by
    calc
      ‖z‖ * ‖v i‖ = ‖(A.map (algebraMap ℝ ℂ) *ᵥ v) i‖ := by
        rw [hev]; simp only [Pi.smul_apply, smul_eq_mul, norm_mul]
      _ ≤ ∑ j, ‖(A i j : ℂ) * v j‖ := norm_sum_le _ _
      _ = ∑ j, A i j * ‖v j‖ := by
        simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hA i _)]
      _ ≤ ∑ j, A i j * (M * r j) := Finset.sum_le_sum fun j _ =>
        mul_le_mul_of_nonneg_left (hbound j) (hA i j)
      _ = ρ * ‖v i‖ := by
        simp_rw [mul_left_comm (A i _) M]
        rw [← Finset.mul_sum]
        have hh := congrFun her i
        change (∑ j, A i j * r j) = ρ * r i at hh
        rw [hh, hi]
        ring
  exact (mul_le_mul_iff_left₀ (hi ▸ mul_pos hM (hr i))).mp hnorm

theorem charpoly_root_norm_le (A : Matrix ι ι ℝ) (hA : ∀ i j, 0 ≤ A i j)
    {ρ : ℝ} (r : ι → ℝ) (hr : ∀ i, 0 < r i) (her : A *ᵥ r = ρ • r)
    {z : ℂ} (hz : Polynomial.IsRoot (A.map (algebraMap ℝ ℂ)).charpoly z) : ‖z‖ ≤ ρ := by
  have he : Module.End.HasEigenvalue (A.map (algebraMap ℝ ℂ)).mulVecLin z := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_mulVecLin]
    exact hz
  obtain ⟨v, hv⟩ := he.exists_hasEigenvector
  exact norm_eigenvalue_le_of_positive_right A hA r hr her v hv.2 hv.apply_eq_smul

theorem complexify_eigenvector (A : Matrix ι ι ℝ) {ρ : ℝ} (r : ι → ℝ)
    (her : A *ᵥ r = ρ • r) :
    A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (r i : ℂ)) = (ρ : ℂ) • (fun i => (r i : ℂ)) := by
  ext i
  have h := congrArg (fun x : ℝ => (x : ℂ)) (congrFun her i)
  simpa [Matrix.mulVec, dotProduct, Complex.ofReal_sum, Complex.ofReal_mul] using h

theorem spectralRadius_eq_of_positive_eigenvector (A : Matrix ι ι ℝ)
    (hA : ∀ i j, 0 ≤ A i j) {ρ : ℝ} (hρ : 0 < ρ)
    (r : ι → ℝ) (hr : ∀ i, 0 < r i) (her : A *ᵥ r = ρ • r) :
    spectralRadius ℂ (A.map (algebraMap ℝ ℂ)) = ENNReal.ofReal ρ := by
  have hr0 : (fun i => (r i : ℂ)) ≠ 0 := by
    intro hz
    have hh := congrFun hz (Classical.arbitrary ι)
    have hp := hr (Classical.arbitrary ι)
    simp only [Pi.zero_apply, Complex.ofReal_eq_zero] at hh
    linarith
  have he : Module.End.HasEigenvalue (A.map (algebraMap ℝ ℂ)).mulVecLin (ρ : ℂ) :=
    Module.End.hasEigenvalue_of_hasEigenvector
      ⟨(Module.End.mem_eigenspace_iff (f := (A.map (algebraMap ℝ ℂ)).mulVecLin)).mpr (complexify_eigenvector A r her), hr0⟩
  have hmem : (ρ : ℂ) ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)) := by
    rw [Matrix.mem_spectrum_iff_isRoot_charpoly]
    simpa only [Matrix.charpoly_mulVecLin] using
      (Module.End.hasEigenvalue_iff_isRoot_charpoly _ _).mp he
  unfold spectralRadius
  apply le_antisymm
  · apply iSup_le fun z => iSup_le fun hz => ?_
    have hbound := charpoly_root_norm_le A hA r hr her
      (Matrix.mem_spectrum_iff_isRoot_charpoly.mp hz)
    rw [← ENNReal.ofReal_coe_nnreal]
    exact ENNReal.ofReal_le_ofReal hbound
  · have hle : (‖(ρ : ℂ)‖₊ : ENNReal) ≤ ⨆ z ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), (‖z‖₊ : ENNReal) :=
      le_iSup_of_le (ρ : ℂ) (le_iSup_of_le hmem le_rfl)
    have heq : (‖(ρ : ℂ)‖₊ : ENNReal) = ENNReal.ofReal ρ := by
      rw [← ENNReal.ofReal_coe_nnreal]
      simp [Complex.norm_real, Real.norm_of_nonneg hρ.le]
    rwa [heq] at hle

theorem complex_eigen_eq_smul_of_irreducible (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r : ι → ℝ) (v : ι → ℂ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r)
    (hev : A.map (algebraMap ℝ ℂ) *ᵥ v = (ρ : ℂ) • v) :
    ∃ c : ℂ, v = c • (fun i => (r i : ℂ)) := by
  have hre : A *ᵥ (fun i => (v i).re) = ρ • (fun i => (v i).re) := by
    ext i
    have hh := congrArg Complex.re (congrFun hev i)
    simpa [Matrix.mulVec, dotProduct, Complex.mul_re] using hh
  have him : A *ᵥ (fun i => (v i).im) = ρ • (fun i => (v i).im) := by
    ext i
    have hh := congrArg Complex.im (congrFun hev i)
    simpa [Matrix.mulVec, dotProduct, Complex.mul_im] using hh
  obtain ⟨a, ha⟩ := eigen_eq_smul_of_irreducible A hA hρ r _ hr her hre
  obtain ⟨b, hb⟩ := eigen_eq_smul_of_irreducible A hA hρ r _ hr her him
  refine ⟨⟨a, b⟩, ?_⟩
  funext i
  apply Complex.ext
  · simpa using congrFun ha i
  · simpa using congrFun hb i

theorem exists_perron_data (A : Matrix ι ι ℝ) (hA : A.IsIrreducible) :
    ∃ (ρ : ℝ) (r l : ι → ℝ),
      0 < ρ ∧ (∀ i, 0 < r i) ∧ (∀ i, 0 < l i) ∧
      A *ᵥ r = ρ • r ∧ l ᵥ* A = ρ • l ∧
      (∑ i, r i = 1) ∧ l ⬝ᵥ r = 1 ∧
      Polynomial.rootMultiplicity ρ A.charpoly = 1 ∧
      Polynomial.rootMultiplicity (ρ : ℂ) (A.map (algebraMap ℝ ℂ)).charpoly = 1 ∧
      spectralRadius ℂ (A.map (algebraMap ℝ ℂ)) = ENNReal.ofReal ρ ∧
      (∀ z : ℂ, Polynomial.IsRoot (A.map (algebraMap ℝ ℂ)).charpoly z → ‖z‖ ≤ ρ) := by
  obtain ⟨ρ, r, l, hρ, hr, hl, her, hel, hsum, hpair⟩ := exists_positive_eigenvectors A hA
  have hp : l ⬝ᵥ r ≠ 0 := by rw [hpair]; exact one_ne_zero
  exact ⟨ρ, r, l, hρ, hr, hl, her, hel, hsum, hpair,
    real_perron_rootMultiplicity A hA hρ r l hr her hel hp,
    complex_perron_rootMultiplicity A hA hρ r l hr her hel hp,
    spectralRadius_eq_of_positive_eigenvector A hA.nonneg hρ r hr her,
    fun z hz => charpoly_root_norm_le A hA.nonneg r hr her hz⟩
end Foundations.Optimization
