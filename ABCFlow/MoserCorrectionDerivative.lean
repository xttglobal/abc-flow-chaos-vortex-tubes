/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserParameterCorrection
import ABCFlow.PairDerivativeBounds

/-! Value and actual full joint derivative bounds for the vector correction.
All four scalar partials come from the same constructed correction functions. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

def correction (f g : (ℂ × ℂ) → ℂ) (ω γ : ℝ) (p : ℂ × ℂ) : ℂ × ℂ :=
  (familyU f g ω γ p,familyV f g ω γ p)

def uValue (Kf Kg C γ r s t : ℝ) : ℝ :=
  valueLoss Kf C (r-s)+|γ| * valueLoss (valueLoss Kg C (r-s)) C (s-t)
def vValue (Kf Kg C γ r s : ℝ) : ℝ := Kf/|γ|+valueLoss Kg C (r-s)
def uAngle (Kf Kg C γ r s t : ℝ) : ℝ :=
  derivativeLoss Kf C (r-s)+|γ| * derivativeLoss (valueLoss Kg C (r-s)) C (s-t)
def vAngle (Kg C r s : ℝ) : ℝ := derivativeLoss Kg C (r-s)
def correctionDerivativeBound (Kf Kg C γ r s t η : ℝ) : ℝ :=
  max (uAngle Kf Kg C γ r s t+uValue Kf Kg C γ r s t/η)
    (vAngle Kg C r s+vValue Kf Kg C γ r s/η)

theorem correction_contDiffOn {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s Kf Kg C : ℝ} {P : Set ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C) (hs : 0<s) (hsr : s<r) (hw : r-s≤1) :
    ContDiffOn ℂ 1 (correction f g ω γ) (strip s×ˢP) := by
  have hh := family_correction_contDiffOn (γ := γ) hf hg hP hc hs hsr hw
  exact hh.1.prodMk hh.2

theorem correction_norm {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t Kf Kg C : ℝ} {P : Set ℂ} {p : ℂ × ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hz : |p.1.im|≤t) (hy : p.2∈P) :
    ‖correction f g ω γ p‖≤max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s) := by
  have hb := correction_bounds (γ := γ) (hf.slice hy) (hg.slice hy) hc hs hts hsr hw₁ hw₂ hz
  exact max_le_max hb.1 hb.2.1

theorem correction_fderiv_norm {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t Kf Kg C η : ℝ} {P : Set ℂ} {p : ℂ × ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hz : |p.1.im|≤t) (hη : 0<η) (hball : Metric.closedBall p.2 η⊆P) :
    ‖fderiv ℂ (correction f g ω γ) p‖≤correctionDerivativeBound Kf Kg C γ r s t η := by
  have hy : p.2∈P := hball (Metric.mem_closedBall_self hη.le)
  have hreg := family_correction_contDiffOn (γ := γ) hf hg hP hc hs hsr hw₁
  have hn := ((strip_open s).prod hP).mem_nhds ⟨hz.trans_lt hts,hy⟩
  have hdu := hreg.1.differentiableOn_one.differentiableAt hn
  have hdv := hreg.2.differentiableOn_one.differentiableAt hn
  have hx := correction_bounds (γ := γ) (hf.slice hy) (hg.slice hy) hc hs hts hsr hw₁ hw₂ hz
  have hparam := family_parameter_deriv_bounds (γ := γ) hf hg hP hc hs hts hsr hw₁ hw₂ hz hη hball
  exact PairDerivative.norm_pair_fderiv_le hdu hdv hx.2.2.1 hparam.1 hx.2.2.2 hparam.2

end ABCFlow.Moser

