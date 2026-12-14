/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FunctionalShooting
import ABCFlow.AffineFrameBounds

set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Set

theorem coverFlow_functional_centered_crossing (x : Space) (ℓ : Space →L[ℝ] ℝ)
    (t₀ δ z m : ℝ) (hδ : 0 ≤ δ) (hm : 0 < m)
    (hcenter : |ℓ (coverFlow t₀ x)-z| ≤ m*δ)
    (hfield : ∀ r ∈ Icc (t₀-δ) (t₀+δ), m ≤ ℓ (field (coverFlow r x))) :
    ∃! t, t ∈ Icc (t₀-δ) (t₀+δ) ∧ ℓ (coverFlow t x) = z := by
  have h₀ : t₀ ∈ Icc (t₀-δ) (t₀+δ) := ⟨by linarith, by linarith⟩
  have hab : t₀-δ ≤ t₀+δ := by linarith
  have hl := coverFlow_functional_increase x ℓ hfield
    (left_mem_Icc.mpr hab) h₀ (by linarith : t₀-δ ≤ t₀)
  have hr := coverFlow_functional_increase x ℓ hfield
    h₀ (right_mem_Icc.mpr hab) (by linarith : t₀ ≤ t₀+δ)
  have hc := abs_le.mp hcenter
  apply coverFlow_functional_crossing x ℓ hab hm
  · nlinarith [hc.2]
  · nlinarith [hc.1]
  · exact hfield

def rationalRowBox (a : RationalVector) (X : JetChecker.Box) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun i => (RationalInterval.point (a i)).mul (X i))

theorem rationalRowBox_mem (a : RationalVector) {X : JetChecker.Box} {y : Space}
    (hy : ∀ i, y i ∈ X i) : rationalRow a y ∈ rationalRowBox a X := by
  simpa only [rationalRowBox, rationalRow_apply] using
    RationalInterval.sum_mem Finset.univ
      (fun i => (RationalInterval.point (a i)).mul (X i))
      (fun i => (a i : ℝ)*y i)
      (fun i _ => RationalInterval.mul_mem (RationalInterval.mem_point _) (hy i))

end ABCFlow
