/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialBandArea

/-! Gauge-free membership at every point, with no polar seam or nonzero-point restriction. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set

theorem closed_band_mem_iff {ρ σ : Circle → ℝ}
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) (z : ℂ) :
    z ∈ closedBand ρ σ ↔ ρ (direction z) ≤ ‖z‖ ∧ ‖z‖ ≤ σ (direction z) := by
  change (1 ≤ ‖z‖ / ρ (direction z) ∧ ‖z‖ / σ (direction z) ≤ 1) ↔ _
  rw [le_div_iff₀ (hp _), div_le_iff₀ (hq _), one_mul, one_mul]

theorem open_gap_mem_iff {ρ σ : Circle → ℝ}
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) (z : ℂ) :
    z ∈ openGap ρ σ ↔ ρ (direction z) < ‖z‖ ∧ ‖z‖ < σ (direction z) := by
  change (1 < ‖z‖ / ρ (direction z) ∧ ‖z‖ / σ (direction z) < 1) ↔ _
  rw [lt_div_iff₀ (hp _), div_lt_iff₀ (hq _), one_mul, one_mul]

theorem graph_mem_iff {ρ : Circle → ℝ} (hp : ∀ u, 0 < ρ u) (z : ℂ) :
    z ∈ graph ρ ↔ ‖z‖ = ρ (direction z) := by
  rw [← closed_band_self hp, closed_band_mem_iff hp hp]
  exact ⟨fun h => le_antisymm h.2 h.1, fun h => ⟨h.ge, h.le⟩⟩

end ABCFlow.RadialGeometry

