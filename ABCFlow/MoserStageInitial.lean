/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserFiniteStage

/-! Initialize exactly the supplied current map and real original chart.
No step properties or geometric zeros are assumed at index zero. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NearIdentity

theorem accumulated_congr_prefix {E : Type*} [NormedAddCommGroup E]
    {H G : ℕ → E → E} (n : ℕ) :
    (∀ j<n, H j=G j) → accumulated H n=accumulated G n := by
  induction n with
  | zero => intro _; rfl
  | succ n ih =>
    intro h
    simp only [accumulated,h n (Nat.lt_succ_self n),
      ih (fun j hj => h j (Nat.lt_succ_of_lt hj))]

end ABCFlow.NearIdentity

namespace ABCFlow.Moser
open Cohomological RealPair

theorem AnalyticStage.initial {r R t b d : ℕ → ℝ} {c ν γ : ℝ}
    {κ : ℕ → ℝ≥0} {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ} (M : (ℂ × ℂ) → ℂ × ℂ)
    (hsub : domainSequence r R c 0⊆domainSequence t b c 0)
    (hchart : ∀ p∈domainSequence r R c 0, imagPart p=0 → polarReal (M p)=K (polarReal p))
    (hf : StripFamily (angularResidual M ν γ) (r 0) (d 0) (Metric.ball (c : ℂ) (R 0)))
    (hg : StripFamily (radialResidual M) (r 0) (d 0) (Metric.ball (c : ℂ) (R 0)))
    (hfr : RealOn (angularResidual M ν γ) (domainSequence r R c 0))
    (hgr : RealOn (radialResidual M) (domainSequence r R c 0)) :
    ∃ S : AnalyticStage r R t b d c ν γ κ Bu Bv K 0, S.M 0=M := by
  refine ⟨{
    H := fun _ _ => 0
    M := fun _ => M
    sub := ?_
    mapC := fun j hj => (Nat.not_lt_zero j hj).elim
    mapD := fun j hj => (Nat.not_lt_zero j hj).elim
    real := fun j hj => (Nat.not_lt_zero j hj).elim
    inj := fun j hj => (Nat.not_lt_zero j hj).elim
    deck := fun j hj => (Nat.not_lt_zero j hj).elim
    lip := fun j hj => (Nat.not_lt_zero j hj).elim
    bounds := fun j hj => (Nat.not_lt_zero j hj).elim
    regularity := fun j hj => (Nat.not_lt_zero j hj).elim
    chart := hchart
    conjugacy := fun j hj => (Nat.not_lt_zero j hj).elim
    angular := hf
    radial := hg
    angular_real := hfr
    radial_real := hgr
  },rfl⟩
  intro j hj
  have hj0 := Nat.eq_zero_of_le_zero hj
  subst j
  exact hsub

end ABCFlow.Moser

