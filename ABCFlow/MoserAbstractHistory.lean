/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserStageInitial

/-! Coherent histories for arbitrary actual analytic stages.
Successor availability is an explicit internal input; a public application
must discharge it with an actual finite extension theorem. Each choice keeps
the new stage, inverse and exact correction/conjugate identities together.
No scalar schedule or analytic-limit conclusion is asserted here. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

structure AbstractSuccessor {r R t b d : ℕ → ℝ} {c ν γ : ℝ}
    {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ}
    (ω : ℝ) {n : ℕ} (S : AnalyticStage r R t b d c ν γ κ Bu Bv K n) where
  next : AnalyticStage r R t b d c ν γ κ Bu Bv K (n+1)
  inverse : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)
  oldH : ∀ j<n, next.H j=S.H j
  oldM : ∀ j≤n, next.M j=S.M j
  actualH : next.H n=correction
    (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ
  actualM : next.M (n+1)=conjugate inverse
    (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ν γ
  source : inverse.source=domainSequence t b c (n+1)
  forward : (inverse : (ℂ × ℂ) → ℂ × ℂ)=
    changeMap (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ

structure AbstractHistoryContext (r R t b d : ℕ → ℝ) (c ν γ ω : ℝ)
    (κ : ℕ → ℝ≥0) (Bu Bv : ℕ → ℝ) (K : ℂ → ℂ) : Prop where
  successor_exists : ∀ {n : ℕ} (S : AnalyticStage r R t b d c ν γ κ Bu Bv K n),
    Nonempty (AbstractSuccessor ω S)

variable {r R t b d : ℕ → ℝ} {c ν γ ω : ℝ}
variable {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ}
variable (ctx : AbstractHistoryContext r R t b d c ν γ ω κ Bu Bv K)
variable (S0 : AnalyticStage r R t b d c ν γ κ Bu Bv K 0)

def AbstractHistoryContext.successor {n : ℕ}
    (S : AnalyticStage r R t b d c ν γ κ Bu Bv K n) : AbstractSuccessor ω S :=
  Classical.choice (ctx.successor_exists S)

def AbstractHistoryContext.stages
    (ctx : AbstractHistoryContext r R t b d c ν γ ω κ Bu Bv K)
    (S0 : AnalyticStage r R t b d c ν γ κ Bu Bv K 0) :
    (n : ℕ) → AnalyticStage r R t b d c ν γ κ Bu Bv K n
  | 0 => S0
  | n+1 => (ctx.successor (ctx.stages S0 n)).next

theorem AbstractHistoryContext.stages_zero : ctx.stages S0 0=S0 := rfl

theorem AbstractHistoryContext.stages_succ (n : ℕ) :
    ctx.stages S0 (n+1)=(ctx.successor (ctx.stages S0 n)).next := rfl

theorem AbstractHistoryContext.stages_oldH (n : ℕ) :
    ∀ j<n, (ctx.stages S0 (n+1)).H j=(ctx.stages S0 n).H j :=
  (ctx.successor (ctx.stages S0 n)).oldH

theorem AbstractHistoryContext.stages_oldM (n : ℕ) :
    ∀ j≤n, (ctx.stages S0 (n+1)).M j=(ctx.stages S0 n).M j :=
  (ctx.successor (ctx.stages S0 n)).oldM

def AbstractHistoryContext.historyH (j : ℕ) : (ℂ × ℂ) → ℂ × ℂ :=
  (ctx.stages S0 (j+1)).H j

def AbstractHistoryContext.historyM (j : ℕ) : (ℂ × ℂ) → ℂ × ℂ :=
  (ctx.stages S0 j).M j

def AbstractHistoryContext.historyInverse (j : ℕ) : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ) :=
  (ctx.successor (ctx.stages S0 j)).inverse

theorem AbstractHistoryContext.stage_H_prefix (n : ℕ) :
    ∀ j<n, (ctx.stages S0 n).H j=ctx.historyH S0 j := by
  induction n with
  | zero => intro j hj; exact (Nat.not_lt_zero j hj).elim
  | succ n ih =>
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · exact (ctx.stages_oldH S0 n j hj).trans (ih j hj)
    · rfl

theorem AbstractHistoryContext.stage_M_prefix (n : ℕ) :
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

theorem AbstractHistoryContext.history_initial : ctx.historyM S0 0=S0.M 0 := rfl

theorem AbstractHistoryContext.history_correction (n : ℕ) :
    ctx.historyH S0 n=correction
      (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ω γ :=
  (ctx.successor (ctx.stages S0 n)).actualH

theorem AbstractHistoryContext.history_conjugate (n : ℕ) :
    ctx.historyM S0 (n+1)=conjugate (ctx.historyInverse S0 n)
      (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ν γ :=
  (ctx.successor (ctx.stages S0 n)).actualM

theorem AbstractHistoryContext.history_source (n : ℕ) :
    (ctx.historyInverse S0 n).source=domainSequence t b c (n+1) :=
  (ctx.successor (ctx.stages S0 n)).source

theorem AbstractHistoryContext.history_forward (n : ℕ) :
    (ctx.historyInverse S0 n : (ℂ × ℂ) → ℂ × ℂ)=changeMap
      (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ω γ :=
  (ctx.successor (ctx.stages S0 n)).forward

theorem AbstractHistoryContext.history_twistMap (n : ℕ) :
    twistMap (angularResidual (ctx.historyM S0 n) ν γ) (radialResidual (ctx.historyM S0 n)) ν γ =
      ctx.historyM S0 n := twistMap_residuals _ _ _

theorem AbstractHistoryContext.history_accumulated (n : ℕ) :
    accumulated (ctx.stages S0 n).H n=accumulated (ctx.historyH S0) n :=
  accumulated_congr_prefix n (ctx.stage_H_prefix S0 n)

theorem AbstractHistoryContext.history_families (n : ℕ) :
    StripFamily (angularResidual (ctx.historyM S0 n) ν γ)
      (r n) (d n) (Metric.ball (c : ℂ) (R n)) ∧
    StripFamily (radialResidual (ctx.historyM S0 n))
      (r n) (d n) (Metric.ball (c : ℂ) (R n)) ∧
    RealOn (angularResidual (ctx.historyM S0 n) ν γ) (domainSequence r R c n) ∧
    RealOn (radialResidual (ctx.historyM S0 n)) (domainSequence r R c n) :=
  ⟨(ctx.stages S0 n).angular,(ctx.stages S0 n).radial,
    (ctx.stages S0 n).angular_real,(ctx.stages S0 n).radial_real⟩

end ABCFlow.Moser

