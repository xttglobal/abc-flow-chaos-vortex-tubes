/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserInputLipschitz

/-! Explicit scalar witnesses for the already proved actual derivative bounds.
These bounds use the same correction and original input families. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser

theorem correction_derivative_budget {Kf Kg C γ r s t J d R : ℝ}
    (hJ : 0≤J) (hd : 0≤d) (hR : 0<R) (hR1 : R≤1)
    (ha : max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)≤J*d)
    (hv : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤J*d) :
    correctionDerivativeBound Kf Kg C γ r s t (R/4)≤5*J*d/R := by
  have hη : 0<R/4 := by positivity
  have hj : J*d≤J*d/R := (le_div_iff₀ hR).2 (by nlinarith [mul_nonneg hJ hd])
  have hrow (a v : ℝ) (ha : a≤J*d) (hv : v≤J*d) : a+v/(R/4)≤5*J*d/R := by
    calc
      _≤J*d+J*d/(R/4) := add_le_add ha (div_le_div_of_nonneg_right hv hη.le)
      _≤J*d/R+J*d/(R/4) := add_le_add hj le_rfl
      _=5*J*d/R := by ring
  exact max_le (hrow _ _ ((le_max_left _ _).trans ha) ((le_max_left _ _).trans hv))
    (hrow _ _ ((le_max_right _ _).trans ha) ((le_max_right _ _).trans hv))

theorem input_derivative_budget {Kf Kg d δ R : ℝ}
    (hd : 0≤d) (hf : Kf≤d) (hg : Kg≤d) (hR : 0<R) (hδ : R/4≤δ) :
    inputDerivativeBound Kf Kg δ (R/4)≤8*d/R := by
  have hη : 0<R/4 := by positivity
  have hδ0 : 0<δ := hη.trans_le hδ
  have hrow (K : ℝ) (hK : K≤d) : K/δ+K/(R/4)≤8*d/R := by
    calc
      _≤d/δ+d/(R/4) := add_le_add (div_le_div_of_nonneg_right hK hδ0.le)
        (div_le_div_of_nonneg_right hK hη.le)
      _≤d/(R/4)+d/(R/4) := add_le_add (div_le_div_of_nonneg_left hd hη hδ) le_rfl
      _=8*d/R := by ring
  exact max_le (hrow Kf hf) (hrow Kg hg)

theorem derivative_budget_witnesses {Kf Kg C γ r s t J d R δ : ℝ}
    (hJ : 0≤J) (hd : 0≤d) (hR : 0<R) (hR1 : R≤1)
    (ha : max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)≤J*d)
    (hv : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤J*d)
    (hf : Kf≤d) (hg : Kg≤d) (hδ : R/4≤δ) :
    ∃ κ ℓ : ℝ≥0, (κ : ℝ)=5*J*d/R ∧ (ℓ : ℝ)=8*d/R ∧
      correctionDerivativeBound Kf Kg C γ r s t (R/4)≤(κ : ℝ) ∧
      inputDerivativeBound Kf Kg δ (R/4)≤(ℓ : ℝ) := by
  exact ⟨⟨5*J*d/R,by positivity⟩,⟨8*d/R,by positivity⟩,rfl,rfl,
    correction_derivative_budget hJ hd hR hR1 ha hv,
    input_derivative_budget hd hf hg hR hδ⟩

end ABCFlow.Moser

