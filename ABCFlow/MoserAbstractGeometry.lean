/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAbstractHistory

/-! Schedule-independent geometric projections of the one coherent history.
Every field is inherited from actual finite stages with its original domains. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

variable {r R t b d : ℕ → ℝ} {c ν γ ω : ℝ}
variable {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ}
variable (ctx : AbstractHistoryContext r R t b d c ν γ ω κ Bu Bv K)
variable (S0 : AnalyticStage r R t b d c ν γ κ Bu Bv K 0)
local notation "𝒞" => domainSequence t b c
local notation "𝒟" => domainSequence r R c

include ctx S0 in
theorem AbstractHistoryContext.history_sub (n : ℕ) : 𝒟 n ⊆ 𝒞 n :=
  (ctx.stages S0 n).sub n le_rfl

theorem AbstractHistoryContext.history_mapC (n : ℕ) :
    Set.MapsTo (perturb (ctx.historyH S0 n)) (𝒞 (n+1)) (𝒞 n) :=
  (ctx.stages S0 (n+1)).mapC n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_mapD (n : ℕ) :
    Set.MapsTo (perturb (ctx.historyH S0 n)) (𝒟 (n+1)) (𝒟 n) :=
  (ctx.stages S0 (n+1)).mapD n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_real (n : ℕ) :
    ∀ p ∈ 𝒞 (n+1), imagPart p=0 → imagPart (ctx.historyH S0 n p)=0 :=
  (ctx.stages S0 (n+1)).real n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_injOn (n : ℕ) :
    Set.InjOn (perturb (ctx.historyH S0 n)) (𝒞 (n+1)) :=
  (ctx.stages S0 (n+1)).inj n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_deck (n : ℕ) :
    ∀ k : ℤ, ∀ p ∈ 𝒞 (n+1),
      ctx.historyH S0 n (translate ((k : ℝ)*(2*Real.pi)) p)=ctx.historyH S0 n p :=
  (ctx.stages S0 (n+1)).deck n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_lipschitz (n : ℕ) :
    LipschitzOnWith (κ n) (ctx.historyH S0 n) (𝒞 (n+1)) :=
  (ctx.stages S0 (n+1)).lip n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_bounds (n : ℕ) :
    ∀ p ∈ 𝒞 (n+1), ‖(ctx.historyH S0 n p).1‖ ≤ Bu n ∧
      ‖(ctx.historyH S0 n p).2‖ ≤ Bv n :=
  (ctx.stages S0 (n+1)).bounds n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_regularity (n : ℕ) :
    ContDiffOn ℂ 1 (ctx.historyH S0 n) (𝒞 (n+1)) :=
  (ctx.stages S0 (n+1)).regularity n (Nat.lt_succ_self n)

theorem AbstractHistoryContext.history_chart :
    ∀ p ∈ 𝒟 0, imagPart p=0 → polarReal (ctx.historyM S0 0 p)=K (polarReal p) :=
  S0.chart

theorem AbstractHistoryContext.history_conjugacy (n : ℕ) :
    ∀ p ∈ 𝒟 (n+1), imagPart p=0 →
      perturb (ctx.historyH S0 n) (ctx.historyM S0 (n+1) p)=
        ctx.historyM S0 n (perturb (ctx.historyH S0 n) p) := by
  have hh := (ctx.stages S0 (n+1)).conjugacy n (Nat.lt_succ_self n)
  rw [ctx.stage_M_prefix S0 (n+1) n (Nat.le_succ n)] at hh
  exact hh

theorem AbstractHistoryContext.history_accumulated_chart (n : ℕ) :
    ∀ p ∈ 𝒟 n, imagPart p=0 →
      polarReal (perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n p))=
        K (polarReal (perturb (accumulated (ctx.historyH S0) n) p)) := by
  exact prefix_real_chart (S := 𝒟) (ctx.history_chart S0) n
    (fun j _ => ctx.history_mapD S0 j)
    (fun j _ p hp hpr => ctx.history_real S0 j p (ctx.history_sub S0 (j+1) hp) hpr)
    (fun j _ => ctx.history_conjugacy S0 j)

end ABCFlow.Moser

