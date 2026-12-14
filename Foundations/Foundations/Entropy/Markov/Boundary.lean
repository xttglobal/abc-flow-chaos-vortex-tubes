/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Deterministic
import Foundations.Entropy.Markov.NameEntropy

/-! Explicit stationary-chain boundaries.

Period two, reducible identity transitions and zero transitions satisfy the
constructor. A zero stationary coordinate does not satisfy its reverse-row
contract. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset
namespace Foundations.Entropy.Markov

/-- The two-state alternating transition with uniform stationary mass. -/
def flipData : Data (Fin 2) where
  P i j := if i ≠ j then 1 else 0
  pi _ := 1/2
  hP i j := by split <;> norm_num
  hrow i := by fin_cases i <;> norm_num [Fin.sum_univ_two]
  hpi _ := by norm_num
  hmass := by norm_num [Fin.sum_univ_two]
  hstat j := by fin_cases j <;> norm_num [Fin.sum_univ_two]

/-- The reducible identity transition with the same strictly positive stationary mass. -/
def identityData : Data (Fin 2) where
  P i j := if i = j then 1 else 0
  pi _ := 1/2
  hP i j := by split <;> norm_num
  hrow i := by fin_cases i <;> norm_num [Fin.sum_univ_two]
  hpi _ := by norm_num
  hmass := by norm_num [Fin.sum_univ_two]
  hstat j := by fin_cases j <;> norm_num [Fin.sum_univ_two]

section Two
variable [MeasurableSpace (Fin 2)] [DiscreteMeasurableSpace (Fin 2)]

/-- The two explicit alternating integer paths, defined by integer parity. -/
def alternatingPath (b : Fin 2) (k : ℤ) : Fin 2 := if k % 2 = 0 then b else Equiv.swap 0 1 b

