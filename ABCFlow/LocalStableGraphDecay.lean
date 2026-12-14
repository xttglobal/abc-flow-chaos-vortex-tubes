/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic

/-! Local graph invariance and a contracting derivative imply genuine forward
orbits with geometric decay. The local norm bounds are derived from the
derivatives, not supplied as extra dynamical assumptions. -/
set_option autoImplicit false
noncomputable section
open Filter
open scoped Topology
namespace ABCFlow.LocalStableGraphDecay

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem exists_norm_bound {g : E → F} {L : E →L[ℝ] F}
    (hg : HasFDerivAt g L 0) (hg0 : g 0 = 0) {q : ℝ} (hq : ‖L‖ < q) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, ‖x‖ < r → ‖g x‖ ≤ q * ‖x‖ := by
  have he := (hasFDerivAt_iff_isLittleO_nhds_zero.mp hg).def (sub_pos.mpr hq)
  simp only [zero_add, hg0, sub_zero] at he
  rcases Metric.mem_nhds_iff.mp he with ⟨r, hr, hball⟩
  refine ⟨r, hr, fun x hx => ?_⟩
  have hx' : x ∈ Metric.ball (0 : E) r := by simpa using hx
  calc
    ‖g x‖ ≤ ‖g x - L x‖ + ‖L x‖ := by
      simpa only [sub_add_cancel] using norm_add_le (g x - L x) (L x)
    _ ≤ (q - ‖L‖) * ‖x‖ + ‖L‖ * ‖x‖ :=
      add_le_add (hball hx') (L.le_opNorm x)
    _ = q * ‖x‖ := by ring

theorem iterate_bound {g : E → E} {q r : ℝ} (hq0 : 0 ≤ q) (hq1 : q < 1)
    (hbound : ∀ x, ‖x‖ < r → ‖g x‖ ≤ q * ‖x‖)
    {x : E} (hx : ‖x‖ < r) (n : ℕ) :
    ‖g^[n] x‖ ≤ q^n * ‖x‖ ∧ ‖g^[n] x‖ < r := by
  induction n with
  | zero => simpa using And.intro (le_refl ‖x‖) hx
  | succ n ih =>
      rw [Function.iterate_succ_apply']
      have hn : ‖g (g^[n] x)‖ ≤ q^(n+1) * ‖x‖ := by
        calc
          ‖g (g^[n] x)‖ ≤ q * ‖g^[n] x‖ := hbound _ ih.2
          _ ≤ q * (q^n * ‖x‖) := mul_le_mul_of_nonneg_left ih.1 hq0
          _ = q^(n+1) * ‖x‖ := by rw [pow_succ]; ring
      refine ⟨hn, lt_of_le_of_lt ?_ hx⟩
      exact hn.trans (mul_le_of_le_one_left (norm_nonneg x) (pow_le_one₀ hq0 hq1.le))

theorem exists_geometric_decay {g : E → E} {L : E →L[ℝ] E}
    (hg : HasFDerivAt g L 0) (hg0 : g 0 = 0) {q : ℝ}
    (hqL : ‖L‖ < q) (hq1 : q < 1) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, ‖x‖ < r →
      (∀ n, ‖g^[n] x‖ ≤ q^n * ‖x‖ ∧ ‖g^[n] x‖ < r) ∧
      Tendsto (fun n => g^[n] x) atTop (𝓝 0) := by
  rcases exists_norm_bound hg hg0 hqL with ⟨r, hr, hb⟩
  have hq0 : 0 ≤ q := (norm_nonneg L).trans hqL.le
  refine ⟨r, hr, fun x hx => ⟨fun n => iterate_bound hq0 hq1 hb hx n, ?_⟩⟩
  apply squeeze_zero_norm (fun n => (iterate_bound hq0 hq1 hb hx n).1)
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq0 hq1).mul_const ‖x‖

theorem graph_iterates {g : E → E} {ψ : E → F} {T : E × F → E × F}
    {r : ℝ} (hinv : ∀ x, ‖x‖ < r → T (x, ψ x) = (g x, ψ (g x)))
    {x : E} (horbit : ∀ n, ‖g^[n] x‖ < r) (n : ℕ) :
    T^[n] (x, ψ x) = (g^[n] x, ψ (g^[n] x)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [Function.iterate_succ_apply', ih, hinv _ (horbit n),
        Function.iterate_succ_apply']

/-- An invariant differentiable graph with contracting reduced derivative
consists of actual forward orbits converging geometrically to the fixed point. -/
theorem graph_geometric_decay {g : E → E} {ψ : E → F} {T : E × F → E × F}
    {L : E →L[ℝ] E} {D : E →L[ℝ] F}
    (hg : HasFDerivAt g L 0) (hg0 : g 0 = 0)
    (hψ : HasFDerivAt ψ D 0) (hψ0 : ψ 0 = 0)
    (hinv : ∀ᶠ x in 𝓝 (0 : E), T (x, ψ x) = (g x, ψ (g x)))
    {q : ℝ} (hqL : ‖L‖ < q) (hq1 : q < 1) :
    ∃ r C : ℝ, 0 < r ∧ 0 < C ∧ ∀ x, ‖x‖ < r →
      (∀ n, T^[n] (x, ψ x) = (g^[n] x, ψ (g^[n] x)) ∧
        ‖T^[n] (x, ψ x)‖ ≤ C * q^n * ‖x‖) ∧
      Tendsto (fun n => T^[n] (x, ψ x)) atTop (𝓝 0) := by
  rcases exists_norm_bound hg hg0 hqL with ⟨rg, hrg, hgb⟩
  rcases exists_norm_bound hψ hψ0 (show ‖D‖ < ‖D‖ + 1 by linarith) with
    ⟨rψ, hrψ, hψb⟩
  rcases Metric.mem_nhds_iff.mp hinv with ⟨ri, hri, hi⟩
  let r := min rg (min rψ ri)
  let C := max 1 (‖D‖ + 1)
  have hr : 0 < r := lt_min hrg (lt_min hrψ hri)
  have hC : 0 < C := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  have hq0 : 0 ≤ q := (norm_nonneg L).trans hqL.le
  have hgb' : ∀ x, ‖x‖ < r → ‖g x‖ ≤ q * ‖x‖ :=
    fun x hx => hgb x (hx.trans_le (min_le_left _ _))
  refine ⟨r, C, hr, hC, fun x hx => ?_⟩
  have horbit := fun n => iterate_bound hq0 hq1 hgb' hx n
  have heq : ∀ n, T^[n] (x, ψ x) = (g^[n] x, ψ (g^[n] x)) := by
    apply graph_iterates
    · intro y hy
      apply hi
      simpa using hy.trans_le ((min_le_right rg (min rψ ri)).trans (min_le_right rψ ri))
    · exact fun n => (horbit n).2
  have hbound : ∀ n, ‖T^[n] (x, ψ x)‖ ≤ C * q^n * ‖x‖ := by
    intro n
    rw [heq n, Prod.norm_def]
    have hψn := hψb (g^[n] x)
      ((horbit n).2.trans_le ((min_le_right rg (min rψ ri)).trans (min_le_left rψ ri)))
    calc
      max ‖g^[n] x‖ ‖ψ (g^[n] x)‖ ≤ C * ‖g^[n] x‖ := by
        apply max_le
        · exact le_mul_of_one_le_left (norm_nonneg _) (le_max_left _ _)
        · exact hψn.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _))
      _ ≤ C * (q^n * ‖x‖) := mul_le_mul_of_nonneg_left (horbit n).1 hC.le
      _ = C * q^n * ‖x‖ := (mul_assoc _ _ _).symm
  refine ⟨fun n => ⟨heq n, hbound n⟩, ?_⟩
  apply squeeze_zero_norm hbound
  simpa using ((tendsto_pow_atTop_nhds_zero_of_lt_one hq0 hq1).const_mul C).mul_const ‖x‖

end ABCFlow.LocalStableGraphDecay
