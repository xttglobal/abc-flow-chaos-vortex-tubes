/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CohomologicalSeries
import Mathlib.Tactic.Positivity

/-! Actual summability of the quotient series from exponential coefficient
decay and polynomial inverse-divisor bounds. Uniform strip majorant retained. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

def majorant (δ : ℝ) (k : ℤ) : ℝ := (k.natAbs : ℝ)^2*Real.exp (-δ*(k.natAbs : ℝ))

theorem majorant_summable {δ : ℝ} (hδ : 0<δ) : Summable (majorant δ) := by
  have hn := Real.summable_pow_mul_exp_neg_nat_mul 2 hδ
  apply Summable.of_nat_of_neg_add_one
  · simpa [majorant] using hn
  · have ht := (summable_nat_add_iff 1).mpr hn
    have habs (n : ℕ) : (-( (n : ℤ)+1)).natAbs=n+1 := by
      rw [Int.natAbs_neg,← Int.natCast_add_one,Int.natAbs_natCast]
    simpa only [majorant,habs] using ht

theorem quotient_term_bound {a : ℤ → ℂ} {ω r σ K C : ℝ} {z : ℂ}
    (hK : 0≤K) (hC : 0≤C)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    (hz : |z.im|≤σ) (k : ℤ) :
    ‖quotient a ω k*mode k z‖≤(K*C)*majorant (r-σ) k := by
  by_cases hk : k=0
  · simp [hk,majorant]
  · rw [quotient,div_eq_mul_inv,norm_mul,norm_mul]
    have hmul : ‖a k‖*‖(divisor ω k)⁻¹‖*‖mode k z‖≤
        (K*Real.exp (-r*(k.natAbs : ℝ)))*(C*(k.natAbs : ℝ)^2)*
          Real.exp ((k.natAbs : ℝ)*σ) :=
      mul_le_mul (mul_le_mul (ha k) (hd k hk) (norm_nonneg _) (by positivity))
        (mode_norm_le hz k) (norm_nonneg _) (by positivity)
    apply hmul.trans_eq
    have he : Real.exp (-r*(k.natAbs : ℝ))*Real.exp ((k.natAbs : ℝ)*σ)=
        Real.exp (-(r-σ)*(k.natAbs : ℝ)) := by
      rw [← Real.exp_add]
      congr 1
      ring
    unfold majorant
    rw [← he]
    ring

theorem quotient_summable {a : ℤ → ℂ} {ω r σ K C : ℝ} {z : ℂ}
    (hK : 0≤K) (hC : 0≤C) (hσ : σ<r)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    (hz : |z.im|≤σ) : Summable (fun k : ℤ => quotient a ω k*mode k z) :=
  ((majorant_summable (sub_pos.mpr hσ)).mul_left (K*C)).of_norm_bounded
    (quotient_term_bound hK hC ha hd hz)

theorem solution_norm_majorant {a : ℤ → ℂ} {ω r σ K C : ℝ} {z : ℂ}
    (hK : 0≤K) (hC : 0≤C) (hσ : σ<r)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    (hz : |z.im|≤σ) :
    ‖solution a ω z‖≤(K*C)*∑' k : ℤ, majorant (r-σ) k := by
  exact tsum_of_norm_bounded ((majorant_summable (sub_pos.mpr hσ)).hasSum.mul_left (K*C))
    (quotient_term_bound hK hC ha hd hz)

theorem solution_difference_on_strip {a : ℤ → ℂ} {ω r K C : ℝ}
    (hK : 0≤K) (hC : 0≤C) (hzero : a 0=0)
    (hn : ∀ k : ℤ, k≠0 → divisor ω k≠0)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    (z : ℂ) (hz : |z.im|<r) :
    solution a ω (z+(ω : ℂ))-solution a ω z=series a z := by
  have hs := quotient_summable hK hC hz ha hd (le_refl |z.im|)
  have ht : Summable (fun k : ℤ => quotient a ω k*mode k (z+(ω : ℂ))) :=
    quotient_summable hK hC hz ha hd (by simp)
  exact solution_difference_of_summable hzero hn hs ht

end ABCFlow.Cohomological

