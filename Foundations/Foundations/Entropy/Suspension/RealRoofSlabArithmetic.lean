/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-! Exact ceiling arithmetic for inducing a small real-time step on a base
slab. The real roof is never rounded or replaced. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.RealRoofSlab

/-- Number of delta steps needed to cross the actual real roof from phase u. -/
def returnCount (δ t u : ℝ) : ℕ := ⌈(t-u)/δ⌉₊

/-- The returned phase, with its exact real roof subtracted. -/
def returnPhase (δ t u : ℝ) : ℝ := u + δ * returnCount δ t u - t

theorem returnCount_pos (δ t u : ℝ) (hδ : 0 < δ) (ht : δ ≤ t) (hu : u < δ) :
    0 < returnCount δ t u := by
  apply Nat.ceil_pos.mpr
  exact div_pos (by linarith) hδ

theorem returnCount_bound (δ t u C : ℝ) (hδ : 0 < δ) (hu : 0 ≤ u) (ht : t ≤ C) :
    returnCount δ t u ≤ ⌈C/δ⌉₊ := by
  apply Nat.ceil_mono
  exact div_le_div_of_nonneg_right (by linarith) hδ.le

theorem returnPhase_mem (δ t u : ℝ) (hδ : 0 < δ) (ht : δ ≤ t) (hu : u ∈ Ico 0 δ) :
    returnPhase δ t u ∈ Ico 0 δ := by
  have hw : 0 ≤ (t-u)/δ := div_nonneg (by linarith [hu.2]) hδ.le
  have hlo := Nat.le_ceil ((t-u)/δ)
  have hhi := Nat.ceil_lt_add_one hw
  have hlo' : t-u ≤ δ * (returnCount δ t u : ℝ) := by
    simpa only [returnCount,mul_comm] using (div_le_iff₀ hδ).mp hlo
  have hhi' : δ * (returnCount δ t u : ℝ) < t-u+δ := by
    have h := (lt_div_iff₀ hδ).mp (show (returnCount δ t u : ℝ) < (t-u+δ)/δ by
      simpa only [returnCount,add_div,div_self hδ.ne'] using hhi)
    simpa only [mul_comm] using h
  constructor <;> dsimp [returnPhase] <;> linarith

/-- Every earlier positive step remains above the slab and strictly below
the first actual roof; the returned phase lies in the original slab. -/
theorem phase_before_return (δ t u : ℝ) (hδ : 0 < δ) (hu : u ∈ Ico 0 δ)
    (j : ℕ) (hj0 : 0 < j) (hj : j < returnCount δ t u) :
    δ ≤ u + δ*j ∧ u + δ*j < t := by
  have hjr : (1 : ℝ) ≤ j := by exact_mod_cast hj0
  have hmul : δ ≤ δ*(j : ℝ) := by nlinarith
  have hlt : (j : ℝ) < (t-u)/δ := Nat.lt_ceil.mp hj
  have hlt' := (lt_div_iff₀ hδ).mp hlt
  constructor <;> nlinarith [hu.1]

/-- Exact crossing time identity; only its return count is integral. -/
theorem returnPhase_time (δ t u : ℝ) :
    u + δ * returnCount δ t u = t + returnPhase δ t u := by
  unfold returnPhase
  ring

/-- The induced integer roof is measurable for any measurable real roof. -/
theorem measurable_returnCount {X : Type*} [MeasurableSpace X] (δ : ℝ)
    (τ : X → ℝ) (hτ : Measurable τ) :
    Measurable (fun z : X × ℝ => returnCount δ (τ z.1) z.2) :=
  (((hτ.comp measurable_fst).sub measurable_snd).div_const δ).nat_ceil

theorem measurable_returnPhase {X : Type*} [MeasurableSpace X] (δ : ℝ)
    (τ : X → ℝ) (hτ : Measurable τ) :
    Measurable (fun z : X × ℝ => returnPhase δ (τ z.1) z.2) := by
  have hn : Measurable (fun z : X × ℝ => (returnCount δ (τ z.1) z.2 : ℝ)) :=
    (measurable_of_countable (fun n : ℕ => (n : ℝ))).comp (measurable_returnCount δ τ hτ)
  exact (measurable_snd.add (hn.const_mul δ)).sub (hτ.comp measurable_fst)

end Foundations.Entropy.RealRoofSlab
