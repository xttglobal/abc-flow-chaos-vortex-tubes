/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularLiftBounds

/-! One actual paired extension witness retained throughout annular
initialization. Its existence is derived from the original cubic germ. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open NormalForm ComplexRealTaylor RealComplexMultilinear

structure ExtensionData (K : ℂ → ℂ) (α τ : ℝ) where
  plus : (ℂ × ℂ) → ℂ
  minus : (ℂ × ℂ) → ℂ
  radius : ℝ
  error : ℝ
  radius_pos : 0 < radius
  error_nonneg : 0 ≤ error
  plus_analytic : AnalyticOnNhd ℂ plus (Metric.closedBall 0 radius)
  minus_analytic : AnalyticOnNhd ℂ minus (Metric.closedBall 0 radius)
  trace : ∀ w : ℂ, ‖w‖ ≤ radius → plus (realSlice w)=K w ∧ minus (realSlice w)=star (K w)
  plus_bound : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ radius →
    ‖plus Z-cartesianCubic (polarPlus (α : ℂ)) τ Z‖ ≤ error*‖Z‖^4
  minus_bound : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ radius →
    ‖minus Z-cartesianConjugateCubic (polarPlus (α : ℂ)) τ Z‖ ≤ error*‖Z‖^4

def ExtensionData.lift {K : ℂ → ℂ} {α τ : ℝ} (D : ExtensionData K α τ) (ρ : ℝ) :
    (ℂ × ℂ) → ℂ × ℂ := annularLift D.plus D.minus α ρ

theorem exists_extension_data {K : ℂ → ℂ} {α τ : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0)
    (h1 : ∀ w, fderiv ℝ K 0 w=polarPlus (α : ℂ)*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*polarPlus (α : ℂ)*(τ : ℂ)*w^2*star w) :
    Nonempty (ExtensionData K α τ) := by
  obtain ⟨F,G,C,hC,r,hr,hFa,hGa,htrace,hbound⟩ :=
    actual_complex_cubic_pair ha h0 h1 h2 h3
  exact ⟨⟨F,G,r,C,hr,hC.le,hFa,hGa,htrace,
    fun Z hZ => (hbound Z hZ).1,fun Z hZ => (hbound Z hZ).2⟩⟩

end ABCFlow.Annular

