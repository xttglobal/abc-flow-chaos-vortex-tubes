/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.WordPairs
import Foundations.Entropy.Markov.Cylinders
import Foundations.Entropy.Markov.Invariance

/-! Correlations of actual separated cylinders, derived from consecutive-word masses;
Walters, finite Markov shifts. -/
noncomputable section
open scoped Classical BigOperators ENNReal
open MeasureTheory Finset
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- Every event of one finite name is a finite disjoint sum of its actual cylinder masses. -/
theorem pathLaw_block_event_real (D : Data I) (a : ℤ) (N : ℕ)
    (S : Set (Fin (N+1) → I)) :
    D.pathLaw.real (blockEval a N ⁻¹' S) =
      ∑ u, if u ∈ S then blockWeight D N u else 0 := by
  change (D.pathLaw (blockEval a N ⁻¹' S)).toReal = _
  rw [← Measure.map_apply (measurable_blockEval a N) MeasurableSet.of_discrete,
    D.blockLaw_map_eq, PMF.toMeasure_apply_fintype, ENNReal.toReal_sum]
  · apply Finset.sum_congr rfl
    intro u _
    by_cases hu : u ∈ S
    · simp only [Set.indicator_of_mem hu, if_pos hu]
      exact D.blockLaw_mass N u
    · simp [hu]
  · intro u _
    by_cases hu : u ∈ S <;> simp [hu, (D.blockLaw N).toPMF.apply_ne_top]

theorem prefixWord_blockEval (a : ℤ) (p n : ℕ) :
    prefixWord (I := I) p n ∘ blockEval a (p+n) = blockEval a p := rfl

theorem suffixWord_blockEval (a : ℤ) (p n q : ℕ) :
    suffixWord (I := I) p n q ∘ blockEval a (p+(n+q)) = blockEval (a+p+n) q := by
  funext x i
  change x (a+((p+n+i.val : ℕ) : ℤ)) = x (a+p+n+i.val)
  congr 1
  omega

/-- The two cylinders partition into full words on the enclosing consecutive interval. -/
theorem cylinder_pair_eq_block_event (a : ℤ) (p n q : ℕ)
    (w : Fin (p+1) → I) (v : Fin (q+1) → I) :
    cyl a p w ∩ cyl (a+p+n) q v = blockEval a (p+(n+q)) ⁻¹'
      {u | prefixWord p (n+q) u = w ∧ suffixWord p n q u = v} := by
  have hp : blockEval (I := I) a (p+(n+q)) ⁻¹' (prefixWord p (n+q) ⁻¹' {w}) = cyl a p w := by
    rw [← Set.preimage_comp, prefixWord_blockEval, blockEval_preimage_singleton]
  have hs : blockEval (I := I) a (p+(n+q)) ⁻¹' (suffixWord p n q ⁻¹' {v}) = cyl (a+p+n) q v := by
    rw [← Set.preimage_comp, suffixWord_blockEval, blockEval_preimage_singleton]
  rw [← hp, ← hs, ← Set.preimage_inter]
  rfl

/-- The real-mass two-cylinder formula is valid even for zero weights and a zero-edge bridge. -/
theorem cylinder_pair_mass_real (D : Data I) (a : ℤ) (p n q : ℕ)
    (w : Fin (p+1) → I) (v : Fin (q+1) → I) :
    D.pathLaw.real (cyl a p w ∩ cyl (a+p+n) q v) =
      blockWeight D p w * (transitionMatrix D ^ n) (w (Fin.last p)) (v 0) * edgeWeight D q v := by
  rw [cylinder_pair_eq_block_event, pathLaw_block_event_real]
  trans ∑ u : Fin (p+(n+q)+1) → I,
    if prefixWord p (n+q) u = w ∧ suffixWord p n q u = v then
      blockWeight D (p+(n+q)) u else 0
  · apply Finset.sum_congr rfl
    intro u _
    by_cases h : prefixWord p (n+q) u = w ∧ suffixWord p n q u = v <;> simp [h]
  · exact sum_word_pair D p n q w v

/-- The corresponding extended-real mass follows by finite-measure conversion. -/
theorem cylinder_pair_mass (D : Data I) (a : ℤ) (p n q : ℕ)
    (w : Fin (p+1) → I) (v : Fin (q+1) → I) :
    D.pathLaw (cyl a p w ∩ cyl (a+p+n) q v) = ENNReal.ofReal
      (blockWeight D p w * (transitionMatrix D ^ n) (w (Fin.last p)) (v 0) * edgeWeight D q v) := by
  rw [← cylinder_pair_mass_real]
  exact (ENNReal.ofReal_toReal (measure_ne_top D.pathLaw _)).symm

theorem shift_iterate_coordinate (k : ℕ) (x : ℤ → I) (a : ℤ) :
    (shift^[k]) x a = x (a+k) := by
  induction k generalizing a with
  | zero => simp
  | succ k ih =>
      rw [Function.iterate_succ_apply']
      change (shift^[k]) x (a+1) = _
      rw [ih]
      congr 1
      push_cast
      ring

theorem shift_iterate_preimage_cyl (a : ℤ) (n k : ℕ) (v : Fin (n+1) → I) :
    (shift^[k]) ⁻¹' cyl a n v = cyl (a+k) n v := by
  ext x
  simp only [Set.mem_preimage, cyl, Set.mem_setOf_eq, shift_iterate_coordinate]
  apply forall_congr'
  intro i
  have he : a + i.val + k = a + k + i.val := by omega
  rw [he]

/-- Centered-window correlations have the actual bridge-power formula after separation. -/
theorem separated_cylinder_mass_real (D : Data I) (m k : ℕ) (hk : 2*m ≤ k)
    (w v : Fin (2*m+1) → I) :
    D.pathLaw.real (cyl (-(m : ℤ)) (2*m) w ∩ (shift^[k]) ⁻¹' cyl (-(m : ℤ)) (2*m) v) =
      blockWeight D (2*m) w * (transitionMatrix D ^ (k-2*m)) (w (Fin.last (2*m))) (v 0) *
        edgeWeight D (2*m) v := by
  rw [shift_iterate_preimage_cyl]
  have he : -(m : ℤ) + (2*m : ℕ) + (k-2*m : ℕ) = -(m : ℤ) + k := by omega
  rw [← he]
  exact cylinder_pair_mass_real D (-(m : ℤ)) (2*m) (k-2*m) (2*m) w v

/-- The raw cylinder weight has the same real value as the finite measure. -/
theorem pathLaw_cyl_real (D : Data I) (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) :
    D.pathLaw.real (cyl a n w) = blockWeight D n w := by
  simp only [Measure.real, D.pathLaw_cyl, ENNReal.toReal_ofReal (D.blockWeight_nonneg n w)]

end Foundations.Entropy.Markov.Ergodic
