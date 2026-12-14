/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCoherentHistory

/-! All-index geometric facts belong to the one constructed history.
Conjugacy and the original planar chart are explicitly restricted to real points. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)
local notation "𝒞" => domainSequence (controlWidth a q) (controlRadius x z) c
local notation "𝒟" => domainSequence (analyticWidth a q) (analyticRadius x z) c

include ctx S0 in
theorem ScheduleContext.history_sub (n : ℕ) : 𝒟 n⊆𝒞 n :=
  (ctx.stages S0 n).sub n le_rfl

theorem ScheduleContext.history_mapC (n : ℕ) :
    Set.MapsTo (perturb (ctx.historyH S0 n)) (𝒞 (n+1)) (𝒞 n) :=
  (ctx.stages S0 (n+1)).mapC n (Nat.lt_succ_self n)

theorem ScheduleContext.history_mapD (n : ℕ) :
    Set.MapsTo (perturb (ctx.historyH S0 n)) (𝒟 (n+1)) (𝒟 n) :=
  (ctx.stages S0 (n+1)).mapD n (Nat.lt_succ_self n)

theorem ScheduleContext.history_real (n : ℕ) :
    ∀ p∈𝒞 (n+1), imagPart p=0 → imagPart (ctx.historyH S0 n p)=0 :=
  (ctx.stages S0 (n+1)).real n (Nat.lt_succ_self n)

theorem ScheduleContext.history_injOn (n : ℕ) :
    Set.InjOn (perturb (ctx.historyH S0 n)) (𝒞 (n+1)) :=
  (ctx.stages S0 (n+1)).inj n (Nat.lt_succ_self n)

theorem ScheduleContext.history_deck (n : ℕ) :
    ∀ k : ℤ, ∀ p∈𝒞 (n+1),
      ctx.historyH S0 n (translate ((k : ℝ)*(2*Real.pi)) p)=ctx.historyH S0 n p :=
  (ctx.stages S0 (n+1)).deck n (Nat.lt_succ_self n)

theorem ScheduleContext.history_lipschitz (n : ℕ) :
    LipschitzOnWith (h.lipschitzSeq n) (ctx.historyH S0 n) (𝒞 (n+1)) :=
  (ctx.stages S0 (n+1)).lip n (Nat.lt_succ_self n)

theorem ScheduleContext.history_bounds (n : ℕ) :
    ∀ p∈𝒞 (n+1), ‖(ctx.historyH S0 n p).1‖≤componentSeq C γ q x z n ∧
      ‖(ctx.historyH S0 n p).2‖≤componentSeq C γ q x z n :=
  (ctx.stages S0 (n+1)).bounds n (Nat.lt_succ_self n)

theorem ScheduleContext.history_regularity (n : ℕ) :
    ContDiffOn ℂ 1 (ctx.historyH S0 n) (𝒞 (n+1)) :=
  (ctx.stages S0 (n+1)).regularity n (Nat.lt_succ_self n)

theorem ScheduleContext.history_chart :
    ∀ p∈𝒟 0, imagPart p=0 → polarReal (ctx.historyM S0 0 p)=K (polarReal p) :=
  S0.chart

theorem ScheduleContext.history_conjugacy (n : ℕ) :
    ∀ p∈𝒟 (n+1), imagPart p=0 →
      perturb (ctx.historyH S0 n) (ctx.historyM S0 (n+1) p)=
        ctx.historyM S0 n (perturb (ctx.historyH S0 n) p) := by
  have hh := (ctx.stages S0 (n+1)).conjugacy n (Nat.lt_succ_self n)
  rw [ctx.stage_M_prefix S0 (n+1) n (Nat.le_succ n)] at hh
  exact hh

theorem ScheduleContext.history_accumulated_chart (n : ℕ) :
    ∀ p∈𝒟 n, imagPart p=0 →
      polarReal (perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n p))=
        K (polarReal (perturb (accumulated (ctx.historyH S0) n) p)) := by
  exact prefix_real_chart (S := 𝒟) (ctx.history_chart S0) n
    (fun j _ => ctx.history_mapD S0 j)
    (fun j _ p hp hpr => ctx.history_real S0 j p (ctx.history_sub S0 (j+1) hp) hpr)
    (fun j _ => ctx.history_conjugacy S0 j)

end ABCFlow.Moser

