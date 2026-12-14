/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserHistoryGeometry

/-! Real pair-valued accumulated conjugacy retains the initial analytic map,
so the limit passage need not assume continuity of an abstract physical chart. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NearIdentity
open Moser RealPair

theorem prefix_real_pair_conjugacy {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {S : ℕ → Set (ℂ × ℂ)} (n : ℕ) :
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    (∀ j<n, ∀ p∈S (j+1), imagPart p=0 → imagPart (H j p)=0) →
    (∀ j<n, ∀ p∈S (j+1), imagPart p=0 →
      perturb (H j) (M (j+1) p)=M j (perturb (H j) p)) →
    ∀ p∈S n, imagPart p=0 →
      perturb (accumulated H n) (M n p)=M 0 (perturb (accumulated H n) p) := by
  induction n with
  | zero => intro _ _ _ p _ _; simp [accumulated,perturb]
  | succ n ih =>
    intro hm hr hc p hp hpr
    rw [accumulated,perturb_compose,perturb_compose,hc n (Nat.lt_succ_self n) p hp hpr]
    exact ih (fun j hj => hm j (Nat.lt_succ_of_lt hj))
      (fun j hj => hr j (Nat.lt_succ_of_lt hj))
      (fun j hj => hc j (Nat.lt_succ_of_lt hj)) _ (hm n (Nat.lt_succ_self n) hp)
      (perturb_real hpr (hr n (Nat.lt_succ_self n) p hp hpr))

end ABCFlow.NearIdentity

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

theorem ScheduleContext.history_pair_conjugacy {C γ q x z a c ν ω ε : ℝ}
    {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
    (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0) (n : ℕ) :
    ∀ p∈domainSequence (analyticWidth a q) (analyticRadius x z) c n, imagPart p=0 →
      perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n p)=
        ctx.historyM S0 0 (perturb (accumulated (ctx.historyH S0) n) p) :=
  prefix_real_pair_conjugacy n (fun j _ => ctx.history_mapD S0 j)
    (fun j _ p hp hpr => ctx.history_real S0 j p (ctx.history_sub S0 (j+1) hp) hpr)
    (fun j _ => ctx.history_conjugacy S0 j)

end ABCFlow.Moser

