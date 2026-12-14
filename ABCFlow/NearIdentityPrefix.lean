/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentityRealChart

/-! Finite accumulated changes require only the already constructed steps.
No property of a step with index at least n is used at stage n. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.NearIdentity
open Moser RealPair

theorem prefix_lipschitz {E : Type*} [NormedAddCommGroup E]
    {H : ℕ → E → E} {S : ℕ → Set E} {κ : ℕ → ℝ≥0} (n : ℕ) :
    (∀ j<n, LipschitzOnWith (κ j) (H j) (S (j+1))) →
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    LipschitzOnWith (lipBudget κ n) (accumulated H n) (S n) := by
  induction n with
  | zero => intro _ _; exact (LipschitzWith.const (0 : E)).lipschitzOnWith
  | succ n ih =>
    intro hH hm
    exact compose_lipschitz (hH n (Nat.lt_succ_self n))
      (ih (fun j hj => hH j (Nat.lt.step hj)) (fun j hj => hm j (Nat.lt.step hj)))
      (hm n (Nat.lt_succ_self n))

theorem prefix_norm {E : Type*} [NormedAddCommGroup E]
    {H : ℕ → E → E} {S : ℕ → Set E} {B : ℕ → ℝ} (n : ℕ) :
    (∀ j<n, ∀ p∈S (j+1), ‖H j p‖≤B j) →
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    ∀ p∈S n, ‖accumulated H n p‖≤∑ i∈Finset.range n, B i := by
  induction n with
  | zero => intro _ _ p _; simp [accumulated]
  | succ n ih =>
    intro hH hm p hp
    rw [accumulated,Finset.sum_range_succ,add_comm]
    exact compose_norm (hH n (Nat.lt_succ_self n))
      (ih (fun j hj => hH j (Nat.lt.step hj)) (fun j hj => hm j (Nat.lt.step hj)))
      (hm n (Nat.lt_succ_self n)) hp

theorem prefix_real {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)} (n : ℕ) :
    (∀ j<n, ∀ p∈S (j+1), imagPart p=0 → imagPart (H j p)=0) →
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    ∀ p∈S n, imagPart p=0 → imagPart (accumulated H n p)=0 := by
  induction n with
  | zero => intro _ _ p _ _; simp [accumulated,imagPart,RealPair.realPart]
  | succ n ih =>
    intro hH hm p hp hpr
    exact compose_real (hH n (Nat.lt_succ_self n))
      (ih (fun j hj => hH j (Nat.lt.step hj)) (fun j hj => hm j (Nat.lt.step hj)))
      (hm n (Nat.lt_succ_self n)) hp hpr

theorem prefix_deck {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)}
    {τ : ℝ} (n : ℕ) :
    (∀ j<n, ∀ p∈S (j+1), H j (translate τ p)=H j p) →
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    ∀ p∈S n, accumulated H n (translate τ p)=accumulated H n p := by
  induction n with
  | zero => intro _ _ p _; rfl
  | succ n ih =>
    intro hH hm p hp
    exact compose_deck (hH n (Nat.lt_succ_self n))
      (ih (fun j hj => hH j (Nat.lt.step hj)) (fun j hj => hm j (Nat.lt.step hj)))
      (hm n (Nat.lt_succ_self n)) hp

theorem prefix_component_bounds {H : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {S : ℕ → Set (ℂ × ℂ)} {Bu Bv : ℕ → ℝ} (n : ℕ) :
    (∀ j<n, ∀ p∈S (j+1), ‖(H j p).1‖≤Bu j ∧ ‖(H j p).2‖≤Bv j) →
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    ∀ p∈S n, ‖(accumulated H n p).1‖≤∑ i∈Finset.range n, Bu i ∧
      ‖(accumulated H n p).2‖≤∑ i∈Finset.range n, Bv i := by
  induction n with
  | zero => intro _ _ p _; simp [accumulated]
  | succ n ih =>
    intro hH hm p hp
    have hh := compose_component_bounds (hH n (Nat.lt_succ_self n))
      (ih (fun j hj => hH j (Nat.lt.step hj)) (fun j hj => hm j (Nat.lt.step hj)))
      (hm n (Nat.lt_succ_self n)) hp
    simpa only [accumulated,Finset.sum_range_succ,add_comm] using hh

theorem prefix_injOn {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)} (n : ℕ) :
    (∀ j<n, Set.InjOn (perturb (H j)) (S (j+1))) →
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    Set.InjOn (perturb (accumulated H n)) (S n) := by
  induction n with
  | zero => intro _ _ p _ q _ he; simpa [accumulated,perturb] using he
  | succ n ih =>
    intro hH hm
    exact compose_injOn (hH n (Nat.lt_succ_self n))
      (ih (fun j hj => hH j (Nat.lt.step hj)) (fun j hj => hm j (Nat.lt.step hj)))
      (hm n (Nat.lt_succ_self n))

theorem prefix_contDiffOn {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)} (n : ℕ) :
    (∀ j<n, ContDiffOn ℂ 1 (H j) (S (j+1))) →
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    ContDiffOn ℂ 1 (accumulated H n) (S n) := by
  induction n with
  | zero => intro _ _; exact contDiffOn_const
  | succ n ih =>
    intro hH hm
    exact compose_contDiffOn (hH n (Nat.lt_succ_self n))
      (ih (fun j hj => hH j (Nat.lt.step hj)) (fun j hj => hm j (Nat.lt.step hj)))
      (hm n (Nat.lt_succ_self n))

theorem prefix_real_chart {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {S : ℕ → Set (ℂ × ℂ)} {K : ℂ → ℂ}
    (hstart : ∀ p∈S 0, imagPart p=0 → polarReal (M 0 p)=K (polarReal p)) (n : ℕ) :
    (∀ j<n, Set.MapsTo (perturb (H j)) (S (j+1)) (S j)) →
    (∀ j<n, ∀ p∈S (j+1), imagPart p=0 → imagPart (H j p)=0) →
    (∀ j<n, ∀ p∈S (j+1), imagPart p=0 →
      perturb (H j) (M (j+1) p)=M j (perturb (H j) p)) →
    ∀ p∈S n, imagPart p=0 →
      polarReal (perturb (accumulated H n) (M n p))=
        K (polarReal (perturb (accumulated H n) p)) := by
  induction n with
  | zero => intro _ _ _ p hp hpr; simpa [accumulated,perturb] using hstart p hp hpr
  | succ n ih =>
    intro hm hr hc p hp hpr
    rw [accumulated,perturb_compose,perturb_compose,hc n (Nat.lt_succ_self n) p hp hpr]
    exact ih (fun j hj => hm j (Nat.lt.step hj)) (fun j hj => hr j (Nat.lt.step hj))
      (fun j hj => hc j (Nat.lt.step hj)) _ (hm n (Nat.lt_succ_self n) hp)
      (perturb_real hpr (hr n (Nat.lt_succ_self n) p hp hpr))

end ABCFlow.NearIdentity

