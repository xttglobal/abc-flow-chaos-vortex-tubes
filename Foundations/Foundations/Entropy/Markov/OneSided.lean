/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Finite
import Mathlib.Probability.Kernel.IonescuTulcea.Traj

/-! One-sided trajectories with a pinned initial vertex.

The construction is the Ionescu–Tulcea extension by successive kernels;
compare Kallenberg, *Foundations of Modern Probability*, the extension theorem
for stochastic kernels. -/
noncomputable section
set_option linter.unusedSectionVars false
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset Preorder
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]
variable (R : I → I → ℝ) (hR : ∀ i j, 0 ≤ R i j) (hrow : ∀ i, ∑ j, R i j = 1)

/-- The next vertex depends on the last coordinate of the finite history. -/
def kappa (n : ℕ) : Kernel (Π _ : Finset.Iic n, I) I where
  toFun x := (rowLaw R hR hrow (x ⟨n, by simp⟩)).toPMF.toMeasure
  measurable' := measurable_of_finite _

instance kappa_isMarkov (n : ℕ) : IsMarkovKernel (kappa R hR hrow n) :=
  ⟨fun _ => inferInstanceAs (IsProbabilityMeasure (PMF.toMeasure _))⟩

@[simp] theorem kappa_singleton (n : ℕ) (x : Π _ : Finset.Iic n, I) (j : I) :
    kappa R hR hrow n x {j} = ENNReal.ofReal (R (x ⟨n, by simp⟩) j) := by
  change (rowLaw R hR hrow _).toPMF.toMeasure {j} = _
  rw [PMF.toMeasure_apply_singleton _ _ (measurableSet_singleton _)]
  rfl

/-- The actual infinite trajectory, started at a Dirac mass. -/
def forward (i : I) : Measure (ℕ → I) :=
  Kernel.trajMeasure (Measure.dirac i) (kappa R hR hrow)

instance forward_isProbability (i : I) : IsProbabilityMeasure (forward R hR hrow i) := by
  unfold forward
  infer_instance

/-- The initial Dirac law is converted to the unique coordinate of the first history. -/
theorem forward_eq_traj (i : I) :
    forward R hR hrow i = Kernel.traj (kappa R hR hrow) 0 (fun _ => i) := by
  unfold forward Kernel.trajMeasure
  rw [Measure.map_dirac' (MeasurableEquiv.measurable _)]
  exact Measure.dirac_bind (Kernel.measurable _) _

/-- The law of the history at time zero is exactly the fixed initial history. -/
theorem forward_initial_history (i : I) :
    (forward R hR hrow i).map (frestrictLe 0) = Measure.dirac (fun _ => i) := by
  rw [forward_eq_traj, Kernel.traj_map_frestrictLe_apply, Kernel.partialTraj_self]
  rfl

end Foundations.Entropy.Markov
