/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuantitativeNearIdentity
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! Actual accumulated coordinate changes with all intermediate domains.
The displacement Lipschitz budget is the product budget minus one; individual
smallness of the factors is not claimed to imply smallness of the composition. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.NearIdentity
variable {E : Type*} [NormedAddCommGroup E]

def composeDisplacement (K H : E → E) (p : E) : E := H p+K (perturb H p)

theorem perturb_compose (K H : E → E) (p : E) :
    perturb (composeDisplacement K H) p=perturb K (perturb H p) := by
  simp only [perturb,composeDisplacement,add_assoc]

theorem perturb_lipschitz {H : E → E} {S : Set E} {κ : ℝ≥0}
    (hH : LipschitzOnWith κ H S) : LipschitzOnWith (1+κ) (perturb H) S :=
  LipschitzWith.id.lipschitzOnWith.add hH

theorem compose_lipschitz {K H : E → E} {S T : Set E} {κH κK : ℝ≥0}
    (hH : LipschitzOnWith κH H S) (hK : LipschitzOnWith κK K T)
    (hmap : Set.MapsTo (perturb H) S T) :
    LipschitzOnWith (κH+κK*(1+κH)) (composeDisplacement K H) S :=
  hH.add (hK.comp (perturb_lipschitz hH) hmap)

theorem compose_norm {K H : E → E} {S T : Set E} {BH BK : ℝ}
    (hH : ∀ p∈S, ‖H p‖≤BH) (hK : ∀ p∈T, ‖K p‖≤BK)
    (hmap : Set.MapsTo (perturb H) S T) {p : E} (hp : p∈S) :
    ‖composeDisplacement K H p‖≤BH+BK :=
  (norm_add_le _ _).trans (add_le_add (hH p hp) (hK _ (hmap hp)))

theorem compose_increment {K H : E → E} {S T : Set E} {κK : ℝ≥0} {BH : ℝ}
    (hK : LipschitzOnWith κK K T) (hH : ∀ p∈S, ‖H p‖≤BH)
    (hsub : S⊆T) (hmap : Set.MapsTo (perturb H) S T) {p : E} (hp : p∈S) :
    ‖perturb (composeDisplacement K H) p-perturb K p‖≤(1+(κK : ℝ))*BH := by
  rw [perturb_compose]
  have hh := lipschitzOnWith_iff_norm_sub_le.mp (perturb_lipschitz hK) (hmap hp) (hsub hp)
  have hd : perturb H p-p=H p := by simp [perturb]
  rw [hd] at hh
  exact hh.trans (mul_le_mul_of_nonneg_left (hH p hp) (by positivity))

def accumulated (H : ℕ → E → E) : ℕ → E → E
  | 0 => fun _ => 0
  | n+1 => composeDisplacement (accumulated H n) (H n)

def lipBudget (κ : ℕ → ℝ≥0) : ℕ → ℝ≥0
  | 0 => 0
  | n+1 => κ n+lipBudget κ n*(1+κ n)

theorem lipBudget_product (κ : ℕ → ℝ≥0) (n : ℕ) :
    1+lipBudget κ n=∏ i∈Finset.range n, (1+κ i) := by
  induction n with
  | zero => simp [lipBudget]
  | succ n ih =>
    rw [Finset.prod_range_succ,← ih,lipBudget]
    ring

theorem accumulated_lipschitz {H : ℕ → E → E} {S : ℕ → Set E} {κ : ℕ → ℝ≥0}
    (hH : ∀ n, LipschitzOnWith (κ n) (H n) (S (n+1)))
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n)) (n : ℕ) :
    LipschitzOnWith (lipBudget κ n) (accumulated H n) (S n) := by
  induction n with
  | zero => exact (LipschitzWith.const (0 : E)).lipschitzOnWith
  | succ n ih => exact compose_lipschitz (hH n) ih (hmap n)

theorem accumulated_norm {H : ℕ → E → E} {S : ℕ → Set E} {B : ℕ → ℝ}
    (hH : ∀ n, ∀ p∈S (n+1), ‖H n p‖≤B n)
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (n : ℕ) {p : E} (hp : p∈S n) :
    ‖accumulated H n p‖≤∑ i∈Finset.range n, B i := by
  induction n generalizing p with
  | zero => simp [accumulated]
  | succ n ih =>
    rw [accumulated,Finset.sum_range_succ,add_comm]
    exact compose_norm (hH n) (fun p hp => ih hp) (hmap n) hp

theorem accumulated_increment {H : ℕ → E → E} {S : ℕ → Set E}
    {κ : ℕ → ℝ≥0} {B : ℕ → ℝ}
    (hL : ∀ n, LipschitzOnWith (κ n) (H n) (S (n+1)))
    (hH : ∀ n, ∀ p∈S (n+1), ‖H n p‖≤B n)
    (hsub : ∀ n, S (n+1)⊆S n)
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (n : ℕ) {p : E} (hp : p∈S (n+1)) :
    ‖perturb (accumulated H (n+1)) p-perturb (accumulated H n) p‖≤
      (1+(lipBudget κ n : ℝ))*B n :=
  compose_increment (accumulated_lipschitz hL hmap n) (hH n) (hsub n) (hmap n) hp

end ABCFlow.NearIdentity

