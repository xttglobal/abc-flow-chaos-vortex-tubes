/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.CorrelationBounds

/-! Cesàro correlations for all actual measurable path events;
Walters, finite Markov shifts. -/
noncomputable section
open scoped Classical BigOperators Topology ENNReal symmDiff
open MeasureTheory Set Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- Finite-window approximation, with a real-valued error bound in either orientation. -/
theorem exists_finiteWindowAlgebra_real_symmDiff_lt (D : Data I) (A : Set (ℤ → I))
    (hA : MeasurableSet A) (ε : ℝ) (hε : 0 < ε) :
    ∃ C ∈ finiteWindowAlgebra, D.pathLaw.real (A ∆ C) < ε := by
  obtain ⟨C, hC, he⟩ := exists_finiteWindowAlgebra_symmDiff_lt D A hA
    (ENNReal.ofReal ε) (ENNReal.ofReal_pos.mpr hε)
  refine ⟨C, hC, ?_⟩
  have h := (ENNReal.toReal_lt_toReal (measure_ne_top D.pathLaw _) ENNReal.ofReal_ne_top).mpr he
  simpa only [Measure.real, ENNReal.toReal_ofReal hε.le, symmDiff_comm C A] using h

/-- Actual measurable event correlations have the product Cesàro limit for every irreducible chain. -/
theorem measurable_correlation_tendsto (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (A B : Set (ℤ → I))
    (hA : MeasurableSet A) (hB : MeasurableSet B) :
    Tendsto (correlationAverage D A B) atTop (𝓝 (D.pathLaw.real A * D.pathLaw.real B)) := by
  apply _root_.Metric.tendsto_atTop.mpr
  intro ε hε
  obtain ⟨C, hC, heC⟩ := exists_finiteWindowAlgebra_real_symmDiff_lt D A hA (ε/8) (by positivity)
  obtain ⟨E, hE, heE⟩ := exists_finiteWindowAlgebra_real_symmDiff_lt D B hB (ε/8) (by positivity)
  have hCm := finiteWindowAlgebra_measurable hC
  have hEm := finiteWindowAlgebra_measurable hE
  obtain ⟨N, hN⟩ := _root_.Metric.tendsto_atTop.mp
    (finiteWindowAlgebra_correlation_tendsto D hP hC hE) (ε/2) (by positivity)
  refine ⟨N, fun n hn => ?_⟩
  have ha := correlationAverage_symmDiff_bound D A B C E hA hB hCm hEm n
  have hp := product_mass_symmDiff_bound D A B C E hA hB hCm hEm
  have hl := hN n hn
  rw [Real.dist_eq] at hl ⊢
  have ht := abs_sub_le (correlationAverage D A B n) (correlationAverage D C E n)
    (D.pathLaw.real A * D.pathLaw.real B)
  have ht' := abs_sub_le (correlationAverage D C E n) (D.pathLaw.real C * D.pathLaw.real E)
    (D.pathLaw.real A * D.pathLaw.real B)
  rw [abs_sub_comm (D.pathLaw.real C * D.pathLaw.real E)] at ht'
  linarith

end Foundations.Entropy.Markov.Ergodic
