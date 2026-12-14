/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserStageRecursion
import ABCFlow.MoserStageInitial

/-! Diagonal histories agree with every constructed finite prefix.
The inverse sequence is projected from the same chosen successor packet. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological NearIdentity

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

def ScheduleContext.historyH (j : ℕ) : (ℂ × ℂ) → ℂ × ℂ :=
  (ctx.stages S0 (j+1)).H j

def ScheduleContext.historyM (j : ℕ) : (ℂ × ℂ) → ℂ × ℂ :=
  (ctx.stages S0 j).M j

def ScheduleContext.historyInverse (j : ℕ) : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ) :=
  (ctx.successor (ctx.stages S0 j)).inverse

theorem ScheduleContext.stage_H_prefix (n : ℕ) :
    ∀ j<n, (ctx.stages S0 n).H j=ctx.historyH S0 j := by
  induction n with
  | zero => intro j hj; exact (Nat.not_lt_zero j hj).elim
  | succ n ih =>
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · exact (ctx.stages_oldH S0 n j hj).trans (ih j hj)
    · rfl

theorem ScheduleContext.stage_M_prefix (n : ℕ) :
    ∀ j≤n, (ctx.stages S0 n).M j=ctx.historyM S0 j := by
  induction n with
  | zero =>
    intro j hj
    have hj0 := Nat.eq_zero_of_le_zero hj
    subst j
    rfl
  | succ n ih =>
    intro j hj
    rcases lt_or_eq_of_le hj with hj | rfl
    · have hjn := Nat.le_of_lt_succ hj
      exact (ctx.stages_oldM S0 n j hjn).trans (ih j hjn)
    · rfl

theorem ScheduleContext.history_initial : ctx.historyM S0 0=S0.M 0 := rfl

theorem ScheduleContext.history_correction (n : ℕ) :
    ctx.historyH S0 n=correction
      (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ω γ :=
  (ctx.successor (ctx.stages S0 n)).actualH

theorem ScheduleContext.history_conjugate (n : ℕ) :
    ctx.historyM S0 (n+1)=conjugate (ctx.historyInverse S0 n)
      (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ν γ :=
  (ctx.successor (ctx.stages S0 n)).actualM

theorem ScheduleContext.history_source (n : ℕ) :
    (ctx.historyInverse S0 n).source=
      domainSequence (controlWidth a q) (controlRadius x z) c (n+1) :=
  (ctx.successor (ctx.stages S0 n)).source

theorem ScheduleContext.history_forward (n : ℕ) :
    (ctx.historyInverse S0 n : (ℂ × ℂ) → ℂ × ℂ)=changeMap
      (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ω γ :=
  (ctx.successor (ctx.stages S0 n)).forward

theorem ScheduleContext.history_twistMap (n : ℕ) :
    twistMap (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ν γ =
      ctx.historyM S0 n := twistMap_residuals _ _ _

theorem ScheduleContext.history_accumulated (n : ℕ) :
    accumulated (ctx.stages S0 n).H n=accumulated (ctx.historyH S0) n :=
  accumulated_congr_prefix n (ctx.stage_H_prefix S0 n)

end ABCFlow.Moser

