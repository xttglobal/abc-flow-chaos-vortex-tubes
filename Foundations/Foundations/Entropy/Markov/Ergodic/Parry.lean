/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.Subshift
import Foundations.Entropy.Markov.Parry
import Foundations.Optimization.Perron.Peripheral

/-! Ergodicity of the actual Parry and renewal path and subtype measures;
Parry, *Intrinsic Markov chains* (1964), Theorems 4–5. -/
noncomputable section
open scoped Classical
open MeasureTheory Matrix Foundations.Optimization
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]
variable (A : Matrix I I ℝ) (hA : ∀ i j, 0 ≤ A i j)
  (ρ : ℝ) (hρ : 0 < ρ) (r l : I → ℝ) (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i)
  (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1)

/-- Positive Perron data retain irreducibility in the actual transition matrix. -/
theorem parryData_irreducible (hIr : A.IsIrreducible) :
    Matrix.IsIrreducible (transitionMatrix (parryData A hA ρ hρ r l hr hl her hel hpair)) :=
  parryTransition_irreducible A hIr hρ r hr

theorem parry_pathLaw_ergodic (hIr : A.IsIrreducible) :
    _root_.Ergodic shift (parryData A hA ρ hρ r l hr hl her hel hpair).pathLaw :=
  pathLaw_ergodic _ (parryData_irreducible A hA ρ hρ r l hr hl her hel hpair hIr)

theorem parry_subshiftLaw_ergodic (hIr : A.IsIrreducible) (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → (parryData A hA ρ hρ r l hr hl her hel hpair).P i j = 0) :
    _root_.Ergodic (sftShift E)
      ((parryData A hA ρ hρ r l hr hl her hel hpair).subshiftLaw E) :=
  subshiftLaw_ergodic _ (parryData_irreducible A hA ρ hρ r l hr hl her hel hpair hIr) E hforbid

/-- The positive-edge SFT always meets the forbidden-transition condition. -/
theorem parry_positive_subshiftLaw_ergodic (hIr : A.IsIrreducible) :
    _root_.Ergodic (sftShift (fun i j => 0 < A i j))
      ((parryData A hA ρ hρ r l hr hl her hel hpair).subshiftLaw (fun i j => 0 < A i j)) := by
  apply parry_subshiftLaw_ergodic A hA ρ hρ r l hr hl her hel hpair hIr
  intro i j hij
  have hz : A i j = 0 := le_antisymm (le_of_not_gt hij) (hA i j)
  simp [parryData, parryTransition, hz]

/-- In particular the edge relation A(i,j)=1 works for zero-one adjacency matrices. -/
theorem parry_zero_one_subshiftLaw_ergodic (hIr : A.IsIrreducible)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1) :
    _root_.Ergodic (sftShift (fun i j => A i j = 1))
      ((parryData A hA ρ hρ r l hr hl her hel hpair).subshiftLaw (fun i j => A i j = 1)) := by
  apply parry_subshiftLaw_ergodic A hA ρ hρ r l hr hl her hel hpair hIr
  intro i j hij
  have hz := (h01 i j).resolve_right hij
  simp [parryData, parryTransition, hz]

theorem renewal_pathLaw_ergodic (ρ : ℝ) (hρ : 0 < ρ) (heq : ρ^8 = ρ^7+1) :
    _root_.Ergodic shift (renewalData ρ hρ heq).pathLaw := by
  apply parry_pathLaw_ergodic
  exact Renewal.adjacency_irreducible

theorem renewal_subshiftLaw_ergodic (ρ : ℝ) (hρ : 0 < ρ) (heq : ρ^8 = ρ^7+1) :
    _root_.Ergodic (sftShift (fun i j => Renewal.adjacency i j = 1))
      ((renewalData ρ hρ heq).subshiftLaw (fun i j => Renewal.adjacency i j = 1)) := by
  apply parry_zero_one_subshiftLaw_ergodic
  · exact Renewal.adjacency_irreducible
  · exact Renewal.adjacency_zero_one

end Foundations.Entropy.Markov.Ergodic
