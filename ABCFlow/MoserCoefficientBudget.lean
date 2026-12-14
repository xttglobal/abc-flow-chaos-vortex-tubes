/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserInputLipschitz

/-! A common seventh-power loss budget for the literal coupled corrections.
The zero-error case is included; no division by the perturbation size occurs. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

def coefficientNumerator (C γ : ℝ) : ℝ :=
  1+1/|γ|+1088*C+69632*|γ| *C^2

def coefficientBudget (C γ q : ℝ) : ℝ := coefficientNumerator C γ/q^7

theorem div_pow_le_seven {a q : ℝ} {k : ℕ}
    (ha : 0≤a) (hq : 0<q) (hq1 : q≤1) (hk : k≤7) :
    a/q^k≤a/q^7 :=
  div_le_div_of_nonneg_left ha (pow_pos hq 7)
    (pow_le_pow_of_le_one hq.le hq1 hk)

theorem two_loss_terms_budget {a b K L d J q : ℝ} {k l : ℕ}
    (ha : 0≤a) (hb : 0≤b) (hd : 0≤d) (hK : K≤d) (hL : L≤d)
    (hq : 0<q) (hq1 : q≤1) (hk : k≤7) (hl : l≤7) (hJ : a+b≤J) :
    a*K/q^k+b*L/q^l≤(J/q^7)*d := by
  have hterm (c X : ℝ) (n : ℕ) (hc : 0≤c) (hX : X≤d) (hn : n≤7) :
      c*X/q^n≤c*d/q^7 :=
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hX hc)
      (pow_nonneg hq.le n)).trans (div_pow_le_seven (mul_nonneg hc hd) hq hq1 hn)
  calc
    _≤a*d/q^7+b*d/q^7 := add_le_add (hterm a K k ha hK hk) (hterm b L l hb hL hl)
    _=(a+b)*d/q^7 := by ring
    _≤J*d/q^7 := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hJ hd) (pow_nonneg hq.le 7)
    _=(J/q^7)*d := by ring

theorem equal_loss_formulas {Kf Kg C γ r s t q : ℝ}
    (hrs : r-s=q) (hst : s-t=q) (hq : q≠0) :
    uValue Kf Kg C γ r s t=64*C*Kf/q^3+4096*|γ| *C^2*Kg/q^6 ∧
    vValue Kf Kg C γ r s=Kf/|γ|+64*C*Kg/q^3 ∧
    uAngle Kf Kg C γ r s t=1024*C*Kf/q^4+65536*|γ| *C^2*Kg/q^7 ∧
    vAngle Kg C r s=1024*C*Kg/q^4 := by
  simp only [uValue,vValue,uAngle,vAngle,valueLoss,derivativeLoss,hrs,hst]
  refine ⟨?_,?_,?_,?_⟩
  · field_simp; ring
  · ring
  · field_simp; ring
  · ring

theorem coefficient_budget_one {C γ q : ℝ}
    (hC : 0≤C) (hq : 0<q) (hq1 : q≤1) : 1≤coefficientBudget C γ q := by
  have hi : 0≤1/|γ| := div_nonneg (by norm_num) (abs_nonneg γ)
  have ht : 0≤|γ| *C^2 := by positivity
  have hnum : 1≤coefficientNumerator C γ := by
    dsimp [coefficientNumerator]
    nlinarith only [hi,hC,ht]
  apply (le_div_iff₀ (pow_pos hq 7)).2
  simpa only [one_mul] using (pow_le_one₀ hq.le hq1).trans hnum

theorem correction_coefficient_bounds {Kf Kg d C γ r s t q : ℝ}
    (hKf : 0≤Kf) (hfd : Kf≤d) (hgd : Kg≤d) (hC : 0≤C)
    (hq : 0<q) (hq1 : q≤1) (hrs : r-s=q) (hst : s-t=q) :
    max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤coefficientBudget C γ q*d ∧
    max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)≤coefficientBudget C γ q*d := by
  have hd : 0≤d := hKf.trans hfd
  have hi : 0≤1/|γ| := div_nonneg (by norm_num) (abs_nonneg γ)
  have ht : 0≤|γ| *C^2 := by positivity
  have hnum1 : 64*C+4096*|γ| *C^2≤coefficientNumerator C γ := by
    dsimp [coefficientNumerator]; nlinarith only [hi,hC,ht]
  have hnum2 : 1/|γ|+64*C≤coefficientNumerator C γ := by
    dsimp [coefficientNumerator]; nlinarith only [hi,hC,ht]
  have hnum3 : 1024*C+65536*|γ| *C^2≤coefficientNumerator C γ := by
    dsimp [coefficientNumerator]; nlinarith only [hi,hC,ht]
  have hnum4 : 1024*C+0≤coefficientNumerator C γ := by
    dsimp [coefficientNumerator]; nlinarith only [hi,hC,ht]
  obtain ⟨hu,hv,hua,hva⟩ := equal_loss_formulas (Kf := Kf) (Kg := Kg) (C := C) (γ := γ)
    hrs hst (ne_of_gt hq)
  rw [hu,hv,hua,hva]
  refine ⟨max_le ?_ ?_,max_le ?_ ?_⟩
  · exact two_loss_terms_budget (by positivity) (by positivity) hd hfd hgd hq hq1
      (by norm_num) (by norm_num) hnum1
  · have hh := two_loss_terms_budget (k := 0) (l := 3) hi (show 0≤64*C by positivity)
      hd hfd hgd hq hq1 (by norm_num) (by norm_num) hnum2
    simpa only [coefficientBudget,pow_zero,div_one,one_div,inv_mul_eq_div] using hh
  · exact two_loss_terms_budget (by positivity) (by positivity) hd hfd hgd hq hq1
      (by norm_num) (by norm_num) hnum3
  · have hh := two_loss_terms_budget (k := 4) (l := 0) (show 0≤1024*C by positivity)
      (le_refl (0 : ℝ)) hd hgd hgd hq hq1 (by norm_num) (by norm_num) hnum4
    simpa only [coefficientBudget,zero_mul,zero_div,add_zero] using hh

end ABCFlow.Moser

