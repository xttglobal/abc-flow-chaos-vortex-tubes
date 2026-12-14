/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Centered
import Foundations.Entropy.Markov.Marginal

/-! Every finite consecutive name law of the actual two-sided measure.

A general interval is enclosed in a centered interval and restricted by
zero-safe endpoint marginalization. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- Read the consecutive finite word starting at an arbitrary integer coordinate. -/
def blockEval (a : ℤ) (n : ℕ) (x : ℤ → I) : Fin (n+1) → I :=
  fun k => x (a+(k.val : ℤ))

@[fun_prop] theorem measurable_blockEval (a : ℤ) (n : ℕ) :
    Measurable (blockEval (I := I) a n) := by fun_prop [blockEval]

@[simp] theorem blockEval_preimage_singleton (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) :
    blockEval a n ⁻¹' {w} = cyl a n w := by
  ext x
  exact funext_iff

namespace Data
variable (D : Data I)

@[simp] theorem blockLaw_toMeasure_singleton (n : ℕ) (w : Fin (n+1) → I) :
    (D.blockLaw n).toPMF.toMeasure {w} = ENNReal.ofReal (blockWeight D n w) := by
  rw [PMF.toMeasure_apply_singleton _ _ (measurableSet_singleton _)]
  rfl

/-- Centered finite names have exactly the finite block law. -/
theorem centered_blockLaw_map_eq (m r : ℕ) :
    D.pathLaw.map (blockEval (-(m : ℤ)) (m+r)) = (D.blockLaw (m+r)).toPMF.toMeasure := by
  apply Measure.ext_of_singleton
  intro w
  rw [Measure.map_apply (measurable_blockEval _ _) (measurableSet_singleton _),
    blockEval_preimage_singleton, D.pathLaw_centered_cyl, D.blockLaw_toMeasure_singleton]

/-- The finite block law is the actual name pushforward at every integer starting coordinate. -/
theorem blockLaw_map_eq (a : ℤ) (n : ℕ) :
    D.pathLaw.map (blockEval a n) = (D.blockLaw n).toPMF.toMeasure := by
  obtain ⟨m, hm⟩ := exists_nat_ge (-a)
  obtain ⟨r, hr⟩ := exists_nat_ge (a+(n : ℤ))
  let d := (a+(m : ℤ)).toNat
  have hd : (d : ℤ) = a+(m : ℤ) := Int.toNat_of_nonneg (by omega)
  have hdn : d+n ≤ m+r := by omega
  have he : blockEval (I := I) a n =
      segment d n (m+r) hdn ∘ blockEval (-(m : ℤ)) (m+r) := by
    ext x k
    change x (a+(k.val : ℤ)) = x (-(m : ℤ) + ((d+k.val : ℕ) : ℤ))
    congr 1
    omega
  rw [he, ← Measure.map_map (measurable_of_finite _) (measurable_blockEval _ _),
    D.centered_blockLaw_map_eq, PMF.toMeasure_map _ _ (measurable_of_finite _)]
  change ((D.blockLaw (m+r)).map (segment d n (m+r) hdn)).toPMF.toMeasure = _
  rw [D.blockLaw_map_segment]

/-- The raw stationary product formula for every integer cylinder. -/
theorem pathLaw_cyl (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) :
    D.pathLaw (cyl a n w) = ENNReal.ofReal (blockWeight D n w) := by
  have h := congrArg (fun μ : Measure (Fin (n+1) → I) => μ {w}) (D.blockLaw_map_eq a n)
  simpa only [Measure.map_apply (measurable_blockEval _ _) (measurableSet_singleton _),
    blockEval_preimage_singleton, D.blockLaw_toMeasure_singleton] using h

end Data
end Foundations.Entropy.Markov
