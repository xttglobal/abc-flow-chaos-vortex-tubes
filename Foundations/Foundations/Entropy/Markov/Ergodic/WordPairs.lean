/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.Bridge

/-! Two fixed words and the sum of all bridge coordinates in one actual block;
Walters, finite Markov shifts. -/
noncomputable section
open scoped Classical BigOperators
open Finset Matrix
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

/-- The q-edge word after a p-edge prefix and an n-edge bridge. -/
def suffixWord (p n q : ℕ) (u : Fin (p+(n+q)+1) → I) : Fin (q+1) → I :=
  fun i => u ⟨p+n+i.val, by omega⟩

theorem suffixWord_last (p n q : ℕ) (u : Fin (p+(n+q)+1) → I) :
    suffixWord p n q u (Fin.last q) = u (Fin.last (p+(n+q))) := by
  unfold suffixWord
  congr 1
  apply Fin.ext
  simp
  omega

theorem suffixWord_zero (p n : ℕ) (u : Fin (p+n+1) → I) (v : Fin 1 → I) :
    suffixWord p n 0 u = v ↔ u (Fin.last (p+n)) = v 0 := by
  constructor
  · intro h
    exact congrFun h 0
  · intro h
    funext i
    have hi : i = 0 := Fin.ext (by omega)
    subst i
    exact h

@[simp] theorem append_eq_append {n : ℕ} (u v : Fin (n+1) → I) (i j : I) :
    append u i = append v j ↔ u = v ∧ i = j := by
  constructor
  · intro h
    exact ⟨by simpa [append] using congrArg Fin.init h,
      by simpa using congrFun h (Fin.last (n+1))⟩
  · rintro ⟨rfl, rfl⟩
    rfl

@[simp] theorem suffixWord_append (p n q : ℕ) (u : Fin (p+(n+q)+1) → I) (j : I) :
    suffixWord p n (q+1) (append u j) = append (suffixWord p n q u) j := by
  funext i
  refine Fin.lastCases ?_ (fun i => ?_) i
  · rw [append_last]
    change append u j ⟨p+n+(q+1), _⟩ = j
    convert append_last u j using 1
    congr 1
    apply Fin.ext
    simp
    omega
  · rw [append_castSucc]
    exact append_castSucc u j ⟨p+n+i.val, by omega⟩

/-- Summing every full consecutive word with the two specified subwords leaves the bridge power. -/
theorem sum_word_pair (D : Data I) (p n q : ℕ) (w : Fin (p+1) → I) (v : Fin (q+1) → I) :
    (∑ u : Fin (p+(n+q)+1) → I,
      if prefixWord p (n+q) u = w ∧ suffixWord p n q u = v then blockWeight D (p+(n+q)) u else 0) =
      blockWeight D p w * (transitionMatrix D ^ n) (w (Fin.last p)) (v 0) * edgeWeight D q v := by
  induction q with
  | zero =>
      simp only [Nat.add_zero, suffixWord_zero, edgeWeight, Fin.prod_univ_zero, mul_one]
      exact sum_prefix_endpoint D p n w (v 0)
  | succ q ih =>
      obtain ⟨⟨j, v₀⟩, hv⟩ := (Fin.snocEquiv (fun _ : Fin (q+2) => I)).surjective v
      rw [← hv]
      change (∑ u : Fin (p+(n+(q+1))+1) → I,
        if prefixWord p (n+(q+1)) u = w ∧ suffixWord p n (q+1) u = append v₀ j
          then blockWeight D (p+(n+(q+1))) u else 0) =
        blockWeight D p w * (transitionMatrix D ^ n) (w (Fin.last p)) (append v₀ j 0) *
          edgeWeight D (q+1) (append v₀ j)
      simp only [Nat.add_succ]
      conv_lhs => rw [Data.sum_words_append (n := p+(n+q))]
      simp only [prefixWord_append, suffixWord_append, append_eq_append, D.blockWeight_append,
        edgeWeight_append, show append v₀ j 0 = v₀ 0 from append_castSucc v₀ j 0]
      have he : (∑ u : Fin (p+(n+q)+1) → I, ∑ a,
          if prefixWord p (n+q) u = w ∧ (suffixWord p n q u = v₀ ∧ a = j) then
            blockWeight D (p+(n+q)) u * D.P (u (Fin.last (p+(n+q)))) a else 0) =
          (∑ u : Fin (p+(n+q)+1) → I,
            if prefixWord p (n+q) u = w ∧ suffixWord p n q u = v₀ then blockWeight D (p+(n+q)) u else 0) *
              D.P (v₀ (Fin.last q)) j := by
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro u _
        by_cases hp : prefixWord p (n+q) u = w
        · by_cases hs : suffixWord p n q u = v₀
          · have ht : u (Fin.last (p+(n+q))) = v₀ (Fin.last q) := by
              rw [← suffixWord_last p n q u, hs]
            simp [hp, hs, ht]
          · simp [hp, hs]
        · simp [hp]
      rw [he, ih]
      ring

end Foundations.Entropy.Markov.Ergodic
