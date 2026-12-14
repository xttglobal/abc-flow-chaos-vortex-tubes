/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularLift
import ABCFlow.MoserRealMaps
import ABCFlow.MoserHorizontalGraph

/-! Exact physical chart for the actual logarithmic annular lift.
The physical map is conjugated by a nonzero real dilation. Real trace,
trace radius, and factor branch gates are retained explicitly. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open RealComplexMultilinear RealPair Moser

def scaledPhysicalMap (K : ℂ → ℂ) (ρ : ℝ) (w : ℂ) : ℂ :=
  K ((ρ : ℂ) * w) / (ρ : ℂ)

theorem polarReal_real_point (θ y : ℝ) :
    polarReal ((θ : ℂ),(y : ℂ)) = (y : ℂ) * polarPlus (θ : ℂ) := by
  simp only [polarReal, Complex.ofReal_re, Complex.real_smul, Circle.coe_exp, polarPlus]

theorem polarReal_of_real {p : ℂ × ℂ} (hp : imagPart p = 0) :
    polarReal p = p.2 * polarPlus p.1 := by
  have he := eq_realPart hp
  have h₁ : p.1 = (p.1.re : ℂ) := congrArg Prod.fst he
  have h₂ : p.2 = (p.2.re : ℂ) := congrArg Prod.snd he
  change (p.2.re : ℂ) * polarPlus (p.1.re : ℂ) = p.2 * polarPlus p.1
  rw [← h₁, ← h₂]

