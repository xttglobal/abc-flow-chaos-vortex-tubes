/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentityComposition
import ABCFlow.MoserRealMaps

/-! Reality, integer deck and component budgets for actual accumulated changes.
Every old-map evaluation retains the new-to-old source inclusion. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.NearIdentity
open RealPair Moser

theorem compose_component_bounds {K H : (ℂ × ℂ) → ℂ × ℂ}
    {S T : Set (ℂ × ℂ)} {Hu Hv Ku Kv : ℝ}
    (hH : ∀ p∈S, ‖(H p).1‖≤Hu ∧ ‖(H p).2‖≤Hv)
    (hK : ∀ p∈T, ‖(K p).1‖≤Ku ∧ ‖(K p).2‖≤Kv)
    (hmap : Set.MapsTo (perturb H) S T) {p : ℂ × ℂ} (hp : p∈S) :
    ‖(composeDisplacement K H p).1‖≤Hu+Ku ∧
    ‖(composeDisplacement K H p).2‖≤Hv+Kv :=
  ⟨(norm_add_le _ _).trans (add_le_add (hH p hp).1 (hK _ (hmap hp)).1),
   (norm_add_le _ _).trans (add_le_add (hH p hp).2 (hK _ (hmap hp)).2)⟩

theorem perturb_real {H : (ℂ × ℂ) → ℂ × ℂ} {p : ℂ × ℂ}
    (hp : imagPart p=0) (hH : imagPart (H p)=0) : imagPart (perturb H p)=0 := by
  rw [perturb,imag_add,hp,hH,zero_add]

theorem compose_real {K H : (ℂ × ℂ) → ℂ × ℂ} {S T : Set (ℂ × ℂ)}
    (hH : ∀ p∈S, imagPart p=0 → imagPart (H p)=0)
    (hK : ∀ p∈T, imagPart p=0 → imagPart (K p)=0)
    (hmap : Set.MapsTo (perturb H) S T) {p : ℂ × ℂ}
    (hp : p∈S) (hpr : imagPart p=0) : imagPart (composeDisplacement K H p)=0 := by
  rw [composeDisplacement,imag_add,hH p hp hpr,
    hK _ (hmap hp) (perturb_real hpr (hH p hp hpr)),zero_add]

theorem perturb_deck {H : (ℂ × ℂ) → ℂ × ℂ} {τ : ℝ} {p : ℂ × ℂ}
    (hH : H (translate τ p)=H p) : perturb H (translate τ p)=translate τ (perturb H p) := by
  simp only [perturb,hH]
  apply Prod.ext
  · change (p.1+(τ : ℂ))+(H p).1=(p.1+(H p).1)+(τ : ℂ)
    abel
  · rfl

theorem compose_deck {K H : (ℂ × ℂ) → ℂ × ℂ} {S T : Set (ℂ × ℂ)} {τ : ℝ}
    (hH : ∀ p∈S, H (translate τ p)=H p)
    (hK : ∀ p∈T, K (translate τ p)=K p)
    (hmap : Set.MapsTo (perturb H) S T) {p : ℂ × ℂ} (hp : p∈S) :
    composeDisplacement K H (translate τ p)=composeDisplacement K H p := by
  rw [composeDisplacement,composeDisplacement,hH p hp,perturb_deck (hH p hp),hK _ (hmap hp)]

theorem compose_injOn {K H : (ℂ × ℂ) → ℂ × ℂ} {S T : Set (ℂ × ℂ)}
    (hH : Set.InjOn (perturb H) S) (hK : Set.InjOn (perturb K) T)
    (hmap : Set.MapsTo (perturb H) S T) : Set.InjOn (perturb (composeDisplacement K H)) S := by
  intro p hp q hq he
  rw [perturb_compose,perturb_compose] at he
  exact hH hp hq (hK (hmap hp) (hmap hq) he)

theorem compose_contDiffOn {K H : (ℂ × ℂ) → ℂ × ℂ} {S T : Set (ℂ × ℂ)}
    (hH : ContDiffOn ℂ 1 H S) (hK : ContDiffOn ℂ 1 K T)
    (hmap : Set.MapsTo (perturb H) S T) : ContDiffOn ℂ 1 (composeDisplacement K H) S :=
  hH.add (hK.comp (contDiffOn_id.add hH) hmap)

theorem accumulated_real {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)}
    (hH : ∀ n, ∀ p∈S (n+1), imagPart p=0 → imagPart (H n p)=0)
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (n : ℕ) {p : ℂ × ℂ} (hp : p∈S n) (hpr : imagPart p=0) :
    imagPart (accumulated H n p)=0 := by
  induction n generalizing p with
  | zero => simp [accumulated,imagPart,RealPair.realPart]
  | succ n ih => exact compose_real (hH n) (fun p hp hpr => ih hp hpr) (hmap n) hp hpr

theorem accumulated_deck {H : ℕ → (ℂ × ℂ) → ℂ × ℂ} {S : ℕ → Set (ℂ × ℂ)} {τ : ℝ}
    (hH : ∀ n, ∀ p∈S (n+1), H n (translate τ p)=H n p)
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (n : ℕ) {p : ℂ × ℂ} (hp : p∈S n) :
    accumulated H n (translate τ p)=accumulated H n p := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih => exact compose_deck (hH n) (fun p hp => ih hp) (hmap n) hp

theorem accumulated_component_bounds {H : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {S : ℕ → Set (ℂ × ℂ)} {Bu Bv : ℕ → ℝ}
    (hH : ∀ n, ∀ p∈S (n+1), ‖(H n p).1‖≤Bu n ∧ ‖(H n p).2‖≤Bv n)
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (n : ℕ) {p : ℂ × ℂ} (hp : p∈S n) :
    ‖(accumulated H n p).1‖≤∑ i∈Finset.range n, Bu i ∧
    ‖(accumulated H n p).2‖≤∑ i∈Finset.range n, Bv i := by
  induction n generalizing p with
  | zero => simp [accumulated]
  | succ n ih =>
    have hh := compose_component_bounds (hH n) (fun p hp => ih hp) (hmap n) hp
    simpa only [accumulated,Finset.sum_range_succ,add_comm] using hh

end ABCFlow.NearIdentity

