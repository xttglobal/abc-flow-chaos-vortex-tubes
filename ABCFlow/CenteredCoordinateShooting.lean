/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoordinateShooting

set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Set

theorem coverFlow_coordinate_centered_crossing (x : Space) (i : Fin 3)
    (t₀ δ m : ℝ) (hδ : 0 ≤ δ) (hm : 0 < m)
    (hcenter : |coverFlow t₀ x i| ≤ m*δ)
    (hfield : ∀ r ∈ Icc (t₀-δ) (t₀+δ), m ≤ field (coverFlow r x) i) :
    ∃! t, t ∈ Icc (t₀-δ) (t₀+δ) ∧ coverFlow t x i = 0 := by
  have h₀ : t₀ ∈ Icc (t₀-δ) (t₀+δ) := ⟨by linarith, by linarith⟩
  have hab : t₀-δ ≤ t₀+δ := by linarith
  have hl := coverFlow_coordinate_increase x i hfield
    (left_mem_Icc.mpr hab) h₀ (by linarith : t₀-δ ≤ t₀)
  have hr := coverFlow_coordinate_increase x i hfield
    h₀ (right_mem_Icc.mpr hab) (by linarith : t₀ ≤ t₀+δ)
  have hc := abs_le.mp hcenter
  apply coverFlow_coordinate_crossing x i hab hm
  · nlinarith [hc.2]
  · nlinarith [hc.1]
  · exact hfield

end ABCFlow
