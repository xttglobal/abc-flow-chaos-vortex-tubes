/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierHolomorphic

/-! Convergence and holomorphy of the input Fourier series itself from
exponential coefficient decay, independently of any divisor assumptions. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem exponential_integer_summable {δ : ℝ} (hδ : 0<δ) :
    Summable (fun k : ℤ => Real.exp (-δ*(k.natAbs : ℝ))) := by
  have hn : Summable (fun n : ℕ => Real.exp (-δ*(n : ℝ))) := by
    simpa using Real.summable_pow_mul_exp_neg_nat_mul 0 hδ
  apply Summable.of_nat_of_neg_add_one
  · simpa only [Int.natAbs_natCast] using hn
  · have ht := (summable_nat_add_iff 1).mpr hn
    have habs (n : ℕ) : (-( (n : ℤ)+1)).natAbs=n+1 := by
      rw [Int.natAbs_neg,← Int.natCast_add_one,Int.natAbs_natCast]
    simpa only [habs] using ht

theorem coefficients_summable {a : ℤ → ℂ} {r K : ℝ} (hr : 0<r)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ))) : Summable a :=
  ((exponential_integer_summable hr).mul_left K).of_norm_bounded ha

theorem input_term_bound {a : ℤ → ℂ} {r σ K : ℝ} {z : ℂ} (hK : 0≤K)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hz : |z.im|≤σ) (k : ℤ) :
    ‖a k*mode k z‖≤K*Real.exp (-(r-σ)*(k.natAbs : ℝ)) := by
  rw [norm_mul]
  calc
    _ ≤ (K*Real.exp (-r*(k.natAbs : ℝ)))*Real.exp ((k.natAbs : ℝ)*σ) :=
      mul_le_mul (ha k) (mode_norm_le hz k) (norm_nonneg _) (by positivity)
    _ = _ := by
      rw [mul_assoc,← Real.exp_add]
      congr 2
      ring

theorem input_series_summable {a : ℤ → ℂ} {r σ K : ℝ} {z : ℂ}
    (hK : 0≤K) (hσ : σ<r)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hz : |z.im|≤σ) : Summable (fun k : ℤ => a k*mode k z) :=
  ((exponential_integer_summable (sub_pos.mpr hσ)).mul_left K).of_norm_bounded
    (input_term_bound hK ha hz)

theorem input_series_differentiableOn_inner {a : ℤ → ℂ} {r σ K : ℝ}
    (hK : 0≤K) (hσ : σ<r)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ))) :
    DifferentiableOn ℂ (series a) (strip σ) := by
  apply Complex.differentiableOn_tsum_of_summable_norm
    ((exponential_integer_summable (sub_pos.mpr hσ)).mul_left K)
  · intro k
    exact ((mode_differentiable k).const_mul (a k)).differentiableOn
  · exact strip_open σ
  · intro k w hw
    exact input_term_bound hK ha hw.le k

theorem input_series_analyticAt {a : ℤ → ℂ} {r K : ℝ} (hK : 0≤K)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    {z : ℂ} (hz : z∈strip r) : AnalyticAt ℂ (series a) z := by
  obtain ⟨σ,hzσ,hσ⟩ := exists_between (show |z.im|<r from hz)
  exact (input_series_differentiableOn_inner hK hσ ha).analyticAt
    ((strip_open σ).mem_nhds hzσ)

end ABCFlow.Cohomological

