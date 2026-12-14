/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicSectionWords
import ABCFlow.EntropyConstants
import Mathlib.Data.List.Chain
import Mathlib.Data.Finset.Card

/-! Exact based loops in the certified graph: freely concatenate the one-edge
loop and the eight-edge loop. The finite-set recurrence retains actual edge
lists, so its cardinality can be passed to physical orbit realization. -/
set_option autoImplicit false
namespace ABCFlow.RenewalLoopWords
open Finset Fin.NatCast

def long : List (Fin 9) := [1,2,3,4,5,6,7,8]

def walks (n : ℕ) : Finset (List (Fin 9)) :=
  if h0 : n = 0 then {[]} else
    (walks (n - 1)).image (fun w => 0 :: w) ∪
      if h8 : 8 ≤ n then (walks (n - 8)).image (fun w => long ++ w) else ∅
termination_by n

theorem walks_zero : walks 0 = {[]} := by rw [walks]; simp

theorem walks_pos (n : ℕ) (h : 0 < n) : walks n =
    (walks (n - 1)).image (fun w => 0 :: w) ∪
      if 8 ≤ n then (walks (n - 8)).image (fun w => long ++ w) else ∅ := by
  rw [walks]; simp [Nat.ne_of_gt h]

def Walk : Fin 8 → List (Fin 9) → Fin 8 → Prop
  | a, [], b => a = b
  | a, e :: es, b => Geometry.source e = a ∧ Walk (Geometry.target e) es b

theorem Walk.append {a b c : Fin 8} {u v : List (Fin 9)}
    (hu : Walk a u b) (hv : Walk b v c) : Walk a (u ++ v) c := by
  induction u generalizing a with
  | nil => simpa [Walk] using (show a = b from hu) ▸ hv
  | cons e es ih => exact ⟨hu.1, ih hu.2⟩

theorem long_walk : Walk 0 long 0 := by
  simp only [Walk, long]
  decide

theorem mem_walks {n : ℕ} {w : List (Fin 9)} (h : w ∈ walks n) :
    w.length = n ∧ Walk 0 w 0 := by
  induction n using Nat.strong_induction_on generalizing w with
  | h n ih =>
    by_cases h0 : n = 0
    · subst n
      have hw : w = [] := by simpa [walks_zero] using h
      subst w
      exact ⟨rfl, rfl⟩
    rw [walks_pos n (by omega)] at h
    rcases Finset.mem_union.mp h with hs | hl
    · obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hs
      obtain ⟨hlen, hwalk⟩ := ih (n - 1) (by omega) hv
      exact ⟨by simp only [List.length_cons, hlen]; omega, ⟨by decide, hwalk⟩⟩
    · split_ifs at hl with hn
      · obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hl
        obtain ⟨hlen, hwalk⟩ := ih (n - 8) (by omega) hv
        refine ⟨?_, long_walk.append hwalk⟩
        simp only [List.length_append, long, List.length_cons, List.length_nil, hlen]
        omega
      · simp at hl

theorem prefix_disjoint (U V : Finset (List (Fin 9))) :
    Disjoint (U.image (fun w => 0 :: w)) (V.image (fun w => long ++ w)) := by
  apply Finset.disjoint_left.mpr
  intro w hw hv
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hw
  obtain ⟨v, hv, he⟩ := Finset.mem_image.mp hv
  norm_num [long] at he

theorem card_walks_small {n : ℕ} (hn : n < 8) : (walks n).card = 1 := by
  induction n with
  | zero => simp [walks_zero]
  | succ n ih =>
    rw [walks_pos (n + 1) (by omega)]
    simp only [show ¬8 ≤ n + 1 by omega, ↓reduceIte, union_empty]
    rw [Finset.card_image_of_injective _ (fun _ _ h => List.cons.inj h |>.2)]
    simpa using ih (by omega)

theorem card_walks_recurrence {n : ℕ} (hn : 8 ≤ n) :
    (walks n).card = (walks (n - 1)).card + (walks (n - 8)).card := by
  rw [walks_pos n (by omega), if_pos hn, Finset.card_union_of_disjoint (prefix_disjoint _ _)]
  rw [Finset.card_image_of_injective _ (fun _ _ h => List.cons.inj h |>.2),
    Finset.card_image_of_injective _ (fun _ _ h => List.append_cancel_left h)]

