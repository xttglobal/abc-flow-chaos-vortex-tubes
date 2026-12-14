/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Optimization.Perron.Spectrum

/-! # Finite projection and derivative-invertibility inputs

Dual-normalized rank-one projection, invariant-complement invertibility,
bordered-map invertibility and sum-normalized positive overlap. The generic field theorems
apply to real and complex vector spaces. They do not construct an analytic
branch or assert nonvanishing throughout a complex parameter neighborhood.
-/

namespace Foundations.Optimization
open Matrix
open scoped BigOperators

section Field
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- The projection onto a vector, paired with a dual functional. -/
def eigenProjection (r : V) (φ : V →ₗ[K] K) : V →ₗ[K] V where
  toFun v := φ v • r
  map_add' := by intros; simp [add_smul]
  map_smul' := by intros; simp [smul_smul]

theorem eigenProjection_idempotent (r : V) (φ : V →ₗ[K] K) (hp : φ r = 1) :
    (eigenProjection r φ).comp (eigenProjection r φ) = eigenProjection r φ := by
  ext v
  simp [eigenProjection, hp]

theorem eigenProjection_range (r : V) (φ : V →ₗ[K] K) (hp : φ r = 1) :
    LinearMap.range (eigenProjection r φ) = Submodule.span K {r} := by
  ext v
  constructor
  · rintro ⟨w, rfl⟩
    exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton r))
  · intro hv
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
    refine ⟨c • r, ?_⟩
    simp [eigenProjection, hp]

theorem eigenProjection_ker (r : V) (hr : r ≠ 0) (φ : V →ₗ[K] K) :
    LinearMap.ker (eigenProjection r φ) = LinearMap.ker φ := by
  ext v
  simp [LinearMap.mem_ker, eigenProjection, smul_eq_zero, hr]

theorem eigenProjection_commutes (F : Module.End K V) (μ : K) (r : V)
    (φ : V →ₗ[K] K) (he : F r = μ • r) (hd : ∀ v, φ (F v) = μ * φ v) :
    F.comp (eigenProjection r φ) = μ • eigenProjection r φ ∧
      (eigenProjection r φ).comp F = μ • eigenProjection r φ := by
  constructor <;> ext v <;> simp [eigenProjection, he, hd, smul_smul, mul_comm]

theorem eigen_dual_kernel_invariant (F : Module.End K V) (μ : K) (φ : V →ₗ[K] K)
    (hd : ∀ v, φ (F v) = μ * φ v) :
    ∀ v ∈ LinearMap.ker φ, F v ∈ LinearMap.ker φ := by
  intro v hv
  change φ (F v) = 0
  rw [hd, LinearMap.mem_ker.mp hv, mul_zero]

/-- The eigenvalue-shift on the invariant dual kernel. -/
def eigenComplement (F : Module.End K V) (μ : K) (φ : V →ₗ[K] K)
    (hd : ∀ v, φ (F v) = μ * φ v) : Module.End K (LinearMap.ker φ) :=
  (F - μ • 1).restrict (by
    intro v hv
    change φ (F v - μ • v) = 0
    simp [hd])

theorem eigenComplement_bijective [FiniteDimensional K V]
    (F : Module.End K V) (μ : K) (r : V) (φ : V →ₗ[K] K)
    (hd : ∀ v, φ (F v) = μ * φ v) (hp : φ r ≠ 0)
    (hline : ∀ v, F v = μ • v → ∃ c : K, v = c • r) :
    Function.Bijective (eigenComplement F μ φ hd) := by
  suffices hi : Function.Injective (eigenComplement F μ φ hd) from
    ⟨hi, (LinearMap.injective_iff_surjective).mp hi⟩
  apply (LinearMap.ker_eq_bot).mp
  apply eq_bot_iff.mpr
  intro v hv
  have hh : F v = μ • (v : V) := by
    have he := congrArg Subtype.val (LinearMap.mem_ker.mp hv)
    exact sub_eq_zero.mp he
  obtain ⟨c, hc⟩ := hline v hh
  have hz := v.property
  change φ (v : V) = 0 at hz
  rw [hc, map_smul] at hz
  have hc0 : c = 0 := (mul_eq_zero.mp hz).resolve_right hp
  apply Subtype.ext
  simpa [hc0] using hc

