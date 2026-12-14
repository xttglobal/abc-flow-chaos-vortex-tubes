/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.BlockEntropy
import Foundations.Entropy.Renewal.Finite

/-! Positive Perron data give the numerical inputs for the actual Markov constructor.

Parry, *Intrinsic Markov chains* (1964), Theorems 4–5 and the entropy
calculation on p. 62. The renewal specialization uses the displayed finite
matrix and eigenvectors of `Renewal/Finite.lean`. -/
noncomputable section
open scoped BigOperators
open Matrix Foundations.Optimization
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

/-- Positive normalized left and right Perron data give strictly positive stationary data. -/
def parryData (A : Matrix I I ℝ) (hA : ∀ i j, 0 ≤ A i j)
    (ρ : ℝ) (hρ : 0 < ρ) (r l : I → ℝ) (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1) : Data I where
  P := parryTransition A ρ r
  pi := parryMass r l
  hP := (Matrix.mem_rowStochastic_iff_sum.mp (parry_rowStochastic A hA hρ r hr her)).1
  hrow := (Matrix.mem_rowStochastic_iff_sum.mp (parry_rowStochastic A hA hρ r hr her)).2
  hpi := fun i => mul_pos (hl i) (hr i)
  hmass := hpair
  hstat := fun j => congrFun (parry_stationary A hρ r l hr hl hel hpair).2 j

/-- On zero-one matrices the finite edge entropy equals the Perron logarithm. -/
theorem parryData_edgeEntropy (A : Matrix I I ℝ) (hA : ∀ i j, 0 ≤ A i j)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (ρ : ℝ) (hρ : 0 < ρ) (r l : I → ℝ) (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1) :
    (parryData A hA ρ hρ r l hr hl her hel hpair).edgeEntropy = Real.log ρ := by
  rw [Data.edgeEntropy_eq_log_sum]
  change -(∑ i, ∑ j, parryMass r l i * parryTransition A ρ r i j *
    Real.log (parryTransition A ρ r i j)) = _
  simp_rw [← parry_edge_eq_mass_transition A r l hr]
  exact parry_log_identity_zero_one A h01 hρ r l hr her hel hpair

/-- The finite Parry block formula; no metric entropy is defined here. -/
theorem parryData_block_entropy (A : Matrix I I ℝ) (hA : ∀ i j, 0 ≤ A i j)
    (h01 : ∀ i j, A i j = 0 ∨ A i j = 1)
    (ρ : ℝ) (hρ : 0 < ρ) (r l : I → ℝ) (hr : ∀ i, 0 < r i) (hl : ∀ i, 0 < l i)
    (her : A *ᵥ r = ρ • r) (hel : l ᵥ* A = ρ • l) (hpair : l ⬝ᵥ r = 1) (n : ℕ) :
    entropy ((parryData A hA ρ hρ r l hr hl her hel hpair).blockLaw n) =
      entropy (parryData A hA ρ hρ r l hr hl her hel hpair).initialLaw + (n : ℝ) * Real.log ρ := by
  rw [Data.block_entropy, parryData_edgeEntropy A hA h01]

/-- The renewal eigenvectors `Renewal.rightVector` and `Renewal.leftVector`
meet the strictly positive stationary-data contract. -/
def renewalData (ρ : ℝ) (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) : Data (Fin 8) :=
  parryData Renewal.adjacency Renewal.adjacency_nonneg ρ hρ
    (Renewal.rightVector ρ) (Renewal.leftVector ρ) (Renewal.right_pos hρ)
    (Renewal.left_pos hρ) (Renewal.right_equation heq) (Renewal.left_equation hρ heq)
    (Renewal.pairing hρ)

theorem renewal_edge_mass (ρ : ℝ) (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) (e : Fin 9) :
    (renewalData ρ hρ heq).pi (Renewal.source e) *
      (renewalData ρ hρ heq).P (Renewal.source e) (Renewal.target e) = Renewal.edgeWeight ρ e := by
  exact (parry_edge_eq_mass_transition Renewal.adjacency (Renewal.rightVector ρ)
    (Renewal.leftVector ρ) (Renewal.right_pos hρ) _ _).symm

end Foundations.Entropy.Markov