theorem annularLift_real_point_imag {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {r α ρ θ y M : ℝ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r →
      F (realSlice w) = K w ∧ G (realSlice w) = star (K w))
    (hρ : 0 ≤ ρ) (hy : |y| ≤ M) (hdom : ρ * M ≤ r)
    (hA : ‖plusFactor F (polarPlus (α : ℂ)) ρ (θ : ℂ) (y : ℂ) - 1‖ ≤ 1/2) :
    imagPart (annularLift F G α ρ ((θ : ℂ),(y : ℂ))) = 0 := by
  have he := annularLift_real htrace hρ hy hdom hA
  dsimp only at he
  rw [he]
  exact real_point _ _

theorem annularLift_preserves_real {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {r α ρ M : ℝ} {p : ℂ × ℂ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r →
      F (realSlice w) = K w ∧ G (realSlice w) = star (K w))
    (hρ : 0 ≤ ρ) (hy : ‖p.2‖ ≤ M) (hdom : ρ * M ≤ r)
    (hp : imagPart p = 0)
    (hA : ‖plusFactor F (polarPlus (α : ℂ)) ρ p.1 p.2 - 1‖ ≤ 1/2) :
    imagPart (annularLift F G α ρ p) = 0 := by
  have he := eq_realPart hp
  have h₁ : p.1 = (p.1.re : ℂ) := congrArg Prod.fst he
  have h₂ : p.2 = (p.2.re : ℂ) := congrArg Prod.snd he
  have hyre : |p.2.re| ≤ M := (Complex.abs_re_le_norm p.2).trans hy
  have hAr : ‖plusFactor F (polarPlus (α : ℂ)) ρ
      (p.1.re : ℂ) (p.2.re : ℂ) - 1‖ ≤ 1/2 := by
    rw [← h₁, ← h₂]
    exact hA
  have hh := annularLift_real_point_imag htrace hρ hyre hdom hAr
  rw [← h₁, ← h₂] at hh
  exact hh

theorem annularLift_physical_chart_real {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {r α ρ θ y M : ℝ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r →
      F (realSlice w) = K w ∧ G (realSlice w) = star (K w))
    (hρ : 0 < ρ) (hy : |y| ≤ M) (hy0 : y ≠ 0) (hdom : ρ * M ≤ r)
    (hA : ‖plusFactor F (polarPlus (α : ℂ)) ρ (θ : ℂ) (y : ℂ) - 1‖ ≤ 1/2) :
    polarReal (annularLift F G α ρ ((θ : ℂ),(y : ℂ))) =
      scaledPhysicalMap K ρ (polarReal ((θ : ℂ),(y : ℂ))) := by
  have hρc : (ρ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hρ)
  have hyc : (y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hy0
  have hplus (w : ℂ) : polarPlus w ≠ 0 := Complex.exp_ne_zero _
  have hd : polarPlus (α : ℂ) * ((ρ : ℂ) * (y : ℂ) * polarPlus (θ : ℂ)) ≠ 0 :=
    mul_ne_zero (hplus _) (mul_ne_zero (mul_ne_zero hρc hyc) (hplus _))
  have hAn : plusFactor F (polarPlus (α : ℂ)) ρ (θ : ℂ) (y : ℂ) ≠ 0 :=
    Complex.slitPlane_ne_zero (near_one_slit hA)
  have ht := annularLift_physical_trace htrace hρ.le hy hdom hAn hd
  have hr := annularLift_real_point_imag htrace hρ.le hy hdom hA
  rw [polarReal_of_real hr, polarReal_real_point, scaledPhysicalMap]
  apply (eq_div_iff hρc).mpr
  calc
    (annularLift F G α ρ ((θ : ℂ),(y : ℂ))).2 *
        polarPlus (annularLift F G α ρ ((θ : ℂ),(y : ℂ))).1 * (ρ : ℂ) =
        (ρ : ℂ) * (annularLift F G α ρ ((θ : ℂ),(y : ℂ))).2 *
          polarPlus (annularLift F G α ρ ((θ : ℂ),(y : ℂ))).1 := by ring
    _ = K ((ρ : ℂ) * ((y : ℂ) * polarPlus (θ : ℂ))) := by
      simpa only [mul_assoc] using ht

theorem annularLift_physical_chart {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {r α ρ M : ℝ} {p : ℂ × ℂ}
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r →
      F (realSlice w) = K w ∧ G (realSlice w) = star (K w))
    (hρ : 0 < ρ) (hy : ‖p.2‖ ≤ M) (hy0 : p.2 ≠ 0) (hdom : ρ * M ≤ r)
    (hp : imagPart p = 0)
    (hA : ‖plusFactor F (polarPlus (α : ℂ)) ρ p.1 p.2 - 1‖ ≤ 1/2) :
    polarReal (annularLift F G α ρ p) = scaledPhysicalMap K ρ (polarReal p) := by
  have he := eq_realPart hp
  have h₁ : p.1 = (p.1.re : ℂ) := congrArg Prod.fst he
  have h₂ : p.2 = (p.2.re : ℂ) := congrArg Prod.snd he
  have hyre : |p.2.re| ≤ M := (Complex.abs_re_le_norm p.2).trans hy
  have hyre0 : p.2.re ≠ 0 := by
    intro hzero
    apply hy0
    rw [h₂, hzero, Complex.ofReal_zero]
  have hAr : ‖plusFactor F (polarPlus (α : ℂ)) ρ
      (p.1.re : ℂ) (p.2.re : ℂ) - 1‖ ≤ 1/2 := by
    rw [← h₁, ← h₂]
    exact hA
  have hh := annularLift_physical_chart_real htrace hρ hyre hyre0 hdom hAr
  rw [← h₁, ← h₂] at hh
  exact hh

theorem annularLift_residuals_realOn {K : ℂ → ℂ} {F G : (ℂ × ℂ) → ℂ}
    {r α ρ M : ℝ} {S : Set (ℂ × ℂ)} (ν γ : ℝ)
    (htrace : ∀ w : ℂ, ‖w‖ ≤ r →
      F (realSlice w) = K w ∧ G (realSlice w) = star (K w))
    (hρ : 0 ≤ ρ) (hdom : ρ * M ≤ r)
    (hy : ∀ p ∈ S, imagPart p = 0 → ‖p.2‖ ≤ M)
    (hA : ∀ p ∈ S, imagPart p = 0 →
      ‖plusFactor F (polarPlus (α : ℂ)) ρ p.1 p.2 - 1‖ ≤ 1/2) :
    RealOn (angularResidual (annularLift F G α ρ) ν γ) S ∧
      RealOn (radialResidual (annularLift F G α ρ)) S := by
  have hreal (p : ℂ × ℂ) (hS : p ∈ S) (hp : imagPart p = 0) :
      imagPart (annularLift F G α ρ p) = 0 :=
    annularLift_preserves_real htrace hρ (hy p hS hp) hdom hp (hA p hS hp)
  constructor
  · intro p hS hp
    have hi := (imag_eq_zero_iff p).mp hp
    have ho := (imag_eq_zero_iff _).mp (hreal p hS hp)
    simp only [angularResidual, Complex.sub_im, Complex.ofReal_im, Complex.mul_im,
      hi.1, hi.2, ho.1, zero_mul, mul_zero, zero_add, sub_zero]
  · intro p hS hp
    have hi := (imag_eq_zero_iff p).mp hp
    have ho := (imag_eq_zero_iff _).mp (hreal p hS hp)
    simp only [radialResidual, Complex.sub_im, hi.2, ho.2, sub_zero]

end ABCFlow.Annular

