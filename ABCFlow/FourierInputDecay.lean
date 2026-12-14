/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicContour

/-! Exponential decay of the actual integral coefficients of a bounded
holomorphic strip-periodic function, including the original open-strip width. -/
set_option autoImplicit false
noncomputable section
open Complex Filter
open scoped Topology

namespace ABCFlow.Cohomological

theorem fourierInputCoeff_norm_shift {f : ℂ → ℂ} {r K y : ℝ}
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hbound : ∀ z∈strip r, ‖f z‖≤K) (hy : |y|<r) (k : ℤ) :
    ‖fourierInputCoeff f k‖≤K*Real.exp ((k : ℝ)*y) := by
  rw [fourierInputCoeff_shift hf hp hy k,norm_smul,Real.norm_eq_abs,
    abs_of_pos (by positivity : 0<(1/(2*Real.pi) : ℝ))]
  have hb (x : ℝ) :
      ‖f ((x : ℂ)+(y : ℂ)*I)*mode (-k) ((x : ℂ)+(y : ℂ)*I)‖≤
      K*Real.exp ((k : ℝ)*y) := by
    rw [norm_mul,mode_norm]
    simp only [Int.cast_neg,neg_neg,Complex.add_im,Complex.ofReal_im,
      Complex.mul_im,Complex.ofReal_re,Complex.I_im,Complex.I_re,mul_one,mul_zero,add_zero,zero_add]
    exact mul_le_mul_of_nonneg_right (hbound _ (by simpa [strip] using hy))
      (Real.exp_pos _).le
  have hh := intervalIntegral.norm_integral_le_of_norm_le_const
    (a := 0) (b := 2*Real.pi) (fun x _ => hb x)
  calc
    _ ≤ (1/(2*Real.pi))*(K*Real.exp ((k : ℝ)*y)*|2*Real.pi-0|) :=
      mul_le_mul_of_nonneg_left hh (by positivity)
    _ = _ := by rw [sub_zero,abs_of_pos Real.two_pi_pos]; field_simp

theorem fourierInputCoeff_decay_inner {f : ℂ → ℂ} {r K s : ℝ}
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hbound : ∀ z∈strip r, ‖f z‖≤K) (hs : 0≤s) (hsr : s<r) (k : ℤ) :
    ‖fourierInputCoeff f k‖≤K*Real.exp (-s*(k.natAbs : ℝ)) := by
  have habs : (k.natAbs : ℝ)=|(k : ℝ)| := by simp [Nat.cast_natAbs,Int.cast_abs]
  by_cases hk : 0≤(k : ℝ)
  · have hh := fourierInputCoeff_norm_shift hf hp hbound
      (show |-s|<r by simpa [abs_neg,abs_of_nonneg hs] using hsr) k
    have he : (k : ℝ)*(-s)= -s*(k.natAbs : ℝ) := by rw [habs,abs_of_nonneg hk]; ring
    simpa only [he] using hh
  · have hh := fourierInputCoeff_norm_shift hf hp hbound
      (show |s|<r by simpa [abs_of_nonneg hs] using hsr) k
    have he : (k : ℝ)*s= -s*(k.natAbs : ℝ) := by rw [habs,abs_of_neg (lt_of_not_ge hk)]; ring
    simpa only [he] using hh

theorem fourierInputCoeff_decay {f : ℂ → ℂ} {r K : ℝ} (hr : 0<r)
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hbound : ∀ z∈strip r, ‖f z‖≤K) (k : ℤ) :
    ‖fourierInputCoeff f k‖≤K*Real.exp (-r*(k.natAbs : ℝ)) := by
  have hc : Continuous (fun s : ℝ => K*Real.exp (-s*(k.natAbs : ℝ))) := by fun_prop
  apply ge_of_tendsto (hc.continuousAt.tendsto.mono_left
    (show 𝓝[<] r≤𝓝 r from nhdsWithin_le_nhds))
  have hpos : ∀ᶠ s : ℝ in 𝓝[<] r, 0<s :=
    (eventually_gt_nhds hr).filter_mono nhdsWithin_le_nhds
  filter_upwards [self_mem_nhdsWithin,hpos] with s hs hsp
  exact fourierInputCoeff_decay_inner hf hp hbound hsp.le hs k

end ABCFlow.Cohomological