/-- Finite bordered derivative for any normalization nonzero on the eigenline. -/
def eigenBorder (F : Module.End K V) (μ : K) (r : V) (ψ : V →ₗ[K] K) :
    (V × K) →ₗ[K] (V × K) where
  toFun p := (F p.1 - μ • p.1 - p.2 • r, ψ p.1)
  map_add' := by intros; ext <;> simp [add_smul] <;> abel
  map_smul' := by intros; ext <;> simp [smul_sub, smul_smul, mul_comm]

theorem eigenBorder_bijective [FiniteDimensional K V]
    (F : Module.End K V) (μ : K) (r : V) (φ ψ : V →ₗ[K] K)
    (hd : ∀ v, φ (F v) = μ * φ v) (hp : φ r ≠ 0) (hq : ψ r ≠ 0)
    (hline : ∀ v, F v = μ • v → ∃ c : K, v = c • r) :
    Function.Bijective (eigenBorder F μ r ψ) := by
  suffices hi : Function.Injective (eigenBorder F μ r ψ) from
    ⟨hi, (LinearMap.injective_iff_surjective).mp hi⟩
  apply (LinearMap.ker_eq_bot).mp
  apply eq_bot_iff.mpr
  intro p hp0
  have hh := LinearMap.mem_ker.mp hp0
  have hfirst := congrArg Prod.fst hh
  have hlast : ψ p.1 = 0 := congrArg Prod.snd hh
  change F p.1 - μ • p.1 - p.2 • r = 0 at hfirst
  have hdual := congrArg φ hfirst
  simp only [map_sub, map_smul, map_zero, hd, smul_eq_mul, sub_self, zero_sub,
    neg_eq_zero] at hdual
  have hs : p.2 = 0 := (mul_eq_zero.mp hdual).resolve_right hp
  rw [hs, zero_smul, sub_zero, sub_eq_zero] at hfirst
  obtain ⟨c, hc⟩ := hline p.1 hfirst
  rw [hc, map_smul] at hlast
  have hc0 : c = 0 := (mul_eq_zero.mp hlast).resolve_right hq
  apply Prod.ext
  · simpa [hc0] using hc
  · exact hs
end Field
section RankOne
variable {K ι : Type*} [Field K] [Fintype ι] [DecidableEq ι]

def perronRankOne (r l : ι → K) : Matrix ι ι K := fun i j => r i * l j

theorem perronRankOne_mulVec (r l v : ι → K) :
    perronRankOne r l *ᵥ v = (l ⬝ᵥ v) • r := by
  ext i
  change (∑ j, r i * l j * v j) = (∑ j, l j * v j) * r i
  simp_rw [mul_assoc]
  rw [← Finset.mul_sum, mul_comm]

theorem perronRankOne_sq (r l : ι → K) (hp : l ⬝ᵥ r = 1) :
    perronRankOne r l ^ 2 = perronRankOne r l := by
  ext i j
  simp only [pow_two, Matrix.mul_apply, perronRankOne]
  calc
    (∑ a, r i * l a * (r a * l j)) = r i * (l ⬝ᵥ r) * l j := by
      simp [dotProduct, Finset.mul_sum, Finset.sum_mul]; congr 1; ext a; ring
    _ = r i * l j := by rw [hp, mul_one]

theorem perronRankOne_commutes (A : Matrix ι ι K) (μ : K) (r l : ι → K)
    (her : A *ᵥ r = μ • r) (hel : l ᵥ* A = μ • l) :
    A * perronRankOne r l = μ • perronRankOne r l ∧
      perronRankOne r l * A = μ • perronRankOne r l := by
  constructor
  · ext i j
    change (∑ a, A i a * (r a * l j)) = μ * (r i * l j)
    simp_rw [← mul_assoc]
    rw [← Finset.sum_mul]
    have he := congrFun her i
    change (∑ a, A i a * r a) = μ * r i at he
    rw [he] <;> ring
  · ext i j
    change (∑ a, r i * l a * A a j) = μ * (r i * l j)
    simp_rw [mul_assoc]
    rw [← Finset.mul_sum]
    have he := congrFun hel j
    change (∑ a, l a * A a j) = μ * l j at he
    rw [he] <;> ring

