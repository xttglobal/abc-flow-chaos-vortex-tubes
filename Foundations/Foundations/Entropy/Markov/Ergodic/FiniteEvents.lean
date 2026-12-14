/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.CylinderAverages

/-! Finite unions of actual word cylinders; Walters, finite Markov shifts. -/
noncomputable section
open scoped Classical BigOperators Topology
open MeasureTheory Finset Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

theorem block_event_eq_iUnion (a : ℤ) (n : ℕ) (S : Set (Fin (n+1) → I)) :
    blockEval a n ⁻¹' S = ⋃ w : S, cyl a n w.val := by
  ext x
  simp only [Set.mem_preimage, Set.mem_iUnion, ← blockEval_preimage_singleton,
    Set.mem_singleton_iff]
  exact ⟨fun h => ⟨⟨blockEval a n x, h⟩, rfl⟩, fun ⟨w, h⟩ => h ▸ w.property⟩

theorem cylinders_pairwise_disjoint (a : ℤ) (n : ℕ) (S : Set (Fin (n+1) → I)) :
    Pairwise (fun w v : S => Disjoint (cyl a n w.val) (cyl a n v.val)) := by
  intro w v h
  rw [← blockEval_preimage_singleton, ← blockEval_preimage_singleton]
  exact Disjoint.preimage _ (Set.disjoint_singleton.mpr (Subtype.coe_injective.ne h))

/-- Every finite block event is the disjoint sum of the selected word masses. -/
theorem block_event_real_sum (D : Data I) (a : ℤ) (n : ℕ)
    (S : Set (Fin (n+1) → I)) :
    D.pathLaw.real (blockEval a n ⁻¹' S) =
      ∑ w : S, D.pathLaw.real (cyl a n w.val) := by
  rw [block_event_eq_iUnion]
  exact measureReal_iUnion_fintype (cylinders_pairwise_disjoint a n S)
    (fun w => measurableSet_cyl a n w.val)

/-- Two finite block events give an actual finite disjoint double sum, at every time. -/
theorem block_event_correlation_sum (D : Data I) (m k : ℕ)
    (S T : Set (Fin (2*m+1) → I)) :
    eventCorrelation D (blockEval (-(m : ℤ)) (2*m) ⁻¹' S)
      (blockEval (-(m : ℤ)) (2*m) ⁻¹' T) k =
      ∑ w : S, ∑ v : T, eventCorrelation D (cyl (-(m : ℤ)) (2*m) w.val)
        (cyl (-(m : ℤ)) (2*m) v.val) k := by
  simp only [eventCorrelation, block_event_eq_iUnion, Set.preimage_iUnion,
    Set.iUnion_inter, Set.inter_iUnion]
  rw [Set.iUnion_comm]
  rw [measureReal_iUnion_fintype]
  · apply Finset.sum_congr rfl
    intro w _
    apply measureReal_iUnion_fintype
    · intro v v' hv
      exact (Disjoint.preimage _ (cylinders_pairwise_disjoint _ _ T hv)).mono
        Set.inter_subset_right Set.inter_subset_right
    · intro v
      exact (measurableSet_cyl _ _ _).inter
        ((measurableSet_cyl _ _ _).preimage (measurable_shift.iterate k))
    · intro v
      exact measure_ne_top _ _
  · intro w w' hw
    exact (cylinders_pairwise_disjoint _ _ S hw).mono
      (Set.iUnion_subset fun _ => Set.inter_subset_left)
      (Set.iUnion_subset fun _ => Set.inter_subset_left)
  · intro w
    exact MeasurableSet.iUnion (fun v => (measurableSet_cyl _ _ _).inter
      ((measurableSet_cyl _ _ _).preimage (measurable_shift.iterate k)))

/-- All subsets of one centered finite window have the product Cesàro limit. -/
theorem block_event_correlation_tendsto (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (m : ℕ)
    (S T : Set (Fin (2*m+1) → I)) :
    Tendsto (correlationAverage D (blockEval (-(m : ℤ)) (2*m) ⁻¹' S)
      (blockEval (-(m : ℤ)) (2*m) ⁻¹' T)) atTop
      (𝓝 (D.pathLaw.real (blockEval (-(m : ℤ)) (2*m) ⁻¹' S) *
        D.pathLaw.real (blockEval (-(m : ℤ)) (2*m) ⁻¹' T))) := by
  have h := tendsto_finsetSum Finset.univ (fun w (_ : w ∈ (Finset.univ : Finset S)) =>
    tendsto_finsetSum Finset.univ (fun v (_ : v ∈ (Finset.univ : Finset T)) =>
      centered_correlation_tendsto D hP m w.val v.val))
  convert h using 1
  · funext N
    simp only [correlationAverage, scalarAverage, block_event_correlation_sum]
    rw [Finset.sum_comm]
    simp_rw [Finset.sum_comm (s := Finset.range N), Finset.mul_sum]
  · rw [block_event_real_sum, block_event_real_sum, Finset.sum_mul]
    simp_rw [Finset.mul_sum]

end Foundations.Entropy.Markov.Ergodic
