/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Factors

/-! Actual integer iterates and finite symmetric orbit windows; Walters,
Chapter 4, finite generators for invertible transformations. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Integer iteration uses the actual inverse equivalence at negative times. -/
def iterateZ (T : X ≃ᵐ X) (k : ℤ) : X → X := (T.toEquiv ^ k : Equiv.Perm X)

@[simp] theorem iterateZ_nat (T : X ≃ᵐ X) (n : ℕ) : iterateZ T n = (T : X → X)^[n] := by
  simp [iterateZ, zpow_natCast, Equiv.Perm.coe_pow]

@[simp] theorem iterateZ_neg_nat (T : X ≃ᵐ X) (n : ℕ) :
    iterateZ T (- (n : ℤ)) = (T.symm : X → X)^[n] := by
  simp [iterateZ, zpow_neg, zpow_natCast, ← inv_pow, Equiv.Perm.coe_pow, Equiv.Perm.inv_def]

@[simp] theorem iterateZ_zero (T : X ≃ᵐ X) : iterateZ T 0 = id := by
  simpa using iterateZ_nat T 0

theorem iterateZ_add (T : X ≃ᵐ X) (a b : ℤ) (x : X) :
    iterateZ T (a+b) x = iterateZ T a (iterateZ T b x) := by
  simp [iterateZ, zpow_add, Equiv.Perm.mul_apply]

theorem measurable_iterateZ (T : X ≃ᵐ X) (k : ℤ) : Measurable (iterateZ T k) := by
  cases k with
  | ofNat n => simpa using T.measurable.iterate n
  | negSucc n =>
      have he : Int.negSucc n = -((n+1 : ℕ) : ℤ) := by omega
      rw [he, iterateZ_neg_nat]
      exact T.symm.measurable.iterate (n+1)

theorem iterateZ_measurePreserving (T : X ≃ᵐ X) (μ : Measure X)
    (hT : MeasurePreserving T μ μ) (k : ℤ) : MeasurePreserving (iterateZ T k) μ μ := by
  cases k with
  | ofNat n => simpa using hT.iterate n
  | negSucc n =>
      have he : Int.negSucc n = -((n+1 : ℕ) : ℤ) := by omega
      rw [he, iterateZ_neg_nat]
      exact (MeasurePreserving.symm T hT).iterate (n+1)

/-- A window of radius m observes every time from -m through m. -/
def window (T : X ≃ᵐ X) (ξ : X → J) (m : ℕ) (x : X) (i : Fin (2*m+1)) : J :=
  ξ (iterateZ T ((i.val : ℤ) - m) x)

theorem measurable_window (T : X ≃ᵐ X) (ξ : X → J) (hξ : Measurable ξ) (m : ℕ) :
    Measurable (window T ξ m) :=
  measurable_pi_lambda _ (fun i => hξ.comp (measurable_iterateZ T _))

/-- Restrict a larger window to a smaller centered window. -/
def restrictWindow (m n : ℕ) (h : m ≤ n) (w : Fin (2*n+1) → J) : Fin (2*m+1) → J :=
  fun i => w ⟨i.val + n - m, by omega⟩

theorem restrictWindow_window (T : X ≃ᵐ X) (ξ : X → J) (m n : ℕ) (h : m ≤ n) :
    restrictWindow m n h ∘ window T ξ n = window T ξ m := by
  funext x i
  dsimp only [restrictWindow, window, Function.comp_def]
  congr 2
  omega

/-- The middle coordinate recovers the original observable. -/
theorem window_middle (T : X ≃ᵐ X) (ξ : X → J) (m : ℕ) :
    (fun w : Fin (2*m+1) → J => w ⟨m, by omega⟩) ∘ window T ξ m = ξ := by
  funext x
  simp [window, Function.comp_def]

/-- A window is an actual forward name starting at time -m. -/
theorem window_eq_name (T : X ≃ᵐ X) (ξ : X → J) (m : ℕ) :
    window T ξ m = name T ξ (2*m+1) ∘ iterateZ T (-(m : ℤ)) := by
  funext x i
  change ξ (iterateZ T ((i.val : ℤ)-m) x) = ξ ((T^[i.val]) (iterateZ T (-(m : ℤ)) x))
  rw [sub_eq_add_neg, iterateZ_add, iterateZ_nat]

end Foundations.Entropy.Metric
