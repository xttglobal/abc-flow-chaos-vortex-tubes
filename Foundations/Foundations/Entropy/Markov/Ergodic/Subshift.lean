/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.Invariant
import Foundations.Entropy.Markov.Subshift

/-! Ergodicity on the actual admissible subtype, using both shift directions;
Walters, finite Markov shifts. -/
noncomputable section
open scoped Classical
open MeasureTheory Set Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The image of an invariant subtype event is exactly invariant in the ambient path space. -/
theorem subtype_image_invariant (E : I → I → Prop) (A : Set (SFT E))
    (hA : sftShift E ⁻¹' A = A) :
    shift ⁻¹' (Subtype.val '' A) = Subtype.val '' A := by
  have hm (z : SFT E) : sftShift E z ∈ A ↔ z ∈ A := by
    change z ∈ sftShift E ⁻¹' A ↔ z ∈ A
    rw [hA]
  ext x
  constructor
  · rintro ⟨y, hy, he⟩
    refine ⟨sftUnshift E y, (hm _).mp ?_, ?_⟩
    · have hi : sftShift E (sftUnshift E y) = y := by
        apply Subtype.ext
        exact shift_unshift y.val
      rwa [hi]
    · change unshift y.val = x
      rw [he, unshift_shift]
  · rintro ⟨y, hy, rfl⟩
    exact ⟨sftShift E y, (hm y).mpr hy, rfl⟩

theorem subshift_invariant_measure_zero_or_one (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) (A : Set (SFT E))
    (hA : MeasurableSet A) (hInv : sftShift E ⁻¹' A = A) :
    D.subshiftLaw E A = 0 ∨ D.subshiftLaw E A = 1 := by
  have hm : MeasurableSet (Subtype.val '' A : Set (ℤ → I)) :=
    (MeasurableEmbedding.subtype_coe (measurableSet_admissible E)).measurableSet_image.mpr hA
  have hz := invariant_measure_zero_or_one D hP (Subtype.val '' A) hm
    (subtype_image_invariant E A hInv)
  have he : D.pathLaw (Subtype.val '' A) = D.subshiftLaw E A := by
    rw [← D.map_subshiftLaw E hforbid, Measure.map_apply measurable_subtype_coe hm]
    rw [Set.preimage_image_eq _ Subtype.coe_injective]
  rwa [he] at hz

/-- The constructed admissible-subtype shift is ergodic for its actual comap law. -/
theorem subshiftLaw_ergodic (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    _root_.Ergodic (sftShift E) (D.subshiftLaw E) := by
  letI := D.subshiftLaw_isProbability E hforbid
  refine ⟨D.subshift_measurePreserving E hforbid, ?_⟩
  refine ⟨fun A hA hInv => ?_⟩
  apply eventuallyConst_set'.mpr
  simpa [hA] using subshift_invariant_measure_zero_or_one D hP E hforbid A hA hInv

end Foundations.Entropy.Markov.Ergodic
