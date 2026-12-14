/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricSequences
import ABCFlow.MoserScaledCoefficientBudget

/-! Polynomial-scale bounds construct a geometric scalar seed.
A common positive cutoff discharges the two numerical caps and an angular
reserve. No actual analytic family, chart or nonzero-twist certificate is
asserted by these scalar statements. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser.Geometric

theorem seed_of_scaled_bounds {t gminus gplus γ C A q D : ℝ}
    (ht : 0 < t) (ht1 : t ≤ 1) (hgminus : 0 < gminus)
    (hγlower : gminus*t^4 ≤ |γ|) (hγupper : |γ| ≤ gplus*t^4)
    (hC : 0 ≤ C) (hCA : C ≤ A/t^4) (hq : 0 < q) (hq1 : q ≤ 1)
    (hD : 0 ≤ D)
    (htwist : gplus*scaledCoefficientCap gminus gplus A q*t ≤ 1/8192)
    (herror : scaledCoefficientCap gminus gplus A q*D*t ≤ errorRatio/576) :
    Seed C γ q t (D*t^6) := by
  have hb := coefficient_budget_scaled_products ht ht1 hgminus hγlower hγupper
    hC hCA hq hD
  exact ⟨hC,hq,hq1,ht,ht1,mul_nonneg hD (pow_nonneg ht.le 6),
    hb.1.trans htwist,hb.2.1.trans herror⟩

private theorem mul_cap_of_le_div_one_add {B ε t : ℝ}
    (hB : 0 ≤ B) (ht : 0 ≤ t) (hcap : t ≤ ε/(1+B)) : B*t ≤ ε := by
  have hden : 0 < 1+B := by positivity
  have hh := (le_div_iff₀ hden).mp hcap
  nlinarith only [hh,ht]

theorem exists_uniform_scaled_caps {gminus gplus A D q : ℝ}
    (hgminus : 0 < gminus) (hgplus : 0 ≤ gplus) (hA : 0 ≤ A)
    (hD : 0 ≤ D) (hq : 0 < q) :
    ∃ t0 : ℝ, 0 < t0 ∧ ∀ t : ℝ, 0 < t → t ≤ t0 →
      t ≤ 1/2 ∧
      gplus*scaledCoefficientCap gminus gplus A q*t ≤ 1/8192 ∧
      scaledCoefficientCap gminus gplus A q*D*t ≤ errorRatio/576 ∧
      (1+gplus)*t ≤ 8*q := by
  let Jstar : ℝ := scaledCoefficientCap gminus gplus A q
  have hJstar : 0 ≤ Jstar := by
    dsimp [Jstar,scaledCoefficientCap]
    positivity
  have htwden : 0 < 1+gplus*Jstar := by positivity
  have herden : 0 < 1+Jstar*D := by positivity
  have hwden : 0 < 1+gplus := by positivity
  have htwpos : 0 < (1/8192 : ℝ)/(1+gplus*Jstar) :=
    div_pos (by norm_num) htwden
  have herpos : 0 < (errorRatio/576)/(1+Jstar*D) :=
    div_pos (div_pos ratio_bounds.2.2.1 (by norm_num)) herden
  have hwpos : 0 < (8*q)/(1+gplus) := div_pos (by positivity) hwden
  let t0 : ℝ := min (1/2)
    (min ((1/8192)/(1+gplus*Jstar))
      (min ((errorRatio/576)/(1+Jstar*D)) ((8*q)/(1+gplus))))
  have ht0 : 0 < t0 := by
    dsimp [t0]
    exact lt_min_iff.mpr ⟨by norm_num,
      lt_min_iff.mpr ⟨htwpos,lt_min_iff.mpr ⟨herpos,hwpos⟩⟩⟩
  refine ⟨t0,ht0,?_⟩
  intro t ht htt0
  have hcaps : t ≤ 1/2 ∧ t ≤ (1/8192)/(1+gplus*Jstar) ∧
      t ≤ (errorRatio/576)/(1+Jstar*D) ∧ t ≤ (8*q)/(1+gplus) := by
    simpa only [t0,le_min_iff] using htt0
  refine ⟨hcaps.1,?_,?_,?_⟩
  · exact mul_cap_of_le_div_one_add (mul_nonneg hgplus hJstar) ht.le hcaps.2.1
  · exact mul_cap_of_le_div_one_add (mul_nonneg hJstar hD) ht.le hcaps.2.2.1
  · have hh := (le_div_iff₀ hwden).mp hcaps.2.2.2
    simpa only [mul_comm t] using hh

theorem scaled_angular_reserve {t γ gplus q : ℝ} (ht : 0 < t) (ht1 : t ≤ 1)
    (hgplus : 0 ≤ gplus) (hγ : |γ| ≤ gplus*t^4)
    (hwidth : (1+gplus)*t ≤ 8*q) : (1+|γ|)*t ≤ 8*q := by
  have hp := mul_le_mul_of_nonneg_left (pow_le_one₀ ht.le ht1 (n := 4)) hgplus
  have hle : |γ| ≤ gplus := hγ.trans (by simpa only [mul_one] using hp)
  exact (mul_le_mul_of_nonneg_right (add_le_add le_rfl hle) ht.le).trans hwidth

theorem Seed.initial_radial_reserve {C γ q R d : ℝ} (h : Seed C γ q R d)
    (hhalf : R ≤ 1/2) : R+2*coefficientBudget C γ q*d ≤ 1 := by
  have hm := (h.local_margins 0).1
  simp only [lossSeq, errorSeq, radiusSeq, pow_zero, mul_one] at hm
  linarith

end ABCFlow.Moser.Geometric

