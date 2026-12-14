/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NearIdentityAccumulatedChart

/-! Physical polar chart identities need only hold at real points. The actual
accumulated change preserves reality before invoking the previous chart. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NearIdentity
open Moser RealPair

theorem accumulated_real_chart {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {S : ℕ → Set (ℂ × ℂ)} {K : ℂ → ℂ}
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (hreal : ∀ n, ∀ p∈S (n+1), imagPart p=0 → imagPart (H n p)=0)
    (hstart : ∀ p∈S 0, imagPart p=0 → polarReal (M 0 p)=K (polarReal p))
    (hconj : ∀ n, ∀ p∈S (n+1), imagPart p=0 →
      perturb (H n) (M (n+1) p)=M n (perturb (H n) p))
    (n : ℕ) {p : ℂ × ℂ} (hp : p∈S n) (hpr : imagPart p=0) :
    polarReal (perturb (accumulated H n) (M n p))=
      K (polarReal (perturb (accumulated H n) p)) := by
  induction n generalizing p with
  | zero => simpa only [accumulated,perturb,add_zero] using hstart p hp hpr
  | succ n ih =>
    rw [accumulated,perturb_compose,perturb_compose,hconj n p hp hpr]
    exact ih (hmap n hp) (perturb_real hpr (hreal n p hp hpr))

theorem accumulated_real_chart_zero {H M : ℕ → (ℂ × ℂ) → ℂ × ℂ}
    {S : ℕ → Set (ℂ × ℂ)} {K : ℂ → ℂ} {y : ℝ}
    (hmap : ∀ n, Set.MapsTo (perturb (H n)) (S (n+1)) (S n))
    (hreal : ∀ n, ∀ p∈S (n+1), imagPart p=0 → imagPart (H n p)=0)
    (hinj : ∀ n, Set.InjOn (perturb (H n)) (S (n+1)))
    (hper : ∀ n, ∀ k : ℤ, ∀ p∈S (n+1), H n (translate ((k : ℝ)*(2*Real.pi)) p)=H n p)
    (hstart : ∀ p∈S 0, imagPart p=0 → polarReal (M 0 p)=K (polarReal p))
    (hconj : ∀ n, ∀ p∈S (n+1), imagPart p=0 →
      perturb (H n) (M (n+1) p)=M n (perturb (H n) p))
    (n : ℕ)
    (hD : ∀ k : ℤ, Set.MapsTo (translate ((k : ℝ)*(2*Real.pi))) (S n) (S n))
    (hpos : ∀ p∈S n, imagPart p=0 → 0<(perturb (accumulated H n) p).2.re)
    (hcurve : ∀ x : ℝ, ((x : ℂ),(y : ℂ))∈S n)
    (hM : ∀ x : ℝ, M n ((x : ℂ),(y : ℂ))∈S n)
    (hMr : ∀ x : ℝ, imagPart (M n ((x : ℂ),(y : ℂ)))=0)
    (hinter : (Set.range (fun x : ℝ => polarReal (perturb (accumulated H n) ((x : ℂ),(y : ℂ)))) ∩
      K '' Set.range (fun x : ℝ => polarReal (perturb (accumulated H n) ((x : ℂ),(y : ℂ))))).Nonempty) :
    ∃ x : ℝ, radialResidual (M n) ((x : ℂ),(y : ℂ))=0 := by
  apply chart_intersection_zero (accumulated_injOn hinj hmap n) hD _ _ hcurve hM hMr _ hinter
  · intro k p hp
    exact perturb_deck (accumulated_deck (fun j => hper j k) hmap n hp)
  · intro p hp hpr
    exact ⟨perturb_real hpr (accumulated_real hreal hmap n hp hpr),hpos p hp hpr⟩
  · intro x
    exact accumulated_real_chart hmap hreal hstart hconj n (hcurve x) (real_point x y)

end ABCFlow.NearIdentity

