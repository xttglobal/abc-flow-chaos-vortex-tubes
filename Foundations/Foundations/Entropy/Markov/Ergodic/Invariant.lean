/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.MeasurableCorrelations
import Mathlib.Dynamics.Ergodic.Ergodic

/-! Ergodicity of the actual stationary path measure, including periodic chains;
Walters, finite Markov shifts. -/
noncomputable section
open scoped Classical BigOperators Topology ENNReal
open MeasureTheory Set Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

theorem invariant_correlationAverage (D : Data I) (A : Set (ℤ → I))
    (hA : shift ⁻¹' A = A) (N : ℕ) (hN : 0 < N) :
    correlationAverage D A A N = D.pathLaw.real A := by
  have he : eventCorrelation D A A = fun _ => D.pathLaw.real A := by
    funext k
    have hk : (shift^[k]) ⁻¹' A = A := Function.IsFixedPt.preimage_iterate hA k
    unfold eventCorrelation
    rw [hk, Set.inter_self]
  unfold correlationAverage
  rw [he]
  exact scalarAverage_const _ N hN

/-- Exact invariant measurable sets have actual measure zero or one. -/
theorem invariant_measure_zero_or_one (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (A : Set (ℤ → I))
    (hA : MeasurableSet A) (hInv : shift ⁻¹' A = A) :
    D.pathLaw A = 0 ∨ D.pathLaw A = 1 := by
  have hc : Tendsto (correlationAverage D A A) atTop (𝓝 (D.pathLaw.real A)) :=
    tendsto_const_nhds.congr' (Filter.eventually_atTop.mpr ⟨1, fun N hN =>
      (invariant_correlationAverage D A hInv N (by omega)).symm⟩)
  have he := tendsto_nhds_unique hc (measurable_correlation_tendsto D hP A A hA hA)
  have hz : D.pathLaw.real A = 0 ∨ D.pathLaw.real A = 1 := by
    have hm : D.pathLaw.real A * (D.pathLaw.real A - 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp hm with h | h
    · exact Or.inl h
    · exact Or.inr (by linarith)
  rcases hz with h | h
  · left
    simpa only [Measure.real, ENNReal.toReal_eq_zero_iff,
      measure_ne_top D.pathLaw A, or_false] using h
  · right
    exact (ENNReal.toReal_eq_toReal_iff' (measure_ne_top D.pathLaw A) ENNReal.one_ne_top).mp
      (by simpa only [ENNReal.toReal_one, Measure.real] using h)

/-- The shift is ergodic for the constructed actual path law of every irreducible finite chain. -/
theorem pathLaw_ergodic (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) : _root_.Ergodic shift D.pathLaw where
  toMeasurePreserving := D.shift_measurePreserving
  aeconst_set A hA hInv := by
    apply eventuallyConst_set'.mpr
    simpa [hA] using invariant_measure_zero_or_one D hP A hA hInv

/-- Null-measurable almost invariant events are almost surely constant as sets. -/
theorem pathLaw_aeconst_set (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (A : Set (ℤ → I))
    (hA : NullMeasurableSet A D.pathLaw) (hInv : shift ⁻¹' A =ᵐ[D.pathLaw] A) :
    Filter.EventuallyConst A (ae D.pathLaw) :=
  (pathLaw_ergodic D hP).quasiErgodic.aeconst_set₀ hA hInv

end Foundations.Entropy.Markov.Ergodic
