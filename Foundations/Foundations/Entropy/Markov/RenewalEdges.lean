/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.EdgeList
import Foundations.Entropy.Markov.Parry

/-! The displayed nine renewal edges in the actual-factor roof inequality.

The finite edge weights are those of `Renewal/Finite.lean`; their integration
uses the actual pushforward and integrable roof assumptions. -/
noncomputable section
open scoped BigOperators
open MeasureTheory Foundations.Optimization
namespace Foundations.Entropy.Markov

/-- The nine displayed source-target pairs are distinct. -/
theorem renewal_edges_injective : Function.Injective
    (fun e : Fin 9 => (Renewal.source e, Renewal.target e)) := by decide

/-- The nine displayed pairs cover every nonzero adjacency entry. -/
theorem renewal_edges_complete (i j : Fin 8) (hij : Renewal.adjacency i j = 1) :
    ∃ e : Fin 9, (Renewal.source e, Renewal.target e) = (i,j) := by
  fin_cases i <;> fin_cases j <;> norm_num [Renewal.adjacency] at hij
  all_goals decide

theorem renewal_transition_covered (ρ : ℝ) (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1)
    (i j : Fin 8) (hij : (renewalData ρ hρ heq).P i j ≠ 0) :
    ∃ e : Fin 9, (Renewal.source e, Renewal.target e) = (i,j) := by
  apply renewal_edges_complete i j
  rcases Renewal.adjacency_zero_one i j with hz | ho
  · exact False.elim (hij (by simp [renewalData, parryData, parryTransition, hz]))
  · exact ho

section Measure
variable [MeasurableSpace (Fin 8)] [DiscreteMeasurableSpace (Fin 8)]
variable {X : Type*} [MeasurableSpace X]

/-- The actual-factor roof bound with the explicit renewal denominator and nine edge values. -/
theorem renewal_meanRoof_le (ρ : ℝ) (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1)
    (μ : Measure X) (h : X → (ℤ → Fin 8)) (hh : Measurable h)
    (hpush : μ.map h = (renewalData ρ hρ heq).pathLaw)
    (τ : X → ℝ) (hτ : Integrable τ μ) (U : Fin 9 → ℝ)
    (hbound : ∀ᵐ x ∂μ, ∀ e, edgeMap (h x) = (Renewal.source e, Renewal.target e) → τ x ≤ U e) :
    (∫ x, τ x ∂μ) ≤ (ρ^7 * U 0 + ∑ k : Fin 8, U k.succ) / (ρ^7 + 8) := by
  have hb := (renewalData ρ hρ heq).meanRoof_le_listedEdges μ h hh hpush
    Renewal.source Renewal.target renewal_edges_injective
    (renewal_transition_covered ρ hρ heq) τ hτ U hbound
  simp_rw [renewal_edge_mass] at hb
  rw [Renewal.weighted_roof hρ heq] at hb
  exact hb

end Measure
end Foundations.Entropy.Markov