theorem swap_orbit_eq_alternating (b : Fin 2) : orbit (Equiv.swap 0 1) b = alternatingPath b := by
  ext k
  have he : (Equiv.swap (0 : Fin 2) 1) ^ (2 : ℕ) = 1 := by simp [pow_two]
  rw [orbit, zpow_eq_zpow_emod' k he]
  by_cases hk : k % 2 = 0
  · simp [alternatingPath, hk]
  · have hk' : k % 2 = 1 := by omega
    simp [alternatingPath, hk, hk']

/-- Shift exchanges the two alternating paths. -/
theorem shift_alternatingPath (b : Fin 2) : shift (alternatingPath b) = alternatingPath (Equiv.swap 0 1 b) := by
  ext k
  by_cases hk : k % 2 = 0
  · have hk' : (k+1) % 2 = 1 := by omega
    simp [shift, alternatingPath, hk, hk']
  · have hk' : (k+1) % 2 = 0 := by omega
    simp [shift, alternatingPath, hk, hk']

theorem alternating_paths_distinct : alternatingPath (0 : Fin 2) ≠ alternatingPath 1 := by
  intro h
  have hh := congrFun h 0
  norm_num [alternatingPath] at hh

theorem alternating_period_two (b : Fin 2) : shift (shift (alternatingPath b)) = alternatingPath b := by
  simp only [shift_alternatingPath, Equiv.swap_apply_self]

theorem uniformTwo_initialMeasure (D : Data (Fin 2)) (hpi : ∀ i, D.pi i = 1/2) :
    D.initialLaw.toPMF.toMeasure =
      ENNReal.ofReal (1/2) • Measure.dirac 0 + ENNReal.ofReal (1/2) • Measure.dirac 1 := by
  apply Measure.ext_of_singleton
  intro i
  rw [PMF.toMeasure_apply_singleton _ _ (measurableSet_singleton _)]
  change ENNReal.ofReal (D.pi i) = _
  fin_cases i <;> simp [hpi, Measure.add_apply, Measure.smul_apply, Measure.dirac_apply',
    Set.indicator_apply]

/-- The actual period-two law is the half-weight mixture of the two alternating paths. -/
theorem flip_pathLaw : flipData.pathLaw =
    ENNReal.ofReal (1/2) • Measure.dirac (alternatingPath 0) +
      ENNReal.ofReal (1/2) • Measure.dirac (alternatingPath 1) := by
  rw [flipData.pathLaw_deterministic (Equiv.swap 0 1) (by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [flipData])]
  rw [uniformTwo_initialMeasure flipData (fun _ => rfl)]
  rw [Measure.map_add _ _ (measurable_of_finite (orbit (Equiv.swap (0 : Fin 2) 1)))]
  simp only [Measure.map_smul, Measure.map_dirac' (measurable_of_finite (orbit (Equiv.swap (0 : Fin 2) 1))),
    swap_orbit_eq_alternating]

/-- Compatible period-two words have mass one half; incompatible words are null. -/
theorem flip_cylinder (a : ℤ) (n : ℕ) (w : Fin (n+1) → Fin 2) :
    flipData.pathLaw (cyl a n w) =
      if ∀ k : Fin n, w k.castSucc ≠ w k.succ then ENNReal.ofReal (1/2) else 0 := by
  rw [flipData.pathLaw_cyl]
  by_cases hw : ∀ k : Fin n, w k.castSucc ≠ w k.succ
  · simp [blockWeight, flipData, hw]
  · obtain ⟨k, hk⟩ := not_forall.mp hw
    have hz : flipData.P (w k.castSucc) (w k.succ) = 0 := by simp [flipData, hk]
    rw [blockWeight, Finset.prod_eq_zero (mem_univ k) hz]
    simp [hw]

/-- The actual reducible identity law is a mixture of the two constant paths. -/
theorem identity_pathLaw : identityData.pathLaw =
    ENNReal.ofReal (1/2) • Measure.dirac (fun _ : ℤ => (0 : Fin 2)) +
      ENNReal.ofReal (1/2) • Measure.dirac (fun _ : ℤ => (1 : Fin 2)) := by
  rw [identityData.pathLaw_deterministic 1 (by
    intro i j h
    simp only [Equiv.Perm.one_apply] at h
    simp [identityData, Ne.symm h])]
  rw [uniformTwo_initialMeasure identityData (fun _ => rfl)]
  rw [Measure.map_add _ _ (measurable_of_finite (orbit (1 : Equiv.Perm (Fin 2))))]
  have ho (i : Fin 2) : orbit (1 : Equiv.Perm (Fin 2)) i = (fun _ : ℤ => i) := by
    ext k
    simp [orbit]
  simp only [Measure.map_smul, Measure.map_dirac' (measurable_of_finite (orbit (1 : Equiv.Perm (Fin 2)))), ho]

end Two

section Singleton
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I] [Subsingleton I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- On a singleton alphabet the numerical inputs force every entry to be one. -/
theorem singleton_entries (D : Data I) (i j : I) : D.P i j = 1 ∧ D.pi i = 1 := by
  letI : Unique I := { default := i, uniq := fun j => Subsingleton.elim j i }
  have hd : (default : I) = i := Subsingleton.elim _ _
  constructor
  · simpa [hd, Subsingleton.elim j i] using D.hrow i
  · simpa [hd] using D.hmass

/-- The singleton path law is the actual Dirac mass on its constant path. -/
theorem singleton_pathLaw (D : Data I) (i : I) : D.pathLaw = Measure.dirac (fun _ : ℤ => i) := by
  symm
  apply D.pathLaw_unique _ (by simp)
  intro a n w
  have hw : w = fun _ => i := Subsingleton.elim _ _
  subst w
  simp [cyl, blockWeight, (singleton_entries D i i).1, (singleton_entries D i i).2,
    Measure.dirac_apply', Set.indicator_apply]

theorem singleton_edgeEntropy (D : Data I) : D.edgeEntropy = 0 := by
  rw [D.edgeEntropy_eq_log_sum]
  simp only [(singleton_entries D _ _).1, Real.log_one, mul_zero, Finset.sum_const_zero, neg_zero]

theorem singleton_block_entropy (D : Data I) (n : ℕ) : entropy (D.blockLaw n) = 0 := by
  rw [D.block_entropy, singleton_edgeEntropy]
  have hp : ∀ i, D.pi i = 1 := fun i => (singleton_entries D i i).2
  simp only [D.entropy_initialLaw, hp, Real.negMulLog_one,
    Finset.sum_const_zero, mul_zero, add_zero]

end Singleton

/-- The stationary vector with a zero coordinate on the two-state identity matrix. -/
def zeroCoordinateMass : Fin 2 → ℝ := ![1,0]

theorem zeroCoordinate_stationary :
    (∑ i, zeroCoordinateMass i) = 1 ∧
      ∀ j, ∑ i, zeroCoordinateMass i * identityData.P i j = zeroCoordinateMass j := by
  constructor
  · norm_num [zeroCoordinateMass, Fin.sum_univ_two]
  · intro j
    fin_cases j <;> norm_num [zeroCoordinateMass, identityData, Fin.sum_univ_two]

/-- The displayed reverse formula has a zero row at the zero-mass coordinate. -/
theorem zeroCoordinate_reverse_row :
    ∑ j, reverse identityData.P zeroCoordinateMass 1 j = 0 := by
  simp [reverse, zeroCoordinateMass]

theorem zeroCoordinate_reverse_not_stochastic :
    ¬ (∀ i, ∑ j, reverse identityData.P zeroCoordinateMass i j = 1) := by
  intro h
  have hh := h 1
  rw [zeroCoordinate_reverse_row] at hh
  norm_num at hh

theorem zeroCoordinate_not_positive : ¬ (∀ i, 0 < zeroCoordinateMass i) := by
  intro h
  have hh := h 1
  norm_num [zeroCoordinateMass] at hh

end Foundations.Entropy.Markov
