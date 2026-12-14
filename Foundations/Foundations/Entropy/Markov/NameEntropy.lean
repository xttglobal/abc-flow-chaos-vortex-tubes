/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Cylinders
import Foundations.Entropy.Markov.BlockEntropy
import Foundations.Entropy.MeasureBridge

/-! Entropy of the actual finite name pushforwards.

The finite law and its ambient discrete measure are identified before applying
the entropy bridge. -/
noncomputable section
open scoped BigOperators
open MeasureTheory
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The top-measurable finite law is its ambient discrete PMF measure. -/
theorem finiteLaw_measure_ambient (p : FiniteLaw I) : HEq p.toMeasure p.toPMF.toMeasure := by
  have hm : (inferInstance : MeasurableSpace I) = ⊤ := by
    apply top_unique
    intro s _
    exact MeasurableSet.of_discrete
  cases hm
  rfl

/-- Finite law entropy equals ambient discrete measure entropy. -/
theorem finiteLaw_entropy_ambient (p : FiniteLaw I) :
    entropy p = measureEntropy p.toPMF.toMeasure := by
  have hm : (inferInstance : MeasurableSpace I) = ⊤ := by
    apply top_unique
    intro s _
    exact MeasurableSet.of_discrete
  cases hm
  exact entropy_eq_measureEntropy p

namespace Data
variable (D : Data I)

/-- The actual finite-name measure has the stationary block entropy. -/
theorem name_measureEntropy (a : ℤ) (n : ℕ) :
    measureEntropy (D.pathLaw.map (blockEval a n)) =
      entropy D.initialLaw + (n : ℝ) * D.edgeEntropy := by
  rw [D.blockLaw_map_eq, ← finiteLaw_entropy_ambient, D.block_entropy]

/-- A zero transition gives a zero-mass block and a zero entropy summand. -/
theorem block_entropy_zero_edge (n : ℕ) (w : Fin (n+1) → I) (k : Fin n)
    (hk : D.P (w k.castSucc) (w k.succ) = 0) :
    Real.negMulLog ((D.blockLaw n).mass w) = 0 := by
  rw [D.blockLaw_mass, blockWeight, Finset.prod_eq_zero (Finset.mem_univ k) hk]
  simp

end Data
end Foundations.Entropy.Markov
