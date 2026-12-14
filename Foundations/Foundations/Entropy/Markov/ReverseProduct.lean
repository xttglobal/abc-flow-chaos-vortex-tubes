/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Finite

/-! Zero-safe stationary reversal of finite block products.

This is the telescoping balance identity for a stationary chain and its
reverse. Only the positive stationary coordinate used in `reverse_balance` is
cancelled. -/
noncomputable section
open scoped BigOperators
open Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
namespace Data
variable (D : Data I)

/-- Balance telescopes through a whole word without cancelling any transition. -/
theorem reverse_product_balance (n : ℕ) (w : Fin (n+1) → I) :
    D.pi (w (Fin.last n)) *
      ∏ k : Fin n, reverse D.P D.pi (w k.succ) (w k.castSucc) = blockWeight D n w := by
  induction n with
  | zero => simp [blockWeight]
  | succ n ih =>
    obtain ⟨⟨j, v⟩, hw⟩ := (Fin.snocEquiv (fun _ : Fin (n+2) => I)).surjective w
    rw [← hw]
    change D.pi (append v j (Fin.last (n+1))) *
      (∏ k : Fin (n+1), reverse D.P D.pi (append v j k.succ) (append v j k.castSucc)) =
        blockWeight D (n+1) (append v j)
    rw [Fin.prod_univ_castSucc, D.blockWeight_append]
    simp only [← Fin.castSucc_succ, append_castSucc, Fin.succ_last, append_last]
    calc
      _ = (D.pi j * reverse D.P D.pi j (v (Fin.last n))) *
          ∏ k : Fin n, reverse D.P D.pi (v k.succ) (v k.castSucc) := by ring
      _ = _ := by rw [D.reverse_balance]; rw [mul_right_comm, ih]

/-- Reading the word in reverse and using the reversed transition gives the same weight. -/
theorem blockWeight_reverse (n : ℕ) (w : Fin (n+1) → I) :
    blockWeight D.reversed n (w ∘ Fin.rev) = blockWeight D n w := by
  unfold blockWeight
  change D.pi (w (Fin.rev 0)) *
    (∏ k : Fin n, reverse D.P D.pi (w (Fin.rev k.castSucc)) (w (Fin.rev k.succ))) = _
  rw [Fin.rev_zero]
  simp only [Fin.rev_castSucc, Fin.rev_succ]
  have he := Equiv.prod_comp (Fin.revPerm (n := n))
    (fun k : Fin n => reverse D.P D.pi (w k.succ) (w k.castSucc))
  simp only [Fin.revPerm_apply] at he
  rw [he]
  exact D.reverse_product_balance n w

end Data
end Foundations.Entropy.Markov
