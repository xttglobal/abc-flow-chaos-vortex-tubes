/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularPhysicalChart
import ABCFlow.RadialGraphIntersection

/-! Transport actual radial-graph intersection witnesses through the same
physical dilation used by the annular lift. No new measure premise is needed. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open RadialGeometry NormalForm

theorem scaled_graph_intersection_of_intersection
    {K : ℂ → ℂ} {ρ : ℝ} (hρ : ρ ≠ 0) (r : Circle → ℝ)
    (hi : (graph (fun u => ρ * r u) ∩
      K '' graph (fun u => ρ * r u)).Nonempty) :
    (graph r ∩ scaledPhysicalMap K ρ '' graph r).Nonempty := by
  obtain ⟨x, hx, y, hy, hKy⟩ := hi
  change ∃ u : Circle, (ρ * r u) • (u : ℂ) = x at hx
  change ∃ v : Circle, (ρ * r v) • (v : ℂ) = y at hy
  obtain ⟨u, hu⟩ := hx
  obtain ⟨v, hv⟩ := hy
  have hscaled (w : Circle) :
      (ρ * r w) • (w : ℂ) = (ρ : ℂ) * (r w • (w : ℂ)) := by
    simp only [Complex.real_smul, Complex.ofReal_mul]
    ring
  rw [hscaled] at hu hv
  have hρc : (ρ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hρ
  refine ⟨r u • (u : ℂ), ⟨u, rfl⟩, r v • (v : ℂ), ⟨v, rfl⟩, ?_⟩
  rw [scaledPhysicalMap, hv, hKy, ← hu, mul_div_cancel_left₀ _ hρc]

theorem radial_intersection_under_dilation
    {K : ℂ → ℂ} {ρ ε ε0 : ℝ}
    (hρ : 0 < ρ) (hscale : ρ * ε ≤ ε0)
    (hK : ∀ r : Circle → ℝ, Continuous r → (∀ u, 0 < r u) →
      (∀ u, r u < ε0) → (graph r ∩ K '' graph r).Nonempty) :
    ∀ r : Circle → ℝ, Continuous r → (∀ u, 0 < r u) →
      (∀ u, r u < ε) →
      (graph r ∩ scaledPhysicalMap K ρ '' graph r).Nonempty := by
  intro r hr hrpos hrcut
  have hc : Continuous (fun u : Circle => ρ * r u) := continuous_const.mul hr
  have hp : ∀ u : Circle, 0 < ρ * r u := fun u => mul_pos hρ (hrpos u)
  have hcut : ∀ u : Circle, ρ * r u < ε0 := fun u =>
    (mul_lt_mul_of_pos_left (hrcut u) hρ).trans_le hscale
  exact scaled_graph_intersection_of_intersection (ne_of_gt hρ) r
    (hK (fun u => ρ * r u) hc hp hcut)

theorem smallRadialIntersection_scaled {K : ℂ → ℂ} {ρ : ℝ}
    (hK : SmallRadialIntersection K) (hρ : 0 < ρ) :
    SmallRadialIntersection (scaledPhysicalMap K ρ) := by
  obtain ⟨ε0, hε0, hIntersect⟩ := hK
  have hscale : ρ * (ε0 / ρ) = ε0 := by
    rw [mul_comm, div_mul_cancel₀ _ (ne_of_gt hρ)]
  refine ⟨ε0 / ρ, div_pos hε0 hρ, ?_⟩
  exact radial_intersection_under_dilation hρ hscale.le hIntersect

end ABCFlow.Annular

