/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.MarkovEntropy
import Foundations.Entropy.Metric.GeneratorTransfer

/-! The actual admissible subtype generator and its full metric entropy;
Parry (1964), Theorem 5 and the subsequent entropy computation. -/
noncomputable section
open scoped ENNReal
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The actual shift equivalence on the admissible SFT subtype. -/
def subshiftEquiv (E : I → I → Prop) : Markov.SFT E ≃ᵐ Markov.SFT E where
  toFun := Markov.sftShift E
  invFun := Markov.sftUnshift E
  left_inv x := by apply Subtype.ext; exact Markov.unshift_shift x.val
  right_inv x := by apply Subtype.ext; exact Markov.shift_unshift x.val
  measurable_toFun := Markov.measurable_sftShift E
  measurable_invFun := (Markov.measurable_unshift.comp measurable_subtype_coe).subtype_mk

/-- Coordinate zero generates the actual induced measurable space of the admissible subtype. -/
theorem subshift_coordinate_isGenerator (E : I → I → Prop) :
    IsGenerator (subshiftEquiv E) (coordinateZero ∘ (Subtype.val : Markov.SFT E → ℤ → I)) :=
  IsGenerator.comap (subshiftEquiv E) pathShiftEquiv Subtype.val (fun _ => rfl) rfl
    coordinateZero coordinateZero_isGenerator

/-- Subtype finite-name rates agree with their actual path-law pullbacks. -/
theorem subshift_partitionEntropyRate (D : Markov.Data I) (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    letI := D.subshiftLaw_isProbability E hforbid
    partitionEntropyRate (subshiftEquiv E) (D.subshiftLaw E) (coordinateZero ∘ Subtype.val)
      (subshiftEquiv E).measurable (measurable_coordinateZero.comp measurable_subtype_coe) =
        D.edgeEntropy := by
  letI := D.subshiftLaw_isProbability E hforbid
  rw [partitionEntropyRate_pullback (subshiftEquiv E) pathShiftEquiv (D.subshiftLaw E)
    D.pathLaw (subshiftEquiv E).measurable pathShiftEquiv.measurable Subtype.val
    measurable_subtype_coe (D.map_subshiftLaw E hforbid) (fun _ => rfl)
    coordinateZero measurable_coordinateZero, markov_partitionEntropyRate]

/-- Actual subtype finite names retain the stationary block entropy formula. -/
theorem subshift_nameEntropy_succ (D : Markov.Data I) (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) (n : ℕ) :
    letI := D.subshiftLaw_isProbability E hforbid
    nameEntropy (subshiftEquiv E) (D.subshiftLaw E) (coordinateZero ∘ Subtype.val)
      (subshiftEquiv E).measurable (measurable_coordinateZero.comp measurable_subtype_coe) (n+1) =
        entropy D.initialLaw + n * D.edgeEntropy := by
  letI := D.subshiftLaw_isProbability E hforbid
  rw [nameEntropy_pullback (subshiftEquiv E) pathShiftEquiv (D.subshiftLaw E)
    D.pathLaw (subshiftEquiv E).measurable pathShiftEquiv.measurable Subtype.val
    measurable_subtype_coe (D.map_subshiftLaw E hforbid) (fun _ => rfl)
    coordinateZero measurable_coordinateZero, markov_nameEntropy_succ]

/-- Full metric entropy of the actual subtype measure, with no irreducibility hypothesis. -/
theorem subshift_metricEntropy (D : Markov.Data I) (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    letI := D.subshiftLaw_isProbability E hforbid
    metricEntropy (subshiftEquiv E) (D.subshiftLaw E) (subshiftEquiv E).measurable =
      ENNReal.ofReal D.edgeEntropy := by
  letI := D.subshiftLaw_isProbability E hforbid
  rw [metricEntropy_eq_generator (subshiftEquiv E) (D.subshiftLaw E)
    (D.subshift_measurePreserving E hforbid) (coordinateZero ∘ Subtype.val)
    (measurable_coordinateZero.comp measurable_subtype_coe) (subshift_coordinate_isGenerator E),
    subshift_partitionEntropyRate D E hforbid]

end Foundations.Entropy.Metric
