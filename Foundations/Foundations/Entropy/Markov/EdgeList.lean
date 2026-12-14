/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.EdgeIntegral

/-! Enumerated edge observables and actual-factor roof bounds.

Distinct listed pairs carry their prescribed values; unlisted pairs have
zero transition mass under the coverage assumption. -/
noncomputable section
open scoped BigOperators
open MeasureTheory Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The finite pair function attached to a list of distinct edges. -/
def edgeListValue {q : ℕ} (s t : Fin q → I) (U : Fin q → ℝ) (i j : I) : ℝ :=
  ∑ e, if (s e, t e) = (i,j) then U e else 0

theorem edgeListValue_apply {q : ℕ} (s t : Fin q → I)
    (hinj : Function.Injective (fun e => (s e,t e))) (U : Fin q → ℝ) (e : Fin q) :
    edgeListValue s t U (s e) (t e) = U e := by
  classical
  simp only [edgeListValue, hinj.eq_iff]
  simp

namespace Data
variable (D : Data I)

theorem edgeList_sum {q : ℕ} (s t : Fin q → I) (U : Fin q → ℝ) :
    (∑ i, ∑ j, D.pi i * D.P i j * edgeListValue s t U i j) =
      ∑ e, D.pi (s e) * D.P (s e) (t e) * U e := by
  rw [← Fintype.sum_prod_type (f := fun z : I × I =>
    D.pi z.1 * D.P z.1 z.2 * edgeListValue s t U z.1 z.2)]
  simp only [edgeListValue, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e _
  simp [mul_ite]

variable {X : Type*} [MeasurableSpace X] (μ : Measure X) (h : X → (ℤ → I))
  (hh : Measurable h) (hpush : μ.map h = D.pathLaw)
include hh hpush

/-- An actual factor visits a nonzero transition at the observed edge almost everywhere. -/
theorem factor_edge_nonzero_ae : ∀ᵐ x ∂μ, D.P (h x 0) (h x 1) ≠ 0 := by
  have ha (i j : I) : ∀ᵐ x ∂μ, D.P i j = 0 → edgeMap (h x) ≠ (i,j) := by
    by_cases hz : D.P i j = 0
    · have hm := D.factor_edge_mass μ h hh hpush i j
      rw [hz, mul_zero, ENNReal.ofReal_zero] at hm
      have he : ∀ᵐ x ∂μ, edgeMap (h x) ≠ (i,j) := by
        rw [ae_iff]
        simpa only [not_not] using hm
      exact he.mono (fun _ hx _ => hx)
    · exact Filter.Eventually.of_forall (fun _ hzero => (hz hzero).elim)
  filter_upwards [ae_all_iff.mpr (fun i => ae_all_iff.mpr (ha i))] with x hx
  intro hz
  exact hx (h x 0) (h x 1) hz rfl

/-- Bounds on a complete list of distinct positive-mass edges give the finite listed roof sum. -/
theorem meanRoof_le_listedEdges {q : ℕ} (s t : Fin q → I)
    (hinj : Function.Injective (fun e => (s e,t e)))
    (hcover : ∀ i j, D.P i j ≠ 0 → ∃ e, (s e,t e) = (i,j))
    (τ : X → ℝ) (hτ : Integrable τ μ) (U : Fin q → ℝ)
    (hbound : ∀ᵐ x ∂μ, ∀ e, edgeMap (h x) = (s e,t e) → τ x ≤ U e) :
    (∫ x, τ x ∂μ) ≤ ∑ e, D.pi (s e) * D.P (s e) (t e) * U e := by
  rw [← D.edgeList_sum s t U]
  apply D.meanRoof_le_edgeSum μ h hh hpush τ hτ (edgeListValue s t U)
  filter_upwards [hbound, D.factor_edge_nonzero_ae μ h hh hpush] with x hx hn
  obtain ⟨e, he⟩ := hcover (h x 0) (h x 1) hn
  have hse := congrArg Prod.fst he
  have hte := congrArg Prod.snd he
  dsimp only [Prod.fst, Prod.snd] at hse hte
  rw [← hse, ← hte, edgeListValue_apply s t hinj]
  exact hx e he.symm

end Data
end Foundations.Entropy.Markov
