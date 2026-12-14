/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Generator

/-! Transfer of actual orbit-generated measurable structures;
Walters, Chapter 4, generators on invariant measurable subspaces. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.Metric
variable {X Y J : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Semiconjugacy of invertible maps intertwines negative times as well. -/
theorem iterateZ_semiconj (T : X ≃ᵐ X) (S : Y ≃ᵐ Y) (h : X → Y)
    (hc : Function.Semiconj h T S) (k : ℤ) (x : X) :
    h (iterateZ T k x) = iterateZ S k (h x) := by
  have hi : Function.Semiconj h T.symm S.symm := by
    intro x
    apply S.injective
    simpa using (hc (T.symm x)).symm
  cases k with
  | ofNat n => simpa using hc.iterate_right n x
  | negSucc n =>
      have he : Int.negSucc n = -((n+1 : ℕ) : ℤ) := by omega
      rw [he, iterateZ_neg_nat, iterateZ_neg_nat]
      exact hi.iterate_right (n+1) x

/-- Actual orbit fibres pull back under the semiconjugacy. -/
theorem orbitFibres_preimage (T : X ≃ᵐ X) (S : Y ≃ᵐ Y) (h : X → Y)
    (hc : Function.Semiconj h T S) (ξ : Y → J) :
    Set.preimage h '' orbitFibres S ξ = orbitFibres T (ξ ∘ h) := by
  ext A
  constructor
  · rintro ⟨B, ⟨k, j, rfl⟩, rfl⟩
    refine ⟨k, j, ?_⟩
    ext x
    simp [iterateZ_semiconj T S h hc, Function.comp_def]
  · rintro ⟨k, j, rfl⟩
    refine ⟨(fun y => ξ (iterateZ S k y)) ⁻¹' {j}, ⟨k, j, rfl⟩, ?_⟩
    ext x
    simp [iterateZ_semiconj T S h hc, Function.comp_def]

/-- On an actual induced measurable space, a pulled-back generator remains a generator. -/
theorem IsGenerator.comap (T : X ≃ᵐ X) (S : Y ≃ᵐ Y) (h : X → Y)
    (hc : Function.Semiconj h T S)
    (hm : (inferInstance : MeasurableSpace X) = (inferInstance : MeasurableSpace Y).comap h)
    (ξ : Y → J) (hg : IsGenerator S ξ) : IsGenerator T (ξ ∘ h) := by
  change (inferInstance : MeasurableSpace X) = MeasurableSpace.generateFrom _
  rw [hm, show (inferInstance : MeasurableSpace Y) = _ from hg,
    MeasurableSpace.comap_generateFrom, orbitFibres_preimage T S h hc ξ]

end Foundations.Entropy.Metric
