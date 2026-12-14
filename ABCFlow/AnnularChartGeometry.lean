/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularCartesian
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! Real trace, joint holomorphy, and exact deck identities of the annular
Cartesian substitution. The physical real-input radius is tracked separately. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open RealComplexMultilinear

theorem polarMinus_eq_inv (θ : ℂ) : polarMinus θ=(polarPlus θ)⁻¹ :=
  Complex.exp_neg _

theorem polarMinus_real (θ : ℝ) : polarMinus (θ : ℂ)=star (polarPlus (θ : ℂ)) := by
  unfold polarMinus polarPlus
  rw [Complex.star_def, ← Complex.exp_conj]
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]

theorem polar_denominator_conjugate (z : ℂ) (ρ θ y : ℝ) :
    star (z*((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)))=
      star z*((ρ : ℂ)*(y : ℂ)*polarMinus (θ : ℂ)) := by
  rw [polarMinus_real]
  simp only [star_mul, Complex.star_def, Complex.conj_ofReal]
  ring

theorem polarCartesian_real (ρ θ y : ℝ) :
    polarCartesian ρ (θ : ℂ) (y : ℂ)=
      realSlice ((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)) := by
  unfold polarCartesian
  rw [polarMinus_real]
  have he : (ρ : ℂ)*(y : ℂ)*star (polarPlus (θ : ℂ))=
      star ((ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)) := by
    simp only [star_mul, Complex.star_def, Complex.conj_ofReal]
    ring
  rw [he]
  exact cartesianOfPair_real _

theorem polar_real_input_norm (ρ θ y : ℝ) :
    ‖(ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)‖=|ρ| * |y| := by
  simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, polarPlus,
    Complex.norm_exp_ofReal_mul_I, mul_one]

theorem polar_real_input_bound {ρ y M r : ℝ} (θ : ℝ)
    (hρ : 0≤ρ) (hy : |y|≤M) (hdom : ρ*M≤r) :
    ‖(ρ : ℂ)*(y : ℂ)*polarPlus (θ : ℂ)‖≤r := by
  rw [polar_real_input_norm, abs_of_nonneg hρ]
  exact (mul_le_mul_of_nonneg_left hy hρ).trans hdom

theorem polarCartesian_analyticAt (ρ : ℝ) (p : ℂ × ℂ) :
    AnalyticAt ℂ (fun q : ℂ × ℂ => polarCartesian ρ q.1 q.2) p := by
  have hp : AnalyticAt ℂ (fun q : ℂ × ℂ => polarPlus q.1) p :=
    (analyticAt_fst.mul analyticAt_const).cexp'
  have hn : AnalyticAt ℂ (fun q : ℂ × ℂ => polarMinus q.1) p :=
    (analyticAt_fst.mul analyticAt_const).neg.cexp'
  have hW : AnalyticAt ℂ (fun q : ℂ × ℂ => (ρ : ℂ)*q.2*polarPlus q.1) p :=
    (analyticAt_const.mul analyticAt_snd).mul hp
  have hV : AnalyticAt ℂ (fun q : ℂ × ℂ => (ρ : ℂ)*q.2*polarMinus q.1) p :=
    (analyticAt_const.mul analyticAt_snd).mul hn
  exact ((hW.add hV).div_const).prod ((hW.sub hV).div_const)

theorem polar_factors_deck (θ : ℂ) (n : ℤ) :
    polarPlus (θ+(n : ℂ)*(2*(Real.pi : ℂ)))=polarPlus θ ∧
      polarMinus (θ+(n : ℂ)*(2*(Real.pi : ℂ)))=polarMinus θ := by
  have hp : polarPlus (θ+(n : ℂ)*(2*(Real.pi : ℂ)))=polarPlus θ :=
    (Complex.exp_mul_I_periodic.int_mul n) θ
  exact ⟨hp, by rw [polarMinus_eq_inv, hp, polarMinus_eq_inv]⟩

theorem polarCartesian_deck (ρ : ℝ) (θ y : ℂ) (n : ℤ) :
    polarCartesian ρ (θ+(n : ℂ)*(2*(Real.pi : ℂ))) y=polarCartesian ρ θ y := by
  unfold polarCartesian
  rw [(polar_factors_deck θ n).1,(polar_factors_deck θ n).2]

end ABCFlow.Annular

