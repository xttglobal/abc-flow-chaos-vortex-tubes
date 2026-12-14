/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Statements

/-! # Uniqueness and injectivity of physical first returns -/

namespace ABCFlow

namespace IsFirstReturn

theorem time_unique {N : Set Torus} {x : Torus} {s t : ℝ}
    (hs : IsFirstReturn N x s) (ht : IsFirstReturn N x t) : s = t := by
  rcases lt_trichotomy s t with h | h | h
  · exact False.elim (ht.2.2 s ⟨hs.1, h⟩ hs.2.1)
  · exact h
  · exact False.elim (hs.2.2 t ⟨ht.1, h⟩ ht.2.1)

/-- Two first-return segments ending at the same point have the same
starting point and the same duration. The intermediate-time exclusion is
essential; this does not hold for arbitrarily selected later returns. -/
theorem previous_unique {N : Set Torus} {x y : Torus} {s t : ℝ}
    (hx : x ∈ N) (hy : y ∈ N)
    (hs : IsFirstReturn N x s) (ht : IsFirstReturn N y t)
    (he : torusFlow s x = torusFlow t y) : x = y ∧ s = t := by
  have hshift : torusFlow (t - s) y = x := by
    have h := congrArg (torusFlow (-s)) he
    simpa [← Flow.map_add, sub_eq_add_neg, add_comm] using h.symm
  have hshift' : torusFlow (s - t) x = y := by
    have h := congrArg (torusFlow (-t)) he
    simpa [← Flow.map_add, sub_eq_add_neg, add_comm] using h
  have hst : s = t := by
    rcases lt_trichotomy s t with h | h | h
    · have hz := ht.2.2 (t - s) (by constructor <;> linarith [hs.1])
      exact False.elim (hz (hshift.symm ▸ hx))
    · exact h
    · have hz := hs.2.2 (s - t) (by constructor <;> linarith [ht.1])
      exact False.elim (hz (hshift'.symm ▸ hy))
  refine ⟨?_, hst⟩
  simpa [hst] using hshift.symm

end IsFirstReturn

/-- Whenever a first-return time is proved on a subset of the section, the
resulting return map into the torus is injective. -/
theorem firstReturn_injective {N S : Set Torus} (hSN : S ⊆ N)
    (τ : S → ℝ) (hτ : ∀ x : S, IsFirstReturn N x (τ x)) :
    Function.Injective (fun x : S => torusFlow (τ x) x) := by
  intro x y h
  exact Subtype.ext ((hτ x).previous_unique (hSN x.property) (hSN y.property) (hτ y) h).1

end ABCFlow