theorem perronRankOne_range (r l : ι → K) (hp : l ⬝ᵥ r = 1) :
    LinearMap.range (perronRankOne r l).mulVecLin = Submodule.span K {r} := by
  let φ : (ι → K) →ₗ[K] K :=
    { toFun := fun v => l ⬝ᵥ v, map_add' := dotProduct_add l,
      map_smul' := fun c v => dotProduct_smul c l v }
  have he : (perronRankOne r l).mulVecLin = eigenProjection r φ := by
    apply LinearMap.ext
    intro v
    exact perronRankOne_mulVec r l v
  rw [he]
  exact eigenProjection_range r φ hp

theorem perronRankOne_ker (r l : ι → K) (hr : r ≠ 0) :
    ∀ v, v ∈ LinearMap.ker (perronRankOne r l).mulVecLin ↔ l ⬝ᵥ v = 0 := by
  intro v
  simp [LinearMap.mem_ker, Matrix.mulVecLin_apply, perronRankOne_mulVec, smul_eq_zero, hr]
end RankOne

section Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

def complexDotFunctional (l : ι → ℝ) : (ι → ℂ) →ₗ[ℂ] ℂ where
  toFun v := (fun i => (l i : ℂ)) ⬝ᵥ v
  map_add' := dotProduct_add _
  map_smul' := fun c v => dotProduct_smul c _ v

theorem complex_left_eigenfunctional (A : Matrix ι ι ℝ) {ρ : ℝ} (l : ι → ℝ)
    (hel : l ᵥ* A = ρ • l) (v : ι → ℂ) :
    complexDotFunctional l ((A.map (algebraMap ℝ ℂ)) *ᵥ v) =
      (ρ : ℂ) * complexDotFunctional l v := by
  have he : (fun i => (l i : ℂ)) ᵥ* A.map (algebraMap ℝ ℂ) =
      (ρ : ℂ) • (fun i => (l i : ℂ)) := by
    ext i
    have hh := congrArg (fun x : ℝ => (x : ℂ)) (congrFun hel i)
    simpa [Matrix.vecMul, dotProduct, Complex.ofReal_sum, Complex.ofReal_mul] using hh
  change (fun i => (l i : ℂ)) ⬝ᵥ (_ *ᵥ v) = _
  rw [Matrix.dotProduct_mulVec, he, smul_dotProduct]
  rfl

theorem real_perron_complement_bijective (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hp : l ⬝ᵥ r ≠ 0) :
    ∃ hd : ∀ v, dotFunctional l (A.mulVecLin v) = ρ * dotFunctional l v,
      Function.Bijective (eigenComplement A.mulVecLin ρ (dotFunctional l) hd) := by
  have hd (v) : dotFunctional l (A.mulVecLin v) = ρ * dotFunctional l v := by
    change l ⬝ᵥ (A *ᵥ v) = ρ * (l ⬝ᵥ v)
    rw [Matrix.dotProduct_mulVec, hel, smul_dotProduct]; rfl
  exact ⟨hd, eigenComplement_bijective A.mulVecLin ρ r (dotFunctional l) hd hp
    (fun v hv => eigen_eq_smul_of_irreducible A hA hρ r v hr her hv)⟩

theorem complex_perron_complement_bijective (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hp : l ⬝ᵥ r ≠ 0) :
    Function.Bijective (eigenComplement (A.map (algebraMap ℝ ℂ)).mulVecLin
      (ρ : ℂ) (complexDotFunctional l) (complex_left_eigenfunctional A l hel)) := by
  have hpair : complexDotFunctional l (fun i => (r i : ℂ)) ≠ 0 := by
    simpa [complexDotFunctional, dotProduct, ← Complex.ofReal_mul, ← Complex.ofReal_sum] using
      (Complex.ofReal_ne_zero.mpr hp)
  exact eigenComplement_bijective _ _ (fun i => (r i : ℂ)) _ _ hpair
    (fun v hv => complex_eigen_eq_smul_of_irreducible A hA hρ r v hr her hv)

theorem complex_perron_border_bijective (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hp : l ⬝ᵥ r ≠ 0)
    (ψ : (ι → ℂ) →ₗ[ℂ] ℂ) (hq : ψ (fun i => (r i : ℂ)) ≠ 0) :
    Function.Bijective (eigenBorder (A.map (algebraMap ℝ ℂ)).mulVecLin
      (ρ : ℂ) (fun i => (r i : ℂ)) ψ) := by
  have hpair : complexDotFunctional l (fun i => (r i : ℂ)) ≠ 0 := by
    simpa [complexDotFunctional, dotProduct, ← Complex.ofReal_mul, ← Complex.ofReal_sum] using
      (Complex.ofReal_ne_zero.mpr hp)
  exact eigenBorder_bijective _ _ _ (complexDotFunctional l) ψ
    (complex_left_eigenfunctional A l hel) hpair hq
    (fun v hv => complex_eigen_eq_smul_of_irreducible A hA hρ r v hr her hv)

theorem sum_normalized_left (A : Matrix ι ι ℝ) {ρ : ℝ}
    (l : ι → ℝ) (hl : ∀ i, 0 < l i) (hel : l ᵥ* A = ρ • l) :
    0 < ∑ i, l i ∧
    (∀ i, 0 < ((∑ j, l j)⁻¹ • l) i) ∧
    (∑ i, ((∑ j, l j)⁻¹ • l) i) = 1 ∧
    ((∑ j, l j)⁻¹ • l) ᵥ* A = ρ • ((∑ j, l j)⁻¹ • l) := by
  have hs : 0 < ∑ i, l i := Finset.sum_pos (fun i _ => hl i) Finset.univ_nonempty
  refine ⟨hs, fun i => mul_pos (inv_pos.mpr hs) (hl i), ?_, ?_⟩
  · simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum]
    exact inv_mul_cancel₀ hs.ne'
  · rw [Matrix.smul_vecMul, hel, smul_comm]

