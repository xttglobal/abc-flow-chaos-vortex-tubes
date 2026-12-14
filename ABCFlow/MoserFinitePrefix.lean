/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentityPrefixGeometry

/-! A finite history of actual changes and conjugacies. Only indices already
constructed are constrained. Appending preserves every earlier map exactly. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open NearIdentity RealPair

structure GeometryPrefix (C D : ℕ → Set (ℂ × ℂ)) (κ : ℕ → ℝ≥0)
    (Bu Bv : ℕ → ℝ) (K : ℂ → ℂ) (n : ℕ) where
  H : ℕ → (ℂ × ℂ) → ℂ × ℂ
  M : ℕ → (ℂ × ℂ) → ℂ × ℂ
  sub : ∀ j≤n, D j⊆C j
  mapC : ∀ j<n, Set.MapsTo (perturb (H j)) (C (j+1)) (C j)
  mapD : ∀ j<n, Set.MapsTo (perturb (H j)) (D (j+1)) (D j)
  real : ∀ j<n, ∀ p∈C (j+1), imagPart p=0 → imagPart (H j p)=0
  inj : ∀ j<n, Set.InjOn (perturb (H j)) (C (j+1))
  deck : ∀ j<n, ∀ k : ℤ, ∀ p∈C (j+1), H j (translate ((k : ℝ)*(2*Real.pi)) p)=H j p
  lip : ∀ j<n, LipschitzOnWith (κ j) (H j) (C (j+1))
  bounds : ∀ j<n, ∀ p∈C (j+1), ‖(H j p).1‖≤Bu j ∧ ‖(H j p).2‖≤Bv j
  regularity : ∀ j<n, ContDiffOn ℂ 1 (H j) (C (j+1))
  chart : ∀ p∈D 0, imagPart p=0 → polarReal (M 0 p)=K (polarReal p)
  conjugacy : ∀ j<n, ∀ p∈D (j+1), imagPart p=0 →
    perturb (H j) (M (j+1) p)=M j (perturb (H j) p)

theorem GeometryPrefix.append {C D : ℕ → Set (ℂ × ℂ)} {κ : ℕ → ℝ≥0}
    {Bu Bv : ℕ → ℝ} {K : ℂ → ℂ} {n : ℕ}
    (P : GeometryPrefix C D κ Bu Bv K n) (H N : (ℂ × ℂ) → ℂ × ℂ)
    (hsub : D (n+1)⊆C (n+1))
    (hmapC : Set.MapsTo (perturb H) (C (n+1)) (C n))
    (hmapD : Set.MapsTo (perturb H) (D (n+1)) (D n))
    (hreal : ∀ p∈C (n+1), imagPart p=0 → imagPart (H p)=0)
    (hinj : Set.InjOn (perturb H) (C (n+1)))
    (hdeck : ∀ k : ℤ, ∀ p∈C (n+1), H (translate ((k : ℝ)*(2*Real.pi)) p)=H p)
    (hlip : LipschitzOnWith (κ n) H (C (n+1)))
    (hb : ∀ p∈C (n+1), ‖(H p).1‖≤Bu n ∧ ‖(H p).2‖≤Bv n)
    (hreg : ContDiffOn ℂ 1 H (C (n+1)))
    (hconj : ∀ p∈D (n+1), imagPart p=0 → perturb H (N p)=P.M n (perturb H p)) :
    ∃ P' : GeometryPrefix C D κ Bu Bv K (n+1),
      (∀ j<n, P'.H j=P.H j) ∧ (∀ j≤n, P'.M j=P.M j) ∧ P'.H n=H ∧ P'.M (n+1)=N := by
  let H' := Function.update P.H n H
  let M' := Function.update P.M (n+1) N
  have hHnew : H' n=H := Function.update_self _ _ _
  have hMnew : M' (n+1)=N := Function.update_self _ _ _
  have hHold j (hj : j<n) : H' j=P.H j := Function.update_of_ne (Nat.ne_of_lt hj) _ _
  have hMold j (hj : j≤n) : M' j=P.M j := Function.update_of_ne (Nat.ne_of_lt (Nat.lt_succ_of_le hj)) _ _
  refine ⟨{
    H := H'
    M := M'
    sub := ?_
    mapC := ?_
    mapD := ?_
    real := ?_
    inj := ?_
    deck := ?_
    lip := ?_
    bounds := ?_
    regularity := ?_
    chart := ?_
    conjugacy := ?_
  },hHold,hMold,hHnew,hMnew⟩
  · intro j hj
    rcases lt_or_eq_of_le hj with hj | rfl
    · exact P.sub j (Nat.le_of_lt_succ hj)
    · exact hsub
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.mapC j hj
    · rw [hHnew]; exact hmapC
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.mapD j hj
    · rw [hHnew]; exact hmapD
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.real j hj
    · rw [hHnew]; exact hreal
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.inj j hj
    · rw [hHnew]; exact hinj
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.deck j hj
    · rw [hHnew]; exact hdeck
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.lip j hj
    · rw [hHnew]; exact hlip
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.bounds j hj
    · rw [hHnew]; exact hb
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj]; exact P.regularity j hj
    · rw [hHnew]; exact hreg
  · rw [hMold 0 (Nat.zero_le n)]; exact P.chart
  · intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · rw [hHold j hj,hMold (j+1) (Nat.succ_le_of_lt hj),hMold j hj.le]
      exact P.conjugacy j hj
    · rw [hHnew,hMnew,hMold _ le_rfl]; exact hconj

end ABCFlow.Moser