theorem card_walks_lower (n : ℕ) :
    EntropyConstants.root ^ n ≤ (walks n).card * EntropyConstants.root ^ 7 := by
  have hr := EntropyConstants.root_gt_one
  have hr0 : 0 ≤ EntropyConstants.root := by linarith
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 8
    · rw [card_walks_small hn]
      simpa using pow_le_pow_right₀ hr.le (show n ≤ 7 by omega)
    · have h8 : 8 ≤ n := by omega
      have h1 := ih (n - 1) (by omega)
      have h2 := ih (n - 8) (by omega)
      have he : EntropyConstants.root ^ n =
          EntropyConstants.root ^ (n - 1) + EntropyConstants.root ^ (n - 8) := by
        calc
          _ = EntropyConstants.root ^ (n - 8) * EntropyConstants.root ^ 8 := by
            rw [← pow_add, Nat.sub_add_cancel h8]
          _ = EntropyConstants.root ^ (n - 8) * (EntropyConstants.root ^ 7 + 1) := by
            rw [EntropyConstants.root_equation]
          _ = _ := by rw [mul_add, ← pow_add]; congr 1 <;> simp [show n - 8 + 7 = n - 1 by omega]
      rw [he, card_walks_recurrence h8, Nat.cast_add, add_mul]
      exact add_le_add h1 h2

theorem Walk.first {a b : Fin 8} {w : List (Fin 9)} (h : Walk a w b)
    (hn : 0 < w.length) : Geometry.source w[0] = a := by
  cases w with
  | nil => simp at hn
  | cons e es => exact h.1

theorem Walk.last {a b : Fin 8} {w : List (Fin 9)} (h : Walk a w b)
    (k : ℕ) (hk : k < w.length) (he : k + 1 = w.length) :
    Geometry.target w[k] = b := by
  induction w generalizing a k with
  | nil => simp at hk
  | cons e es ih =>
    cases k with
    | zero =>
      have hem : es = [] := List.length_eq_zero_iff.mp (by simp only [List.length_cons] at he; omega)
      subst es
      exact h.2
    | succ k =>
      exact ih h.2 k (by simpa using hk) (by simpa using he)

theorem Walk.next {a b : Fin 8} {w : List (Fin 9)} (h : Walk a w b)
    (k : ℕ) (hk : k + 1 < w.length) :
    Geometry.target w[k] = Geometry.source w[k + 1] := by
  induction w generalizing a k with
  | nil => simp at hk
  | cons e es ih =>
    cases k with
    | zero =>
      cases es with
      | nil => simp at hk
      | cons f fs => exact h.2.1.symm
    | succ k => exact ih h.2 k (by simpa using hk)

def edgeWord (n : ℕ) (w : List (Fin 9)) (hlen : w.length = n) : Fin n → Fin 9 :=
  fun j => w[j.val]'(by simpa only [hlen] using j.isLt)

theorem edgeWord_closed {n : ℕ} [NeZero n] {w : List (Fin 9)}
    (hlen : w.length = n) (hwalk : Walk 0 w 0) : ClosedLegWord (edgeWord n w hlen) := by
  intro j
  have hj : j.val < w.length := by simpa only [hlen] using j.isLt
  have hn : 0 < w.length := by rw [hlen]; exact NeZero.pos n
  have hnext : (j + 1).val = (j.val + 1) % n := by simp [Fin.add_def]
  change Geometry.target w[j.val] = Geometry.source w[(j + 1).val]
  by_cases hlast : j.val + 1 = n
  · have hv : (j + 1).val = 0 := by rw [hnext, hlast, Nat.mod_self]
    simp only [hv]
    rw [hwalk.last j.val hj (by omega), hwalk.first hn]
  · have hv : (j + 1).val = j.val + 1 := by
      rw [hnext, Nat.mod_eq_of_lt (by omega)]
    simp only [hv]
    exact hwalk.next j.val (by omega)

theorem edgeWord_injective {n : ℕ} {u v : List (Fin 9)}
    (hu : u.length = n) (hv : v.length = n)
    (he : edgeWord n u hu = edgeWord n v hv) : u = v := by
  apply List.ext_getElem (hu.trans hv.symm)
  intro k hk hk'
  exact congrFun he ⟨k, by omega⟩

end ABCFlow.RenewalLoopWords
