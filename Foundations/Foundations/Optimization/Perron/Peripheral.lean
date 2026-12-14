/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Optimization.Perron.Spectrum
import Foundations.Optimization.Perron.Parry

/-! # Peripheral phases and primitive strict domination

Finite Perron–Frobenius phase statements. Positive
right eigenvectors give stochastic diagonal similarity. Peripheral eigenvectors
have constant normalized modulus, and positive entries impose a phase relation.
No period classification or convergence of powers is asserted.
-/
namespace Foundations.Optimization
open Matrix
open scoped BigOperators
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

theorem parryTransition_pow (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r : ι → ℝ) (hr : ∀ i, 0 < r i) (k : ℕ) (i j : ι) :
    (parryTransition A ρ r ^ k) i j = (A ^ k) i j * r j / (ρ ^ k * r i) := by
  induction k generalizing i j with
  | zero =>
    by_cases h : i = j
    · subst j; simp [(hr i).ne']
    · simp [h]
  | succ k ih =>
    rw [pow_succ, Matrix.mul_apply, pow_succ, Matrix.mul_apply]
    simp_rw [ih, parryTransition]
    rw [Finset.sum_mul, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro a _
    field_simp [hρ.ne', (hr a).ne', (hr i).ne']
    ring

theorem parryTransition_irreducible (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r : ι → ℝ) (hr : ∀ i, 0 < r i) :
    (parryTransition A ρ r).IsIrreducible := by
  have hn : ∀ i j, 0 ≤ parryTransition A ρ r i j := fun i j =>
    div_nonneg (mul_nonneg (hA.nonneg i j) (hr j).le) (mul_pos hρ (hr i)).le
  apply (Matrix.isIrreducible_iff_exists_pow_pos hn).mpr
  intro i j
  obtain ⟨k, hk, hp⟩ := (Matrix.isIrreducible_iff_exists_pow_pos hA.nonneg).mp hA i j
  refine ⟨k, hk, ?_⟩
  rw [parryTransition_pow A hρ r hr]
  exact div_pos (mul_pos hp (hr j)) (mul_pos (pow_pos hρ k) (hr i))

theorem parryTransition_primitive (A : Matrix ι ι ℝ) (hA : A.IsPrimitive)
    {ρ : ℝ} (hρ : 0 < ρ) (r : ι → ℝ) (hr : ∀ i, 0 < r i) :
    (parryTransition A ρ r).IsPrimitive := by
  refine ⟨fun i j => div_nonneg (mul_nonneg (hA.nonneg i j) (hr j).le)
    (mul_pos hρ (hr i)).le, ?_⟩
  obtain ⟨k, hk, hp⟩ := hA.exists_pos_pow
  refine ⟨k, hk, fun i j => ?_⟩
  rw [parryTransition_pow A hρ r hr]
  exact div_pos (mul_pos (hp i j) (hr j)) (mul_pos (pow_pos hρ k) (hr i))

theorem peripheral_stochastic_norm_constant (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.rowStochastic ℝ ι) (hirr : P.IsIrreducible)
    (π : ι → ℝ) (hπ : ∀ i, 0 < π i) (hstat : π ᵥ* P = π)
    {η : ℂ} (hη : ‖η‖ = 1) (w : ι → ℂ) (hw : w ≠ 0)
    (he : P.map (algebraMap ℝ ℂ) *ᵥ w = η • w) :
    ∃ c : ℝ, 0 < c ∧ ∀ i, ‖w i‖ = c := by
  let a : ι → ℝ := fun i => ‖w i‖
  have hn := (Matrix.mem_rowStochastic_iff_sum.mp hP).1
  have hsub (i : ι) : a i ≤ (P *ᵥ a) i := by
    calc
      a i = ‖(P.map (algebraMap ℝ ℂ) *ᵥ w) i‖ := by
        rw [he]
        simp [a, hη, norm_mul]
      _ ≤ ∑ j, ‖(P i j : ℂ) * w j‖ := norm_sum_le _ _
      _ = (P *ᵥ a) i := by
        simp [Matrix.mulVec, dotProduct, a, norm_mul, Complex.norm_real,
          Real.norm_of_nonneg (hn i _)]
  have hz : π ⬝ᵥ (P *ᵥ a - a) = 0 := by
    rw [dotProduct_sub, Matrix.dotProduct_mulVec, hstat, sub_self]
  have hfix : P *ᵥ a = a := by
    by_contra hh
    have hp := dotProduct_pos_of_nonneg_ne_zero π (P *ᵥ a - a) hπ
      (fun i => sub_nonneg.mpr (hsub i)) (sub_ne_zero.mpr hh)
    rw [hz] at hp
    exact lt_irrefl 0 hp
  have hone : P *ᵥ (fun _ => (1 : ℝ)) = (fun _ => 1) := by
    ext i
    simpa [Matrix.mulVec, dotProduct] using Matrix.sum_row_of_mem_rowStochastic hP i
  obtain ⟨c, hc⟩ := fixed_eq_smul_of_irreducible P hirr (fun _ => 1) a
    (fun _ => zero_lt_one) hone hfix
  have hc' (i : ι) : ‖w i‖ = c := by simpa [a] using congrFun hc i
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hw
  exact ⟨c, (hc' i) ▸ norm_pos_iff.mpr hi, hc'⟩

/-- Equality of a unit-modulus weighted average forces equality on every positive edge. -/
theorem unit_average_phase (p : ι → ℝ) (hp : ∀ j, 0 ≤ p j)
    (hs : ∑ j, p j = 1) (u : ι → ℂ) (hu : ∀ j, ‖u j‖ = 1)
    (z : ℂ) (hz : ‖z‖ = 1) (he : ∑ j, (p j : ℂ) * u j = z) :
    ∀ j, 0 < p j → u j = z := by
  have hre : (∑ j, p j * (u j * star z).re) = 1 := by
    have hh := congrArg Complex.re (congrArg (fun x : ℂ => x * star z) he)
    simpa [Finset.sum_mul, mul_assoc, Complex.mul_re, ← Complex.normSq_apply,
      Complex.normSq_eq_norm_sq, hz] using hh
  have hsum : (∑ j, p j * Complex.normSq (u j - z)) = 0 := by
    simp_rw [Complex.normSq_sub, Complex.normSq_eq_norm_sq, hu, hz]
    simp only [one_pow, mul_sub, mul_add, mul_one, Finset.sum_sub_distrib,
      Finset.sum_add_distrib]
    have hh : (∑ j, p j * (2 * (u j * star z).re)) = 2 := by
      simp_rw [mul_left_comm (p _) 2, ← Finset.mul_sum, hre, mul_one]
    change (∑ j, p j) + (∑ j, p j) - (∑ j, p j * (2 * (u j * star z).re)) = 0
    rw [hs, hh]
    norm_num
  intro j hj
  have hzero : p j * Complex.normSq (u j - z) = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => mul_nonneg (hp j) (Complex.normSq_nonneg _))).mp
      hsum j (Finset.mem_univ j)
  exact sub_eq_zero.mp (Complex.normSq_eq_zero.mp ((mul_eq_zero.mp hzero).resolve_left hj.ne'))

theorem parry_complex_similarity (A : Matrix ι ι ℝ) {ρ : ℝ} (hρ : 0 < ρ)
    (r : ι → ℝ) (hr : ∀ i, 0 < r i) (v : ι → ℂ) (z : ℂ) :
    A.map (algebraMap ℝ ℂ) *ᵥ v = z • v ↔
    (parryTransition A ρ r).map (algebraMap ℝ ℂ) *ᵥ (fun i => v i / (r i : ℂ)) =
      (z / (ρ : ℂ)) • (fun i => v i / (r i : ℂ)) := by
  have hcρ : (ρ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hρ.ne'
  have hcr (i : ι) : (r i : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (hr i).ne'
  have hpoint (i : ι) :
      ((parryTransition A ρ r).map (algebraMap ℝ ℂ) *ᵥ
        (fun j => v j / (r j : ℂ))) i =
      (A.map (algebraMap ℝ ℂ) *ᵥ v) i / ((ρ : ℂ) * (r i : ℂ)) := by
    change (∑ j, ((A i j * r j / (ρ * r i) : ℝ) : ℂ) * (v j / (r j : ℂ))) =
      (∑ j, (A i j : ℂ) * v j) / ((ρ : ℂ) * (r i : ℂ))
    simp only [Complex.ofReal_div, Complex.ofReal_mul]
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    field_simp [hcρ, hcr]
  constructor
  · intro he
    ext i
    rw [hpoint, he]
    simp only [Pi.smul_apply, smul_eq_mul]
    field_simp [hcρ, hcr]
  · intro he
    ext i
    have hh := congrFun he i
    rw [hpoint] at hh
    simp only [Pi.smul_apply, smul_eq_mul] at hh ⊢
    field_simp [hcρ, hcr] at hh ⊢
    linear_combination hh

theorem peripheral_stochastic_phase (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.rowStochastic ℝ ι) (hirr : P.IsIrreducible)
    (π : ι → ℝ) (hπ : ∀ i, 0 < π i) (hstat : π ᵥ* P = π)
    {η : ℂ} (hη : ‖η‖ = 1) (w : ι → ℂ) (hw : w ≠ 0)
    (he : P.map (algebraMap ℝ ℂ) *ᵥ w = η • w) :
    ∃ u : ι → ℂ, (∀ i, ‖u i‖ = 1) ∧
      ∀ i j, 0 < P i j → u j = η * u i := by
  obtain ⟨c, hc, hmod⟩ := peripheral_stochastic_norm_constant P hP hirr π hπ hstat hη w hw he
  let u : ι → ℂ := (c : ℂ)⁻¹ • w
  have hu (i : ι) : ‖u i‖ = 1 := by
    simp [u, norm_mul, norm_inv, Complex.norm_real, Real.norm_of_nonneg hc.le, hmod, hc.ne']
  have heu : P.map (algebraMap ℝ ℂ) *ᵥ u = η • u := by
    rw [Matrix.mulVec_smul, he, smul_comm]
  refine ⟨u, hu, fun i j hj => ?_⟩
  apply unit_average_phase (P i) ((Matrix.mem_rowStochastic_iff_sum.mp hP).1 i)
    (Matrix.sum_row_of_mem_rowStochastic hP i) u hu (η * u i)
    (by rw [norm_mul, hη, hu, one_mul]) (congrFun heu i) j hj

theorem phase_eigenvector (A : Matrix ι ι ℝ) (hA : ∀ i j, 0 ≤ A i j)
    {ρ : ℝ} (r : ι → ℝ) (her : A *ᵥ r = ρ • r) (η : ℂ) (u : ι → ℂ)
    (hphase : ∀ i j, 0 < A i j → u j = η * u i) :
    A.map (algebraMap ℝ ℂ) *ᵥ (fun i => (r i : ℂ) * u i) =
      ((ρ : ℂ) * η) • (fun i => (r i : ℂ) * u i) := by
  ext i
  change (∑ j, (A i j : ℂ) * ((r j : ℂ) * u j)) = _
  have hh (j : ι) : (A i j : ℂ) * ((r j : ℂ) * u j) =
      ((A i j : ℂ) * (r j : ℂ)) * (η * u i) := by
    by_cases hz : A i j = 0
    · simp [hz]
    · rw [hphase i j ((hA i j).lt_of_ne (Ne.symm hz))]; ring
  simp_rw [hh]
  rw [← Finset.sum_mul]
  have he := congrFun (complexify_eigenvector A r her) i
  change (∑ j, (A i j : ℂ) * (r j : ℂ)) = (ρ : ℂ) * (r i : ℂ) at he
  rw [he]
  simp only [Pi.smul_apply, smul_eq_mul]
  ring

theorem peripheral_iff_phase (A : Matrix ι ι ℝ) (hA : A.IsIrreducible)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (hl : ∀ i, 0 < l i) (her : A *ᵥ r = ρ • r)
    (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1)
    (η : ℂ) (hη : ‖η‖ = 1) :
    Polynomial.IsRoot (A.map (algebraMap ℝ ℂ)).charpoly ((ρ : ℂ) * η) ↔
      ∃ u : ι → ℂ, (∀ i, ‖u i‖ = 1) ∧
        ∀ i j, 0 < A i j → u j = η * u i := by
  constructor
  · intro hz
    have he : Module.End.HasEigenvalue (A.map (algebraMap ℝ ℂ)).mulVecLin ((ρ : ℂ) * η) := by
      rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_mulVecLin]; exact hz
    obtain ⟨v, hv⟩ := he.exists_hasEigenvector
    let w : ι → ℂ := fun i => v i / (r i : ℂ)
    have hw : w ≠ 0 := by
      intro hz
      apply hv.2
      ext i
      have hi := congrFun hz i
      simpa [w, (Complex.ofReal_ne_zero.mpr (hr i).ne')] using hi
    have hew : (parryTransition A ρ r).map (algebraMap ℝ ℂ) *ᵥ w = η • w := by
      have hh := (parry_complex_similarity A hρ r hr v ((ρ : ℂ) * η)).mp hv.apply_eq_smul
      simpa [w, mul_div_cancel_left₀ _ (Complex.ofReal_ne_zero.mpr hρ.ne')] using hh
    obtain ⟨u, hu, hed⟩ := peripheral_stochastic_phase _
      (parry_rowStochastic A hA.nonneg hρ r hr her)
      (parryTransition_irreducible A hA hρ r hr)
      (parryMass r l) (fun i => mul_pos (hl i) (hr i))
      (parry_stationary A hρ r l hr hl hel hpair).2 hη w hw hew
    exact ⟨u, hu, fun i j hij => hed i j ((parry_transition_pos_iff A hρ r hr i j).mpr hij)⟩
  · rintro ⟨u, hu, hedge⟩
    have hn : (fun i => (r i : ℂ) * u i) ≠ 0 := by
      intro hz
      have hh := congrFun hz (Classical.arbitrary ι)
      have hr0 := Complex.ofReal_ne_zero.mpr (hr (Classical.arbitrary ι)).ne'
      have hu0 : u (Classical.arbitrary ι) ≠ 0 := by
        intro hh
        have := hu (Classical.arbitrary ι)
        simp [hh] at this
      exact (mul_ne_zero hr0 hu0) hh
    have he := Module.End.hasEigenvalue_of_hasEigenvector
      (show Module.End.HasEigenvector (A.map (algebraMap ℝ ℂ)).mulVecLin ((ρ : ℂ) * η)
        (fun i => (r i : ℂ) * u i) from
        ⟨(Module.End.mem_eigenspace_iff).mpr (phase_eigenvector A hA.nonneg r her η u hedge), hn⟩)
    simpa only [Matrix.charpoly_mulVecLin] using
      (Module.End.hasEigenvalue_iff_isRoot_charpoly _ _).mp he

theorem phase_along_power (A : Matrix ι ι ℝ) (hA : ∀ i j, 0 ≤ A i j)
    (η : ℂ) (u : ι → ℂ) (hphase : ∀ i j, 0 < A i j → u j = η * u i)
    (k : ℕ) (i j : ι) (hp : 0 < (A ^ k) i j) : u j = η ^ k * u i := by
  induction k generalizing i j with
  | zero =>
    by_cases hij : i = j
    · simp [hij]
    · simp [hij] at hp
  | succ k ih =>
    rw [pow_succ, Matrix.mul_apply] at hp
    obtain ⟨a, _, ha⟩ := (Finset.sum_pos_iff_of_nonneg
      (fun a _ => mul_nonneg (Matrix.pow_apply_nonneg hA k i a) (hA a j))).mp hp
    have hka : 0 < (A ^ k) i a := (mul_pos_iff.mp ha).resolve_right
      (fun h => (not_lt_of_ge (Matrix.pow_apply_nonneg hA k i a)) h.1) |>.1
    have haj : 0 < A a j := (mul_pos_iff_of_pos_left hka).mp ha
    rw [hphase a j haj, ih i a hka, pow_succ]
    ring

theorem primitive_phase_eq_one (A : Matrix ι ι ℝ) (hA : A.IsPrimitive)
    (η : ℂ) (u : ι → ℂ) (hu : ∀ i, ‖u i‖ = 1)
    (hphase : ∀ i j, 0 < A i j → u j = η * u i) : η = 1 := by
  obtain ⟨m, hm, hp⟩ := hA.exists_pos_pow
  let i : ι := Classical.arbitrary ι
  have hu0 (j : ι) : u j ≠ 0 := by
    intro hz
    have := hu j
    simp [hz] at this
  have hm1 : η ^ m = 1 := by
    have hh := phase_along_power A hA.nonneg η u hphase m i i (hp i i)
    exact (mul_right_cancel₀ (hu0 i) (by simpa using hh.symm))
  have hc (j : ι) : u j = u i := by
    simpa [hm1] using phase_along_power A hA.nonneg η u hphase m i j (hp i j)
  obtain ⟨j, hj⟩ := irreducible_row_exists_pos A hA.isIrreducible i
  have hh := hphase i j hj
  rw [hc j] at hh
  exact mul_right_cancel₀ (hu0 i) (by simpa using hh.symm)

theorem primitive_root_strict_gap (A : Matrix ι ι ℝ) (hA : A.IsPrimitive)
    {ρ : ℝ} (hρ : 0 < ρ) (r l : ι → ℝ) (hr : ∀ i, 0 < r i)
    (hl : ∀ i, 0 < l i) (her : A *ᵥ r = ρ • r)
    (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1)
    {z : ℂ} (hz : Polynomial.IsRoot (A.map (algebraMap ℝ ℂ)).charpoly z)
    (hne : z ≠ (ρ : ℂ)) : ‖z‖ < ρ := by
  have hle := charpoly_root_norm_le A hA.nonneg r hr her hz
  apply lt_of_le_of_ne hle
  intro heq
  let η : ℂ := z / (ρ : ℂ)
  have hη : ‖η‖ = 1 := by
    simp [η, norm_div, Complex.norm_real, Real.norm_of_nonneg hρ.le, heq, hρ.ne']
  have hmul : (ρ : ℂ) * η = z := by
    dsimp [η]
    field_simp [Complex.ofReal_ne_zero.mpr hρ.ne']
  obtain ⟨u, hu, hedge⟩ := (peripheral_iff_phase A hA.isIrreducible hρ r l hr hl
    her hel hpair η hη).mp (hmul.symm ▸ hz)
  have hone := primitive_phase_eq_one A hA η u hu hedge
  exact hne (by simpa [hone] using hmul.symm)

theorem exists_primitive_perron_data (A : Matrix ι ι ℝ) (hA : A.IsPrimitive) :
    ∃ (ρ : ℝ) (r l : ι → ℝ),
      0 < ρ ∧ (∀ i, 0 < r i) ∧ (∀ i, 0 < l i) ∧
      A *ᵥ r = ρ • r ∧ l ᵥ* A = ρ • l ∧
      (∑ i, r i = 1) ∧ l ⬝ᵥ r = 1 ∧
      Polynomial.rootMultiplicity ρ A.charpoly = 1 ∧
      Polynomial.rootMultiplicity (ρ : ℂ) (A.map (algebraMap ℝ ℂ)).charpoly = 1 ∧
      spectralRadius ℂ (A.map (algebraMap ℝ ℂ)) = ENNReal.ofReal ρ ∧
      (∀ z : ℂ, Polynomial.IsRoot (A.map (algebraMap ℝ ℂ)).charpoly z → ‖z‖ ≤ ρ) ∧
      (∀ z : ℂ, Polynomial.IsRoot (A.map (algebraMap ℝ ℂ)).charpoly z →
        z ≠ (ρ : ℂ) → ‖z‖ < ρ) := by
  obtain ⟨ρ, r, l, hρ, hr, hl, her, hel, hs, hp, hm, hmc, hrad, hweak⟩ :=
    exists_perron_data A hA.isIrreducible
  exact ⟨ρ, r, l, hρ, hr, hl, her, hel, hs, hp, hm, hmc, hrad, hweak,
    fun z hz hne => primitive_root_strict_gap A hA hρ r l hr hl her hel hp hz hne⟩

end Foundations.Optimization
