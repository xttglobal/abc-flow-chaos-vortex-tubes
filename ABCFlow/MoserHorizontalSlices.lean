/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserRealMaps
import Mathlib.Analysis.Normed.Group.Real

/-! Real horizontal slices of the actual Fourier correction. All scalar bounds
and the literal complex coordinate identity refer to that same correction. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

def realU (f g : (ℂ × ℂ) → ℂ) (ω γ y x : ℝ) : ℝ :=
  (correction f g ω γ ((x : ℂ),(y : ℂ))).1.re

def realV (f g : (ℂ × ℂ) → ℂ) (ω γ y x : ℝ) : ℝ :=
  (correction f g ω γ ((x : ℂ),(y : ℂ))).2.re

theorem horizontal_mem {t b c y : ℝ} (ht : 0<t)
    (hy : (y : ℂ)∈Metric.ball (c : ℂ) b) (x : ℝ) :
    ((x : ℂ),(y : ℂ))∈polydomain t b (c : ℂ) :=
  ⟨by simpa [strip] using ht,hy⟩

theorem component_real_lipschitz {H : (ℂ × ℂ) → ℂ × ℂ}
    {t b c y : ℝ} {κ : ℝ≥0}
    (hH : LipschitzOnWith κ H (polydomain t b (c : ℂ))) (ht : 0<t)
    (hy : (y : ℂ)∈Metric.ball (c : ℂ) b) :
    LipschitzWith κ (fun x : ℝ => (H ((x : ℂ),(y : ℂ))).1.re) ∧
    LipschitzWith κ (fun x : ℝ => (H ((x : ℂ),(y : ℂ))).2.re) := by
  have hb (x x' : ℝ) :
      ‖H ((x : ℂ),(y : ℂ))-H ((x' : ℂ),(y : ℂ))‖≤(κ : ℝ)*‖x-x'‖ := by
    have hh := lipschitzOnWith_iff_norm_sub_le.mp hH
      (horizontal_mem ht hy x) (horizontal_mem ht hy x')
    have hd : ‖((x : ℂ),(y : ℂ))-((x' : ℂ),(y : ℂ))‖=‖x-x'‖ := by
      change max ‖(x : ℂ)-(x' : ℂ)‖ ‖(y : ℂ)-(y : ℂ)‖=‖x-x'‖
      rw [sub_self,norm_zero,max_eq_left (norm_nonneg _),← Complex.ofReal_sub,
        Complex.norm_real]
    rwa [hd] at hh
  constructor
  · apply lipschitzWith_iff_norm_sub_le.mpr
    intro x x'
    have hh := (Complex.abs_re_le_norm
      ((H ((x : ℂ),(y : ℂ))-H ((x' : ℂ),(y : ℂ))).1)).trans
      ((norm_fst_le _).trans (hb x x'))
    change |((H ((x : ℂ),(y : ℂ))).1-(H ((x' : ℂ),(y : ℂ))).1).re|≤(κ : ℝ)*‖x-x'‖ at hh
    simpa only [Real.norm_eq_abs,Complex.sub_re] using hh
  · apply lipschitzWith_iff_norm_sub_le.mpr
    intro x x'
    have hh := (Complex.abs_re_le_norm
      ((H ((x : ℂ),(y : ℂ))-H ((x' : ℂ),(y : ℂ))).2)).trans
      ((norm_snd_le _).trans (hb x x'))
    change |((H ((x : ℂ),(y : ℂ))).2-(H ((x' : ℂ),(y : ℂ))).2).re|≤(κ : ℝ)*‖x-x'‖ at hh
    simpa only [Real.norm_eq_abs,Complex.sub_re] using hh

theorem real_slices_periodic (f g : (ℂ × ℂ) → ℂ) (ω γ y : ℝ) :
    Function.Periodic (realU f g ω γ y) (2*Real.pi) ∧
    Function.Periodic (realV f g ω γ y) (2*Real.pi) := by
  constructor
  · intro x
    have hh := congrArg (fun p : ℂ × ℂ => p.1.re)
      (correction_deck f g ω γ ((x : ℂ),(y : ℂ)))
    simpa only [realU,translate,Complex.ofReal_add] using hh
  · intro x
    have hh := congrArg (fun p : ℂ × ℂ => p.2.re)
      (correction_deck f g ω γ ((x : ℂ),(y : ℂ)))
    simpa only [realV,translate,Complex.ofReal_add] using hh

theorem real_slices_bounds {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t Kf Kg C y : ℝ} {P : Set ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (ht : 0≤t) (hy : (y : ℂ)∈P) (x : ℝ) :
    |realU f g ω γ y x|≤uValue Kf Kg C γ r s t ∧
    |realV f g ω γ y x|≤vValue Kf Kg C γ r s := by
  have hz : |(x : ℂ).im|≤t := by simpa using ht
  have hh := correction_bounds (γ := γ) (hf.slice hy) (hg.slice hy)
    hc hs hts hsr hw₁ hw₂ hz
  exact ⟨(Complex.abs_re_le_norm _).trans hh.1,
    (Complex.abs_re_le_norm _).trans hh.2.1⟩

theorem real_slices_lipschitz {f g : (ℂ × ℂ) → ℂ}
    {ω γ r s t b c Kf Kg C η y : ℝ} {P : Set ℂ} {κ : ℝ≥0}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P)
    (hP : IsOpen P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hη : 0<η) (hball : Metric.closedBall (c : ℂ) (b+η)⊆P)
    (hbound : correctionDerivativeBound Kf Kg C γ r s t η≤(κ : ℝ))
    (ht : 0<t) (hy : (y : ℂ)∈Metric.ball (c : ℂ) b) :
    LipschitzWith κ (realU f g ω γ y) ∧ LipschitzWith κ (realV f g ω γ y) :=
  component_real_lipschitz
    (correction_lipschitz hf hg hP hc hs hts hsr hw₁ hw₂ hη hball hbound) ht hy

theorem changeMap_real_coordinates {f g : (ℂ × ℂ) → ℂ} {r ω γ y : ℝ} {P : Set ℂ}
    (hf : RealOn f (strip r×ˢP)) (hg : RealOn g (strip r×ˢP)) (hr : 0<r)
    (hy : (y : ℂ)∈P) (x : ℝ) :
    changeMap f g ω γ ((x : ℂ),(y : ℂ))=
      (((x+realU f g ω γ y x : ℝ) : ℂ),((y+realV f g ω γ y x : ℝ) : ℂ)) := by
  have hh := (RealPair.imag_eq_zero_iff _).mp
    (correction_real (ω := ω) (γ := γ) hf hg hr hy (RealPair.real_point x y))
  apply Prod.ext <;> apply Complex.ext <;>
    simp [changeMap,realU,realV,hh.1,hh.2]

end ABCFlow.Moser

