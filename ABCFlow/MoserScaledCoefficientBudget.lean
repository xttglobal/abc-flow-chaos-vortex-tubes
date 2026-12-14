/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCoefficientBudget

/-! Explicit polynomial-scale bounds for the literal Fourier
coefficient budget. No asymptotic or initial-stage premise is assumed. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

def scaledCoefficientCap (gminus gplus A q : ℝ) : ℝ :=
  (1+1/gminus+1088*A+69632*gplus*A^2)/q^7

theorem coefficient_budget_scaled_bound {t gminus gplus γ C A q : ℝ}
    (ht : 0<t) (ht1 : t≤1) (hgminus : 0<gminus)
    (hγlower : gminus*t^4≤|γ|) (hγupper : |γ|≤gplus*t^4)
    (hC : 0≤C) (hCA : C≤A/t^4) (hq : 0<q) :
    coefficientBudget C γ q≤scaledCoefficientCap gminus gplus A q/t^4 := by
  have ht4 : 0<t^4 := pow_pos ht 4
  have ht4le : t^4≤1 := pow_le_one₀ ht.le ht1
  have hgm : 0<gminus*t^4 := mul_pos hgminus ht4
  have hone : (1 : ℝ)≤1/t^4 := by
    apply (le_div_iff₀ ht4).mpr
    simpa only [one_mul] using ht4le
  have hinv : 1/|γ|≤(1/gminus)/t^4 := by
    calc
      1/|γ|≤1/(gminus*t^4) := one_div_le_one_div_of_le hgm hγlower
      _=(1/gminus)/t^4 := by
        field_simp [ne_of_gt hgminus, ne_of_gt ht]
        <;> ring
  have hCsq : C^2≤(A/t^4)^2 := pow_le_pow_left₀ hC hCA 2
  have hquad : |γ| *C^2≤gplus*A^2/t^4 := by
    calc
      |γ| *C^2≤(gplus*t^4)*(A/t^4)^2 :=
        mul_le_mul hγupper hCsq (sq_nonneg C) ((abs_nonneg γ).trans hγupper)
      _=gplus*A^2/t^4 := by
        field_simp [ne_of_gt ht]
        <;> ring
  have hnum : coefficientNumerator C γ≤
      (1+1/gminus+1088*A+69632*gplus*A^2)/t^4 := by
    calc
      coefficientNumerator C γ≤
          1/t^4+(1/gminus)/t^4+1088*(A/t^4)+69632*(gplus*A^2/t^4) := by
        unfold coefficientNumerator
        exact add_le_add (add_le_add (add_le_add hone hinv)
          (mul_le_mul_of_nonneg_left hCA (by norm_num)))
          (by simpa only [mul_assoc] using
            mul_le_mul_of_nonneg_left hquad (show (0 : ℝ)≤69632 by norm_num))
      _=(1+1/gminus+1088*A+69632*gplus*A^2)/t^4 := by ring
  calc
    coefficientBudget C γ q≤
        ((1+1/gminus+1088*A+69632*gplus*A^2)/t^4)/q^7 :=
      div_le_div_of_nonneg_right hnum (pow_nonneg hq.le 7)
    _=scaledCoefficientCap gminus gplus A q/t^4 := by
      unfold scaledCoefficientCap
      ring

theorem scaled_budget_products {t γ gplus J Jstar D : ℝ}
    (ht : 0<t) (hJ0 : 0≤J) (hγupper : |γ|≤gplus*t^4)
    (hJ : J≤Jstar/t^4) (hD : 0≤D) :
    |γ| *J*t≤gplus*Jstar*t ∧
      J*(D*t^6)/t≤Jstar*D*t ∧
      J*(D*t^6)≤Jstar*D*t^2 := by
  have hprod : |γ| *J≤(gplus*t^4)*(Jstar/t^4) :=
    mul_le_mul hγupper hJ hJ0 ((abs_nonneg γ).trans hγupper)
  have herror : J*(D*t^6)≤(Jstar/t^4)*(D*t^6) :=
    mul_le_mul_of_nonneg_right hJ (mul_nonneg hD (pow_nonneg ht.le 6))
  refine ⟨?_,?_,?_⟩
  · calc
      |γ| *J*t≤((gplus*t^4)*(Jstar/t^4))*t := mul_le_mul_of_nonneg_right hprod ht.le
      _=gplus*Jstar*t := by
        field_simp [ne_of_gt ht]
        <;> ring
  · calc
      J*(D*t^6)/t≤((Jstar/t^4)*(D*t^6))/t := div_le_div_of_nonneg_right herror ht.le
      _=Jstar*D*t := by
        field_simp [ne_of_gt ht]
        <;> ring
  · calc
      J*(D*t^6)≤(Jstar/t^4)*(D*t^6) := herror
      _=Jstar*D*t^2 := by
        field_simp [ne_of_gt ht]
        <;> ring

theorem coefficient_budget_scaled_products {t gminus gplus γ C A q D : ℝ}
    (ht : 0<t) (ht1 : t≤1) (hgminus : 0<gminus)
    (hγlower : gminus*t^4≤|γ|) (hγupper : |γ|≤gplus*t^4)
    (hC : 0≤C) (hCA : C≤A/t^4) (hq : 0<q) (hD : 0≤D) :
    |γ| *coefficientBudget C γ q*t≤gplus*scaledCoefficientCap gminus gplus A q*t ∧
      coefficientBudget C γ q*(D*t^6)/t≤scaledCoefficientCap gminus gplus A q*D*t ∧
      coefficientBudget C γ q*(D*t^6)≤scaledCoefficientCap gminus gplus A q*D*t^2 := by
  have hJ0 : 0≤coefficientBudget C γ q := by
    unfold coefficientBudget coefficientNumerator
    positivity
  exact scaled_budget_products ht hJ0 hγupper
    (coefficient_budget_scaled_bound ht ht1 hgminus hγlower hγupper hC hCA hq) hD

end ABCFlow.Moser