theorem sum_normalized_left_overlap (l v : ι → ℝ) (hl : ∀ i, 0 < l i)
    (hv : ∀ i, 0 ≤ v i) (hv0 : v ≠ 0) :
    0 < ((∑ j, l j)⁻¹ • l) ⬝ᵥ v ∧
    ((fun i => ((((∑ j, l j)⁻¹ • l) i : ℝ) : ℂ)) ⬝ᵥ
      (fun i => (v i : ℂ))) ≠ 0 := by
  have hs : 0 < ∑ i, l i := Finset.sum_pos (fun i _ => hl i) Finset.univ_nonempty
  have hp := dotProduct_pos_of_nonneg_ne_zero ((∑ j, l j)⁻¹ • l) v
    (fun i => mul_pos (inv_pos.mpr hs) (hl i)) hv hv0
  refine ⟨hp, ?_⟩
  simpa [dotProduct, ← Complex.ofReal_mul, ← Complex.ofReal_sum] using
    Complex.ofReal_ne_zero.mpr hp.ne'
theorem left_eigen_eq_smul_of_irreducible (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (l v : ι → ℝ) (hl : ∀ i, 0 < l i)
    (hel : l ᵥ* A = ρ • l) (hev : v ᵥ* A = ρ • v) : ∃ c : ℝ, v = c • l := by
  apply eigen_eq_smul_of_irreducible Aᵀ hA.transpose hρ l v hl
  · simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hel
  · simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hev

theorem complex_left_eigen_eq_smul_of_irreducible (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (l : ι → ℝ) (v : ι → ℂ) (hl : ∀ i, 0 < l i)
    (hel : l ᵥ* A = ρ • l)
    (hev : v ᵥ* A.map (algebraMap ℝ ℂ) = (ρ : ℂ) • v) :
    ∃ c : ℂ, v = c • (fun i => (l i : ℂ)) := by
  apply complex_eigen_eq_smul_of_irreducible Aᵀ hA.transpose hρ l v hl
  · simpa only [← Matrix.vecMul_transpose, transpose_transpose] using hel
  · simpa only [← Matrix.vecMul_transpose, transpose_transpose, Matrix.transpose_map] using hev

theorem normalized_perron_data_unique (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ σ : ℝ} (hρ : 0 < ρ) (r l s m : ι → ℝ)
    (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i) (hs : ∀ i, 0 < s i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l)
    (hes : A *ᵥ s = σ • s) (hem : m ᵥ* A = σ • m)
    (hrsum : ∑ i, r i = 1) (hssum : ∑ i, s i = 1)
    (hp : l ⬝ᵥ r = 1) (hq : m ⬝ᵥ s = 1) : σ = ρ ∧ s = r ∧ m = l := by
  have hs0 : s ≠ 0 := by intro hz; have := hssum; simp [hz] at this
  have hls : 0 < l ⬝ᵥ s := dotProduct_pos_of_nonneg_ne_zero l s hl (fun i => (hs i).le) hs0
  have hσ : σ = ρ := (left_right_eigenvalue_eq A hls.ne' hes hel).symm
  subst σ
  obtain ⟨c, hc⟩ := eigen_eq_smul_of_irreducible A hA hρ r s hr her hes
  have hc1 : c = 1 := by
    rw [hc] at hssum
    simpa only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, hrsum, mul_one] using hssum
  have hsr : s = r := by simpa [hc1] using hc
  rw [hsr] at hq
  obtain ⟨d, hd⟩ := left_eigen_eq_smul_of_irreducible A hA hρ l m hl hel hem
  have hd1 : d = 1 := by
    rw [hd, smul_dotProduct, hp] at hq
    simpa using hq
  exact ⟨rfl, hsr, by simpa [hd1] using hd⟩
theorem real_perron_border_bijective (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hp : l ⬝ᵥ r ≠ 0)
    (ψ : (ι → ℝ) →ₗ[ℝ] ℝ) (hq : ψ r ≠ 0) :
    Function.Bijective (eigenBorder A.mulVecLin ρ r ψ) := by
  apply eigenBorder_bijective _ _ _ (dotFunctional l) ψ ?_ hp hq
    (fun v hv => eigen_eq_smul_of_irreducible A hA hρ r v hr her hv)
  intro v
  change l ⬝ᵥ (A *ᵥ v) = ρ * (l ⬝ᵥ v)
  rw [Matrix.dotProduct_mulVec, hel, smul_dotProduct]; rfl

/-- Raw irreducibility supplies the finite normalization and bordered inputs.
The analytic branch itself is not constructed here. -/
theorem exists_perron_normalization_data (A : Matrix ι ι ℝ) (hA : A.IsIrreducible) :
    ∃ (ρ : ℝ) (r l : ι → ℝ),
      0 < ρ ∧ (∀ i, 0 < r i) ∧ (∀ i, 0 < l i) ∧
      A *ᵥ r = ρ • r ∧ l ᵥ* A = ρ • l ∧ (∑ i, r i = 1) ∧ l ⬝ᵥ r = 1 ∧
      (perronRankOne r l ^ 2 = perronRankOne r l) ∧
      (∀ ψ : (ι → ℝ) →ₗ[ℝ] ℝ, ψ r ≠ 0 →
        Function.Bijective (eigenBorder A.mulVecLin ρ r ψ)) ∧
      (∀ ψ : (ι → ℂ) →ₗ[ℂ] ℂ, ψ (fun i => (r i : ℂ)) ≠ 0 →
        Function.Bijective (eigenBorder (A.map (algebraMap ℝ ℂ)).mulVecLin
          (ρ : ℂ) (fun i => (r i : ℂ)) ψ)) ∧
      Function.Bijective (eigenBorder (A.map (algebraMap ℝ ℂ)).mulVecLin
        (ρ : ℂ) (fun i => (r i : ℂ)) (complexDotFunctional (fun _ => 1))) := by
  obtain ⟨ρ, r, l, hρ, hr, hl, her, hel, hs, hp⟩ := exists_positive_eigenvectors A hA
  have hp0 : l ⬝ᵥ r ≠ 0 := by rw [hp]; exact one_ne_zero
  refine ⟨ρ, r, l, hρ, hr, hl, her, hel, hs, hp, perronRankOne_sq r l hp,
    fun ψ hψ => real_perron_border_bijective A hA hρ r l hr her hel hp0 ψ hψ,
    fun ψ hψ => complex_perron_border_bijective A hA hρ r l hr her hel hp0 ψ hψ, ?_⟩
  apply complex_perron_border_bijective A hA hρ r l hr her hel hp0
  simp [complexDotFunctional, dotProduct, ← Complex.ofReal_sum, hs]
end Matrix
end Foundations.Optimization
