/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.WindowAlgebra

/-! Factoring actual algebra-valued approximations through a common finite window;
Walters, Chapter 4, the finite generator approximation argument. -/
noncomputable section
open scoped Classical BigOperators
open MeasureTheory Set
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Finitely many window events can be read together from one larger window. -/
theorem observable_factors_window (T : X ≃ᵐ X) (ξ : X → J) (q : ℕ)
    (ζ : X → Fin (q+1)) (hζ : ∀ j, ζ ⁻¹' {j} ∈ windowAlgebra T ξ) :
    ∃ (m : ℕ) (f : (Fin (2*m+1) → J) → Fin (q+1)), f ∘ window T ξ m = ζ := by
  choose m A hA using hζ
  let M := ∑ j, m j
  have hm j : m j ≤ M := Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
  let B (j : Fin (q+1)) : Set (Fin (2*M+1) → J) := restrictWindow (m j) M (hm j) ⁻¹' A j
  have hB j : window T ξ M ⁻¹' B j = ζ ⁻¹' {j} := by
    dsimp only [B]
    rw [← Set.preimage_comp, restrictWindow_window, ← hA j]
  refine ⟨M, algebraSelector q B, ?_⟩
  funext x
  change selectLabel q (membershipPattern B (window T ξ M x)) = ζ x
  apply selectLabel_unique
  intro j
  have h := congrArg (fun s : Set X => x ∈ s) (hB j)
  simpa [membershipPattern, eq_comm] using Eq.to_iff h

/-- Generator approximation gives small conditional entropy through an actual finite window. -/
theorem exists_window_conditional_lt (T : X ≃ᵐ X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (hg : IsGenerator T ξ)
    (q : ℕ) (η : X → Fin (q+1)) (hη : Measurable η) (ε : ℝ) (hε : 0 < ε) :
    ∃ (m : ℕ) (f : (Fin (2*m+1) → J) → Fin (q+1)),
      conditionalPartitionEntropy μ η (f ∘ window T ξ m) hη
        ((measurable_of_finite f).comp (measurable_window T ξ hξ m)) < ε := by
  obtain ⟨ζ, hζ, hCζ, he⟩ := exists_algebra_observable_conditional_lt μ (windowAlgebra T ξ)
    (windowAlgebra_isSetRing T ξ) (windowAlgebra_univ T ξ)
    (generateFrom_windowAlgebra T ξ hξ hg) q η hη ε hε
  obtain ⟨m, f, hf⟩ := observable_factors_window T ξ q ζ hCζ
  refine ⟨m, f, ?_⟩
  simpa only [hf] using he

end Foundations.Entropy.Metric
