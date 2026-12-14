/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.MarkovGenerator

/-! Metric entropy of the actual stationary Markov path measure;
Parry, *Intrinsic Markov chains* (1964), entropy calculation after Theorem 5. -/
noncomputable section
open scoped ENNReal BigOperators Topology
open MeasureTheory Filter
namespace Foundations.Entropy.Metric
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The finite edge entropy is nonnegative without irreducibility. -/
theorem markov_edgeEntropy_nonneg (D : Markov.Data I) : 0 ≤ D.edgeEntropy :=
  Finset.sum_nonneg (fun i _ => mul_nonneg (D.hpi i).le (entropy_nonneg _))

/-- Actual positive-length name entropy equals the stationary block formula. -/
theorem markov_nameEntropy_succ (D : Markov.Data I) (n : ℕ) :
    nameEntropy pathShiftEquiv D.pathLaw coordinateZero pathShiftEquiv.measurable
      measurable_coordinateZero (n+1) = entropy D.initialLaw + n * D.edgeEntropy := by
  unfold nameEntropy
  simp only [coordinateZero_name_succ]
  rw [partitionEntropy_eq_measureEntropy]
  exact D.name_measureEntropy 0 n

/-- The actual coordinate-zero rate is the finite stationary edge entropy. -/
theorem markov_partitionEntropyRate (D : Markov.Data I) :
    partitionEntropyRate pathShiftEquiv D.pathLaw coordinateZero pathShiftEquiv.measurable
      measurable_coordinateZero = D.edgeEntropy := by
  have hT : MeasurePreserving (pathShiftEquiv (I := I)) D.pathLaw D.pathLaw := D.shift_measurePreserving
  have hlim := (tendsto_nameEntropy_quotient pathShiftEquiv D.pathLaw hT
    coordinateZero measurable_coordinateZero).comp (tendsto_add_atTop_nat 1)
  have hz : Tendsto (fun n : ℕ => (entropy D.initialLaw - D.edgeEntropy) / ((n+1 : ℕ) : ℝ))
      atTop (𝓝 0) := tendsto_const_nhds.div_atTop
        (tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1))
  have he : (fun n : ℕ => nameEntropy pathShiftEquiv D.pathLaw coordinateZero
      pathShiftEquiv.measurable measurable_coordinateZero (n+1) / ((n+1 : ℕ) : ℝ)) =
      fun n => D.edgeEntropy + (entropy D.initialLaw - D.edgeEntropy) / ((n+1 : ℕ) : ℝ) := by
    funext n
    rw [markov_nameEntropy_succ]
    have hn : ((n+1 : ℕ) : ℝ) ≠ 0 := by positivity
    push_cast
    field_simp
    ring
  have hlim' : Tendsto (fun n : ℕ => nameEntropy pathShiftEquiv D.pathLaw coordinateZero
      pathShiftEquiv.measurable measurable_coordinateZero (n+1) / ((n+1 : ℕ) : ℝ))
      atTop (𝓝 D.edgeEntropy) := by
    rw [he]
    simpa using hz.const_add D.edgeEntropy
  exact tendsto_nhds_unique hlim hlim'

/-- Full entropy of the actual infinite path law follows from the proved generator theorem. -/
theorem markov_metricEntropy (D : Markov.Data I) :
    metricEntropy pathShiftEquiv D.pathLaw pathShiftEquiv.measurable = ENNReal.ofReal D.edgeEntropy := by
  rw [metricEntropy_eq_generator pathShiftEquiv D.pathLaw D.shift_measurePreserving
    coordinateZero measurable_coordinateZero coordinateZero_isGenerator,
    markov_partitionEntropyRate]

/-- The full actual entropy can also be written as the finite zero-safe logarithmic sum. -/
theorem markov_metricEntropy_log_sum (D : Markov.Data I) :
    metricEntropy pathShiftEquiv D.pathLaw pathShiftEquiv.measurable =
      ENNReal.ofReal (-(∑ i, ∑ j, D.pi i * D.P i j * Real.log (D.P i j))) := by
  rw [markov_metricEntropy, D.edgeEntropy_eq_log_sum]

end Foundations.Entropy.Metric
