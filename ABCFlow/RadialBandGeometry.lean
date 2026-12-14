/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialDiskSeparation
import Mathlib.Analysis.SpecialFunctions.PolarCoord

/-! Closed radial bands and their exact positive-radius polar sections. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set

def closedBand (ρ σ : Circle → ℝ) : Set ℂ :=
  {z | 1 ≤ gauge ρ z ∧ gauge σ z ≤ 1}

theorem closed_band_closed {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) :
    IsClosed (closedBand ρ σ) :=
  (isClosed_le continuous_const (gauge_continuous hρ hp)).inter
    (isClosed_le (gauge_continuous hσ hq) continuous_const)

theorem closed_band_measurable {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) :
    MeasurableSet (closedBand ρ σ) := (closed_band_closed hρ hσ hp hq).measurableSet

theorem closed_band_compact {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) :
    IsCompact (closedBand ρ σ) := by
  apply (disk_closure_compact hσ hq).of_isClosed_subset
    (closed_band_closed hρ hσ hp hq)
  intro z hz
  rw [disk_closure hσ hq]
  exact hz.2

theorem polar_symm_circle (r θ : ℝ) :
    Complex.polarCoord.symm (r, θ) = r • (Circle.exp θ : ℂ) := by
  simp only [Complex.polarCoord_symm_apply, Circle.coe_exp, Complex.exp_mul_I,
    Complex.real_smul, Complex.ofReal_cos, Complex.ofReal_sin]

theorem gauge_polar {ρ : Circle → ℝ} {r : ℝ} (hr : 0 < r) (θ : ℝ) :
    gauge ρ (Complex.polarCoord.symm (r, θ)) = r / ρ (Circle.exp θ) := by
  rw [polar_symm_circle, gauge, direction_pos_smul hr, direction_circle,
    norm_smul, Real.norm_eq_abs, abs_of_pos hr, Circle.norm_coe, mul_one]

theorem polar_band_mem {ρ σ : Circle → ℝ}
    (hp : ∀ u, 0 < ρ u) (hq : ∀ u, 0 < σ u) {r θ : ℝ} (hr : 0 < r) :
    Complex.polarCoord.symm (r, θ) ∈ closedBand ρ σ ↔
      r ∈ Icc (ρ (Circle.exp θ)) (σ (Circle.exp θ)) := by
  change (1 ≤ gauge ρ _ ∧ gauge σ _ ≤ 1) ↔ _
  rw [gauge_polar hr, gauge_polar hr,
    le_div_iff₀ (hp _), div_le_iff₀ (hq _)]
  simp only [one_mul, mem_Icc]

theorem closed_band_self {ρ : Circle → ℝ} (hp : ∀ u, 0 < ρ u) :
    closedBand ρ ρ = graph ρ := by
  rw [graph_eq_level hp]
  ext z
  exact ⟨fun h => le_antisymm h.2 h.1, fun h => ⟨h.ge, h.le⟩⟩

end ABCFlow.RadialGeometry

