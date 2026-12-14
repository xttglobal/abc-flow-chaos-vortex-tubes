/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Prefix

/-! The strictly positive coordinates of a pinned trajectory.

The omitted zeroth coordinate is fixed almost everywhere by its Dirac start;
this is the backward-tail ingredient of the centered
cylinder masses in `Centered.lean`. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]
variable (R : I → I → ℝ) (hR : ∀ i j, 0 ≤ R i j) (hrow : ∀ i, ∑ j, R i j = 1)

/-- Almost every trajectory has exactly the pinned initial vertex. -/
theorem forward_initial_ae (i : I) : ∀ᵐ x ∂forward R hR hrow i, x 0 = i := by
  rw [ae_iff]
  change forward R hR hrow i ({x : ℕ → I | x 0 = i}ᶜ) = 0
  rw [measure_compl (measurableSet_eq_fun (measurable_pi_apply _) measurable_const)
    (measure_ne_top _ _), forward_initial]
  simp

/-- A finite prescription after the omitted initial coordinate. -/
def tailSet (m : ℕ) (v : Fin m → I) : Set (ℕ → I) := {x | ∀ k, x (k.val+1) = v k}

theorem measurableSet_tailSet (m : ℕ) (v : Fin m → I) : MeasurableSet (tailSet m v) := by
  simp only [tailSet, Set.setOf_forall]
  exact MeasurableSet.iInter (fun k => measurableSet_eq_fun (measurable_pi_apply _) measurable_const)

/-- The tail atom has the product of the transitions starting at the pinned vertex. -/
theorem forward_tail (i : I) (m : ℕ) (v : Fin m → I) :
    forward R hR hrow i (tailSet m v) =
      ∏ k : Fin m, ENNReal.ofReal
        (R ((Fin.cons i v : Fin (m+1) → I) k.castSucc) ((Fin.cons i v : Fin (m+1) → I) k.succ)) := by
  have he : forward R hR hrow i (tailSet m v) =
      forward R hR hrow i (prefixSet m (Fin.cons i v)) := by
    apply measure_congr
    filter_upwards [forward_initial_ae R hR hrow i] with x hx
    change (∀ k : Fin m, x (k.val+1) = v k) =
      (∀ k : Fin (m+1), x k.val = (Fin.cons i v : Fin (m+1) → I) k)
    simp only [Fin.forall_fin_succ,
      Fin.cons_zero, Fin.cons_succ, Fin.val_zero, Fin.val_succ, hx, true_and]
  rw [he, forward_prefix]
  simp

end Foundations.Entropy.Markov
