/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialBandIntegral
import ABCFlow.RadialAngularArea

/-! Exact geometric band area, null radial graphs, and open-gap area. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set MeasureTheory
open scoped ENNReal

theorem closed_band_volume {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) (ho : ∀ u, ρ u ≤ σ u) :
    volume (closedBand ρ σ) = ENNReal.ofReal
      (RotationAverage.radialArea (2 * Real.pi) (fun θ => σ (Circle.exp θ)) -
        RotationAverage.radialArea (2 * Real.pi) (fun θ => ρ (Circle.exp θ))) := by
  rw [closed_band_volume_integral hρ hσ hp hq ho,
    angular_lintegral_area_difference hρ hσ (fun u => (hp u).le) ho]

theorem graph_volume_zero {ρ : Circle → ℝ}
    (hρ : Continuous ρ) (hp : ∀ u, 0 < ρ u) : volume (graph ρ) = 0 := by
  rw [← closed_band_self hp, closed_band_volume hρ hρ hp hp (fun _ => le_rfl)]
  simp only [sub_self, ENNReal.ofReal_zero]

def openGap (ρ σ : Circle → ℝ) : Set ℂ :=
  {z | 1 < gauge ρ z ∧ gauge σ z < 1}

theorem open_gap_open {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) : IsOpen (openGap ρ σ) :=
  (isOpen_lt continuous_const (gauge_continuous hρ hp)).inter
    (isOpen_lt (gauge_continuous hσ hq) continuous_const)

theorem open_gap_eq_sdiff {ρ σ : Circle → ℝ}
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) :
    openGap ρ σ = closedBand ρ σ \ (graph ρ ∪ graph σ) := by
  rw [graph_eq_level hp, graph_eq_level hq]
  ext z
  change (1 < gauge ρ z ∧ gauge σ z < 1) ↔
    ((1 ≤ gauge ρ z ∧ gauge σ z ≤ 1) ∧ ¬(gauge ρ z = 1 ∨ gauge σ z = 1))
  constructor
  · intro h
    exact ⟨⟨h.1.le, h.2.le⟩, fun he => he.elim h.1.ne' h.2.ne⟩
  · rintro ⟨h, hn⟩
    exact ⟨lt_of_le_of_ne h.1 (fun he => hn (Or.inl he.symm)),
      lt_of_le_of_ne h.2 (fun he => hn (Or.inr he))⟩

theorem open_gap_volume {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) (ho : ∀ u, ρ u ≤ σ u) :
    volume (openGap ρ σ) = ENNReal.ofReal
      (RotationAverage.radialArea (2 * Real.pi) (fun θ => σ (Circle.exp θ)) -
        RotationAverage.radialArea (2 * Real.pi) (fun θ => ρ (Circle.exp θ))) := by
  rw [open_gap_eq_sdiff hp hq,
    measure_sdiff_null (measure_union_null (graph_volume_zero hρ hp) (graph_volume_zero hσ hq))]
  exact closed_band_volume hρ hσ hp hq ho

end ABCFlow.RadialGeometry

