/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExponentialStripBound
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! The explicit quotient solution is holomorphic on the original open strip
and has period 2*pi. Coefficients are supplied; no Fourier reconstruction or
parameter-family theorem is asserted here. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

def strip (r : ℝ) : Set ℂ := {z | |z.im|<r}

theorem strip_open (r : ℝ) : IsOpen (strip r) :=
  isOpen_lt Complex.continuous_im.abs continuous_const

theorem mode_differentiable (k : ℤ) : Differentiable ℂ (mode k) :=
  (differentiable_id.const_mul (Complex.I*(k : ℂ))).cexp

theorem solution_differentiableOn_inner {a : ℤ → ℂ} {ω r σ K C : ℝ}
    (hK : 0≤K) (hC : 0≤C) (hσ : σ<r)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2) :
    DifferentiableOn ℂ (solution a ω) (strip σ) := by
  apply Complex.differentiableOn_tsum_of_summable_norm
    ((majorant_summable (sub_pos.mpr hσ)).mul_left (K*C))
  · intro k
    exact ((mode_differentiable k).const_mul (quotient a ω k)).differentiableOn
  · exact strip_open σ
  · intro k w hw
    exact quotient_term_bound hK hC ha hd hw.le k

theorem solution_analyticAt {a : ℤ → ℂ} {ω r K C : ℝ}
    (hK : 0≤K) (hC : 0≤C)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    {z : ℂ} (hz : z∈strip r) : AnalyticAt ℂ (solution a ω) z := by
  obtain ⟨σ,hzσ,hσ⟩ := exists_between (show |z.im|<r from hz)
  exact (solution_differentiableOn_inner hK hC hσ ha hd).analyticAt
    ((strip_open σ).mem_nhds hzσ)

theorem mode_periodic (k : ℤ) : Function.Periodic (mode k) ((2*Real.pi : ℝ) : ℂ) := by
  intro z
  rw [mode_add]
  have hp : mode k ((2*Real.pi : ℝ) : ℂ)=1 := by
    unfold mode
    push_cast
    convert Complex.exp_int_mul_two_pi_mul_I k using 1 <;> ring
  rw [hp,mul_one]

theorem solution_periodic (a : ℤ → ℂ) (ω : ℝ) :
    Function.Periodic (solution a ω) ((2*Real.pi : ℝ) : ℂ) := by
  intro z
  unfold solution series
  exact tsum_congr (fun k => congrArg (fun w => quotient a ω k*w) (mode_periodic k z))

theorem solution_spec {a : ℤ → ℂ} {ω r K C : ℝ}
    (hK : 0≤K) (hC : 0≤C) (hzero : a 0=0)
    (hn : ∀ k : ℤ, k≠0 → divisor ω k≠0)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2) :
    (∀ z∈strip r, AnalyticAt ℂ (solution a ω) z) ∧
    Function.Periodic (solution a ω) ((2*Real.pi : ℝ) : ℂ) ∧
    (∀ z∈strip r, solution a ω (z+(ω : ℂ))-solution a ω z=series a z) ∧
    (∀ σ : ℝ, σ<r → r-σ≤1 → ∀ z : ℂ, |z.im|≤σ →
      ‖solution a ω z‖≤64*K*C/(r-σ)^3) := by
  exact ⟨fun _ hz => solution_analyticAt hK hC ha hd hz,
    solution_periodic a ω,
    fun z hz => solution_difference_on_strip hK hC hzero hn ha hd z hz,
    fun _ hσ hw _ hz => solution_norm_cubic_loss hK hC hσ hw ha hd hz⟩

end ABCFlow.Cohomological

