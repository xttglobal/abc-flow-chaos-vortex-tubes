/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Statements
import Mathlib.Tactic.Linarith

/-! Physical return-segment uniqueness without the symbolic cocycle stack. -/
set_option autoImplicit false
namespace ABCFlow.GenericReturnSegments
open Set

theorem segment_unique {N : Set Torus} {x y : Torus} {a b s t : ℝ}
    (hx : x ∈ N) (hy : y ∈ N)
    (ha : IsFirstReturn N x a) (hb : IsFirstReturn N y b)
    (hs : s ∈ Ico 0 a) (ht : t ∈ Ico 0 b)
    (he : torusFlow s x = torusFlow t y) : x = y ∧ s = t := by
  have hshift : torusFlow (t-s) y = x := by
    have h := congrArg (torusFlow (-s)) he
    simpa [← Flow.map_add,sub_eq_add_neg,add_comm] using h.symm
  have hshift' : torusFlow (s-t) x = y := by
    have h := congrArg (torusFlow (-t)) he
    simpa [← Flow.map_add,sub_eq_add_neg,add_comm] using h
  have hst : s=t := by
    rcases lt_trichotomy s t with h | h | h
    · exact False.elim (hb.2.2 (t-s) (by constructor <;> linarith [hs.1,ht.2])
        (hshift.symm ▸ hx))
    · exact h
    · exact False.elim (ha.2.2 (s-t) (by constructor <;> linarith [ht.1,hs.2])
        (hshift'.symm ▸ hy))
  exact ⟨by simpa [hst] using hshift.symm,hst⟩

theorem closed_segment_cases {N : Set Torus} {x y : Torus} {a b s t : ℝ}
    (hx : x ∈ N) (hy : y ∈ N)
    (ha : IsFirstReturn N x a) (hb : IsFirstReturn N y b)
    (hs : s ∈ Icc 0 a) (ht : t ∈ Icc 0 b)
    (he : torusFlow s x = torusFlow t y) :
    (x=y ∧ s=t) ∨
      (s=0 ∧ t=b ∧ x=torusFlow b y) ∨
      (s=a ∧ t=0 ∧ torusFlow a x=y) := by
  have hshift : torusFlow (t-s) y = x := by
    have h := congrArg (torusFlow (-s)) he
    simpa [← Flow.map_add,sub_eq_add_neg,add_comm] using h.symm
  have hshift' : torusFlow (s-t) x = y := by
    have h := congrArg (torusFlow (-t)) he
    simpa [← Flow.map_add,sub_eq_add_neg,add_comm] using h
  rcases lt_trichotomy s t with h | h | h
  · have hnot : ¬ t-s < b := fun hh =>
      hb.2.2 (t-s) ⟨sub_pos.mpr h,hh⟩ (hshift.symm ▸ hx)
    have hs0 : s=0 := by linarith [hs.1,ht.2]
    have htb : t=b := by linarith [hs.1,ht.2]
    exact Or.inr (Or.inl ⟨hs0,htb,by simpa [hs0,htb] using hshift.symm⟩)
  · exact Or.inl ⟨by simpa [h] using hshift.symm,h⟩
  · have hnot : ¬ s-t < a := fun hh =>
      ha.2.2 (s-t) ⟨sub_pos.mpr h,hh⟩ (hshift'.symm ▸ hy)
    have ht0 : t=0 := by linarith [ht.1,hs.2]
    have hsa : s=a := by linarith [ht.1,hs.2]
    exact Or.inr (Or.inr ⟨hsa,ht0,by simpa [hsa,ht0] using hshift'⟩)

end ABCFlow.GenericReturnSegments

