/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierStripReconstruction
import ABCFlow.FourierCauchy

/-! Solve the rotation cohomological equation for an actual bounded analytic
periodic input. Its actual integral mean is retained explicitly. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

def eraseMean (a : ℤ → ℂ) (k : ℤ) : ℂ := if k=0 then 0 else a k

theorem solution_eraseMean (a : ℤ → ℂ) (ω : ℝ) (z : ℂ) :
    solution (eraseMean a) ω z=solution a ω z := by
  unfold solution series
  apply tsum_congr
  intro k
  by_cases hk : k=0
  · simp [hk]
  · simp [quotient,eraseMean,hk]

theorem input_series_eraseMean {a : ℤ → ℂ} {r K : ℝ} {z : ℂ} (hK : 0≤K)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ))) (hz : |z.im|<r) :
    series (eraseMean a) z=series a z-a 0 := by
  have hs := input_series_summable hK hz ha (le_refl |z.im|)
  have hh := hs.tsum_eq_add_tsum_ite 0
  have he : (∑' k : ℤ, if k=0 then 0 else a k*mode k z)=series (eraseMean a) z := by
    apply tsum_congr
    intro k
    by_cases hk : k=0 <;> simp [eraseMean,hk]
  change series a z=a 0*mode 0 z+_ at hh
  rw [mode_zero_index,mul_one,he] at hh
  apply eq_sub_iff_add_eq.mpr
  rw [add_comm]
  exact hh.symm

theorem solution_difference_mean {a : ℤ → ℂ} {ω r K C : ℝ}
    (hK : 0≤K) (hC : 0≤C)
    (hn : ∀ k : ℤ, k≠0 → divisor ω k≠0)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    (z : ℂ) (hz : |z.im|<r) :
    solution a ω (z+(ω : ℂ))-solution a ω z=series a z-a 0 := by
  have hb (k : ℤ) : ‖eraseMean a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)) := by
    by_cases hk : k=0
    · simp [eraseMean,hk,hK]
    · simpa [eraseMean,hk] using ha k
  have hh := solution_difference_on_strip hK hC
    (show eraseMean a 0=0 by simp [eraseMean]) hn hb hd z hz
  simpa only [solution_eraseMean,input_series_eraseMean hK ha hz] using hh

theorem fourierInputCoeff_zero (f : ℂ → ℂ) :
    fourierInputCoeff f 0=(1/(2*Real.pi) : ℝ) •
      ∫ x : ℝ in 0..2*Real.pi, f (x : ℂ) := by
  simp [fourierInputCoeff]

theorem actual_solution_difference {f : ℂ → ℂ} {ω r K C : ℝ} (hr : 0<r)
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hbound : ∀ z∈strip r, ‖f z‖≤K) (hC : 0≤C)
    (hn : ∀ k : ℤ, k≠0 → divisor ω k≠0)
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    {z : ℂ} (hz : z∈strip r) :
    solution (fourierInputCoeff f) ω (z+(ω : ℂ))-solution (fourierInputCoeff f) ω z=
      f z-fourierInputCoeff f 0 := by
  have hK : 0≤K := (norm_nonneg (f 0)).trans (hbound 0 (by simpa [strip] using hr))
  rw [solution_difference_mean hK hC hn (fourierInputCoeff_decay hr hf hp hbound) hd z hz,
    input_series_eq hr hf hp hbound hz]

theorem actual_solution_spec {f : ℂ → ℂ} {ω r K C : ℝ} (hr : 0<r)
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hbound : ∀ z∈strip r, ‖f z‖≤K) (hC : 0≤C)
    (hn : ∀ k : ℤ, k≠0 → divisor ω k≠0)
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2) :
    let u := solution (fourierInputCoeff f) ω
    (∀ z∈strip r, AnalyticAt ℂ u z) ∧
    Function.Periodic u ((2*Real.pi : ℝ) : ℂ) ∧
    (∀ z∈strip r, u (z+(ω : ℂ))-u z=f z-fourierInputCoeff f 0) ∧
    (∀ σ : ℝ, σ<r → r-σ≤1 → ∀ z : ℂ, |z.im|≤σ →
      ‖u z‖≤64*K*C/(r-σ)^3 ∧ ‖deriv u z‖≤1024*K*C/(r-σ)^4) := by
  have hK : 0≤K := (norm_nonneg (f 0)).trans (hbound 0 (by simpa [strip] using hr))
  have ha := fourierInputCoeff_decay hr hf hp hbound
  exact ⟨fun _ hz => solution_analyticAt hK hC ha hd hz,
    solution_periodic _ _,
    fun _ hz => actual_solution_difference hr hf hp hbound hC hn hd hz,
    fun _ hσ hw _ hz => ⟨solution_norm_cubic_loss hK hC hσ hw ha hd hz,
      solution_deriv_norm hK hC hσ hw ha hd hz⟩⟩

end ABCFlow.Cohomological

