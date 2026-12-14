/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftImmersion
import ABCFlow.AnnularPhysicalChart

/-! Literal physical dilation of the same analytic invariant circles.
The original input phase, frequency and parametrization are retained. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular

theorem dilate_scaledPhysicalMap {K : ℂ → ℂ} {ρ : ℝ} (hρ : ρ ≠ 0) (z : ℂ) :
    ρ • scaledPhysicalMap K ρ z = K (ρ • z) := by
  simp only [Complex.real_smul,scaledPhysicalMap]
  rw [← mul_div_assoc,mul_div_cancel_left₀ _ (Complex.ofReal_ne_zero.mpr hρ)]

end ABCFlow.Annular

namespace ABCFlow.Moser
open Cohomological Annular

variable {K : ℂ → ℂ} {ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}

namespace AnalyticInvariantLift
variable (L : AnalyticInvariantLift K ω F V)

def physicalCircle (ρ : ℝ) (w : Circle) : ℂ := ρ • L.invariantCircle w

def physicalParam (ρ : ℝ) (u : ℝ) : ℂ := ρ • L.planarParam u

def physicalExtension (ρ : ℝ) (z : ℂ) : ℂ := (ρ : ℂ)*L.planarExtension z

theorem physical_circle_continuous (ρ : ℝ) : Continuous (L.physicalCircle ρ) := by
  change Continuous (fun w : Circle => ρ • L.invariantCircle w)
  exact (continuous_const : Continuous (fun _ : Circle => ρ)).smul L.invariant_circle_continuous

theorem physical_circle_injective {ρ : ℝ} (hρ : ρ ≠ 0) :
    Function.Injective (L.physicalCircle ρ) := by
  intro w v he
  apply L.invariant_circle_injective
  simp only [physicalCircle,Complex.real_smul] at he
  exact mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr hρ) he

theorem physical_circle_embedding {ρ : ℝ} (hρ : ρ ≠ 0) :
    Topology.IsClosedEmbedding (L.physicalCircle ρ) :=
  (L.physical_circle_continuous ρ).isClosedEmbedding (L.physical_circle_injective hρ)

theorem physical_circle_exp (ρ u : ℝ) :
    L.physicalCircle ρ (Circle.exp u)=L.physicalParam ρ u := by
  unfold physicalCircle physicalParam
  rw [L.invariant_circle_exp]

theorem physical_extension_analytic (ρ : ℝ) :
    AnalyticOnNhd ℂ (L.physicalExtension ρ) (strip L.width) := by
  intro z hz
  exact analyticAt_const.mul (L.planar_extension_analytic z hz)

theorem physical_extension_trace (ρ u : ℝ) :
    L.physicalExtension ρ (u : ℂ)=L.physicalCircle ρ (Circle.exp u) := by
  unfold physicalExtension physicalCircle
  rw [L.planar_extension_trace,L.invariant_circle_exp,Complex.real_smul]

theorem physical_param_hasDerivAt (ρ u : ℝ) :
    HasDerivAt (L.physicalParam ρ) ((ρ : ℂ)*deriv L.planarParam u) u := by
  change HasDerivAt (fun v : ℝ => ρ • L.planarParam v) ((ρ : ℂ)*deriv L.planarParam u) u
  rw [← Complex.real_smul]
  exact (L.planar_param_hasDerivAt u).differentiableAt.hasDerivAt.const_smul ρ

theorem physical_param_deriv_ne {ρ : ℝ} (hρ : ρ ≠ 0) (u : ℝ) :
    deriv (L.physicalParam ρ) u ≠ 0 := by
  rw [(L.physical_param_hasDerivAt ρ u).deriv]
  exact mul_ne_zero (Complex.ofReal_ne_zero.mpr hρ) (L.planar_param_deriv_ne u)

theorem physical_circle_annulus {ρ : ℝ} (hρ : 0 ≤ ρ) (w : Circle) :
    ρ*(L.center-L.displacement) ≤ ‖L.physicalCircle ρ w‖ ∧
      ‖L.physicalCircle ρ w‖ ≤ ρ*(L.center+L.displacement) := by
  simp only [physicalCircle,norm_smul,Real.norm_eq_abs,abs_of_nonneg hρ]
  exact ⟨mul_le_mul_of_nonneg_left (L.invariant_circle_annulus w).1 hρ,
    mul_le_mul_of_nonneg_left (L.invariant_circle_annulus w).2 hρ⟩

end AnalyticInvariantLift

variable {ρ : ℝ} (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem AnalyticInvariantLift.physical_circle_conjugacy (hρ : ρ ≠ 0) (w : Circle) :
    K (L.physicalCircle ρ w)=L.physicalCircle ρ (w*Circle.exp ω) := by
  change K (ρ • L.invariantCircle w)=ρ • L.invariantCircle (w*Circle.exp ω)
  rw [← dilate_scaledPhysicalMap (K := K) hρ (L.invariantCircle w),L.invariant_circle_conjugacy]

theorem AnalyticInvariantLift.physical_circle_range (hρ : ρ ≠ 0) :
    K '' Set.range (L.physicalCircle ρ)=Set.range (L.physicalCircle ρ) := by
  ext p
  constructor
  · rintro ⟨q,⟨w,rfl⟩,rfl⟩
    exact ⟨w*Circle.exp ω,(L.physical_circle_conjugacy hρ w).symm⟩
  · rintro ⟨w,rfl⟩
    refine ⟨L.physicalCircle ρ (w*(Circle.exp ω)⁻¹),⟨w*(Circle.exp ω)⁻¹,rfl⟩,?_⟩
    rw [L.physical_circle_conjugacy hρ]
    simp only [mul_assoc,inv_mul_cancel,mul_one]

end ABCFlow.Moser

