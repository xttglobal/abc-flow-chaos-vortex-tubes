/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.CylinderPairs
import Foundations.Entropy.Markov.Ergodic.Averages

/-! Averaged correlations of actual centered cylinders, including periodic chains;
Walters, finite Markov shifts. -/
noncomputable section
open scoped BigOperators Topology
open MeasureTheory Finset Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The correlation is the real mass of the actual intersection event. -/
def eventCorrelation (D : Data I) (A B : Set (ℤ → I)) (k : ℕ) : ℝ :=
  D.pathLaw.real (A ∩ (shift^[k]) ⁻¹' B)

/-- The actual finite average of event correlations. -/
def correlationAverage (D : Data I) (A B : Set (ℤ → I)) : ℕ → ℝ :=
  scalarAverage (eventCorrelation D A B)

theorem eventCorrelation_bounds (D : Data I) (A B : Set (ℤ → I)) (k : ℕ) :
    0 ≤ eventCorrelation D A B k ∧ eventCorrelation D A B k ≤ 1 :=
  ⟨measureReal_nonneg, measureReal_le_one⟩

/-- Once the words are separated, every term is the stated actual bridge-power expression. -/
theorem centered_correlation_shifted (D : Data I) (m k : ℕ) (w v : Fin (2*m+1) → I) :
    eventCorrelation D (cyl (-(m : ℤ)) (2*m) w) (cyl (-(m : ℤ)) (2*m) v) (k+2*m) =
      blockWeight D (2*m) w * (transitionMatrix D ^ k) (w (Fin.last (2*m))) (v 0) *
        edgeWeight D (2*m) v := by
  simpa only [Nat.add_sub_cancel, eventCorrelation] using
    separated_cylinder_mass_real D m (k+2*m) (by omega) w v

/-- The averaged separated correlations converge by the actual finite transition Cesàro theorem. -/
theorem centered_correlation_shifted_tendsto (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (m : ℕ) (w v : Fin (2*m+1) → I) :
    Tendsto (scalarAverage (fun k => eventCorrelation D (cyl (-(m : ℤ)) (2*m) w)
      (cyl (-(m : ℤ)) (2*m) v) (k+2*m))) atTop
      (𝓝 (D.pathLaw.real (cyl (-(m : ℤ)) (2*m) w) * D.pathLaw.real (cyl (-(m : ℤ)) (2*m) v))) := by
  have ht := shifted_average_tendsto_entry D hP 0 (w (Fin.last (2*m))) (v 0)
  simp only [Nat.add_zero] at ht
  have h := (ht.const_mul (blockWeight D (2*m) w)).mul_const (edgeWeight D (2*m) v)
  convert h using 1
  · funext N
    simp only [scalarAverage, centered_correlation_shifted, ← Finset.sum_mul, ← Finset.mul_sum]
    ring
  · rw [pathLaw_cyl_real, pathLaw_cyl_real]
    congr 1
    change blockWeight D (2*m) w * (D.pi (v 0) * edgeWeight D (2*m) v) = _
    ring

/-- The finite initial overlap has vanishing weight, so the full actual average has the product limit. -/
theorem centered_correlation_tendsto (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (m : ℕ) (w v : Fin (2*m+1) → I) :
    Tendsto (correlationAverage D (cyl (-(m : ℤ)) (2*m) w) (cyl (-(m : ℤ)) (2*m) v))
      atTop (𝓝 (D.pathLaw.real (cyl (-(m : ℤ)) (2*m) w) *
        D.pathLaw.real (cyl (-(m : ℤ)) (2*m) v))) :=
  scalarAverage_tendsto_of_shift _ (eventCorrelation_bounds D _ _) (2*m) _
    (centered_correlation_shifted_tendsto D hP m w v)

end Foundations.Entropy.Markov.Ergodic
