/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Finite

/-! Endpoint marginalization over arbitrary finite enclosing intervals.

The consistency argument is a finite stationary Markov calculation;
it uses only sums and never divides by a word weight. -/
noncomputable section
open scoped BigOperators
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

/-- Restrict a finite word to an arbitrary consecutive subword. -/
def segment (a n N : ℕ) (h : a+n ≤ N) (w : Fin (N+1) → I) : Fin (n+1) → I :=
  fun k => w ⟨a+k.val, by omega⟩

namespace Data
variable (D : Data I)

/-- Every consecutive subword of a stationary finite block has its own block law. -/
theorem blockLaw_map_segment (N a n : ℕ) (h : a+n ≤ N) :
    (D.blockLaw N).map (segment a n N h) = D.blockLaw n := by
  induction N generalizing a n with
  | zero =>
    have ha : a = 0 := by omega
    have hn : n = 0 := by omega
    subst a; subst n
    have he : segment (I := I) 0 0 0 h = id := by
      ext w k
      apply congrArg w
      apply Fin.ext
      simp [segment]
    rw [he, FiniteLaw.map_id]
  | succ N ih =>
    cases a with
    | zero =>
      by_cases hn : n = N+1
      · subst n
        have he : segment (I := I) 0 (N+1) (N+1) h = id := by ext w k; simp [segment]
        rw [he, FiniteLaw.map_id]
      · have hn' : n ≤ N := by omega
        have he : segment (I := I) 0 n (N+1) h =
            segment 0 n N (by omega) ∘ Fin.init := by ext w k; rfl
        rw [he, ← FiniteLaw.map_comp, D.blockLaw_map_init]
        exact ih 0 n (by omega)
    | succ a =>
      have ha : a+n ≤ N := by omega
      have he : segment (I := I) (a+1) n (N+1) h =
          segment a n N ha ∘ Fin.tail := by
        ext w k
        apply congrArg w
        apply Fin.ext
        simp [segment, Fin.tail]
        omega
      rw [he, ← FiniteLaw.map_comp, D.blockLaw_map_tail]
      exact ih a n ha

/-- Summing every extension in any larger consecutive interval recovers the smaller weight. -/
theorem sum_extensions (N a n : ℕ) (h : a+n ≤ N) (v : Fin (n+1) → I) :
    ∑ w, (if segment a n N h w = v then blockWeight D N w else 0) =
      blockWeight D n v := by
  have he := congrArg (fun p : FiniteLaw (Fin (n+1) → I) => p.mass v)
    (D.blockLaw_map_segment N a n h)
  simpa only [mass_map_univ, D.blockLaw_mass] using he

end Data
end Foundations.Entropy.Markov
