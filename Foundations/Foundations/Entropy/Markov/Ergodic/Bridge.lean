/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.Shifted

/-! Finite bridge sums from actual consecutive-word products; Walters,
finite Markov shifts. -/
noncomputable section
set_option backward.isDefEq.respectTransparency false
open scoped Classical BigOperators
open Finset Matrix
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

/-- The initial p-edge word in a longer word with n additional edges. -/
def prefixWord (p n : ℕ) (u : Fin (p+n+1) → I) : Fin (p+1) → I :=
  fun i => u ⟨i.val, by omega⟩

@[simp] theorem prefixWord_zero (p : ℕ) (u : Fin (p+1) → I) : prefixWord p 0 u = u := rfl

@[simp] theorem prefixWord_append (p n : ℕ) (u : Fin (p+n+1) → I) (j : I) :
    prefixWord p (n+1) (append u j) = prefixWord p n u := by
  funext i
  exact append_castSucc u j ⟨i.val, by omega⟩

/-- Grouping finite sums by an actual endpoint, without conditioning or division. -/
theorem sum_group_endpoint {A : Type*} [Fintype A] (F : A → ℝ) (e : A → I)
    (s : A → Prop) [DecidablePred s] (g : I → ℝ) :
    (∑ a, if s a then F a * g (e a) else 0) =
      ∑ j, (∑ a, if s a ∧ e a = j then F a else 0) * g j := by
  simp only [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a _
  by_cases h : s a <;> simp [h, ite_mul]

/-- The sum of all actual extensions with a fixed endpoint is a matrix-power entry. -/
theorem sum_prefix_endpoint (D : Data I) (p n : ℕ) (w : Fin (p+1) → I) (j : I) :
    (∑ u : Fin (p+n+1) → I,
      if prefixWord p n u = w ∧ u (Fin.last (p+n)) = j then blockWeight D (p+n) u else 0) =
      blockWeight D p w * (transitionMatrix D ^ n) (w (Fin.last p)) j := by
  induction n generalizing j with
  | zero =>
      simp only [Nat.add_zero, prefixWord_zero, pow_zero, Matrix.one_apply]
      rw [Finset.sum_eq_single w]
      · by_cases h : w (Fin.last p) = j <;> simp [h]
      · intro u _ hu
        simp [hu]
      · simp
  | succ n ih =>
      simp only [Nat.add_succ]
      conv_lhs => rw [Data.sum_words_append (n := p+n)]
      simp only [prefixWord_append, append_last, D.blockWeight_append]
      have he : (∑ u : Fin (p+n+1) → I, ∑ a,
          if prefixWord p n u = w ∧ a = j then blockWeight D (p+n) u * D.P (u (Fin.last (p+n))) a else 0) =
          ∑ u : Fin (p+n+1) → I,
            if prefixWord p n u = w then blockWeight D (p+n) u * D.P (u (Fin.last (p+n))) j else 0 := by
        apply Finset.sum_congr rfl
        intro u _
        by_cases h : prefixWord p n u = w <;> simp [h]
      rw [he]
      conv_lhs => rw [sum_group_endpoint (blockWeight D (p+n))
        (fun u : Fin (p+n+1) → I => u (Fin.last (p+n)))
        (fun u => prefixWord p n u = w) (fun l => D.P l j)]
      simp_rw [ih]
      simp only [mul_assoc, Nat.add_zero]
      rw [← Finset.mul_sum, pow_succ, Matrix.mul_apply]
      rfl

/-- The zero-edge endpoint boundary is a Kronecker condition, not a stationary row. -/
theorem sum_prefix_endpoint_zero (D : Data I) (p : ℕ) (w : Fin (p+1) → I) (j : I) :
    (∑ u : Fin (p+1) → I,
      if u = w ∧ u (Fin.last p) = j then blockWeight D p u else 0) =
      if w (Fin.last p) = j then blockWeight D p w else 0 := by
  simpa [Matrix.one_apply, mul_ite] using sum_prefix_endpoint D p 0 w j

/-- The raw edge product of a finite word. -/
def edgeWeight (D : Data I) (n : ℕ) (w : Fin (n+1) → I) : ℝ :=
  ∏ k : Fin n, D.P (w k.castSucc) (w k.succ)

theorem edgeWeight_append (D : Data I) (n : ℕ) (u : Fin (n+1) → I) (j : I) :
    edgeWeight D (n+1) (append u j) = edgeWeight D n u * D.P (u (Fin.last n)) j := by
  unfold edgeWeight
  rw [Fin.prod_univ_castSucc]
  simp only [← Fin.castSucc_succ, append_castSucc, Fin.succ_last, append_last]

/-- Summing raw bridge-path products gives every matrix power, without dividing by any mass. -/
theorem sum_bridge_products (D : Data I) (n : ℕ) (i j : I) :
    (∑ u : Fin (n+1) → I,
      if u 0 = i ∧ u (Fin.last n) = j then edgeWeight D n u else 0) =
      (transitionMatrix D ^ n) i j := by
  induction n generalizing j with
  | zero =>
      rw [← (Equiv.funUnique (Fin 1) I).symm.sum_comp]
      simp [edgeWeight, Matrix.one_apply, ite_and]
  | succ n ih =>
      rw [Data.sum_words_append]
      have hz (u : Fin (n+1) → I) (a : I) : append u a 0 = u 0 := append_castSucc u a 0
      simp only [hz, append_last, edgeWeight_append]
      have he : (∑ u : Fin (n+1) → I, ∑ a,
          if u 0 = i ∧ a = j then edgeWeight D n u * D.P (u (Fin.last n)) a else 0) =
          ∑ u : Fin (n+1) → I,
            if u 0 = i then edgeWeight D n u * D.P (u (Fin.last n)) j else 0 := by
        apply Finset.sum_congr rfl
        intro u _
        by_cases h : u 0 = i <;> simp [h]
      rw [he]
      conv_lhs => rw [sum_group_endpoint (edgeWeight D n)
        (fun u : Fin (n+1) → I => u (Fin.last n)) (fun u => u 0 = i) (fun l => D.P l j)]
      simp_rw [ih]
      rw [pow_succ, Matrix.mul_apply]
      rfl

end Foundations.Entropy.Markov.Ergodic
