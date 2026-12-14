/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAngleEstimate
import ABCFlow.MoserResidualEstimate

/-! Insert the actual integrable shear between translation and conjugate.
Its displacement costs only the angle derivative bound of the correction. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

def shearMap (ν γ : ℝ) (p : ℂ × ℂ) : ℂ × ℂ :=
  (p.1+(ν : ℂ)+(γ : ℂ)*p.2,p.2)

theorem shear_mem_polydomain {ν γ α β t b c : ℝ} {p : ℂ × ℂ}
    (hp : p∈polydomain α β (c : ℂ)) (ha : α+|γ| * β≤t) (hb : β≤b) :
    shearMap ν γ p∈polydomain t b (c : ℂ) := by
  have hd : ‖p.2-(c : ℂ)‖<β := by
    simpa only [Metric.mem_ball,dist_eq_norm] using hp.2
  have hi : |p.2.im|≤β := by
    have hh := (Complex.abs_im_le_norm (p.2-(c : ℂ))).trans hd.le
    simpa only [Complex.sub_im,Complex.ofReal_im,sub_zero] using hh
  constructor
  · change |(p.1+(ν : ℂ)+(γ : ℂ)*p.2).im|<t
    simp only [Complex.add_im,Complex.mul_im,Complex.ofReal_im,Complex.ofReal_re,
      zero_mul,add_zero]
    apply lt_of_lt_of_le _ ha
    apply (abs_add_le _ _).trans_lt
    rw [abs_mul]
    exact add_lt_add_of_lt_of_le hp.1 (mul_le_mul_of_nonneg_left hi (abs_nonneg γ))
  · exact Metric.ball_subset_ball hb hp.2

theorem shear_translate_difference {ν γ ω c : ℝ} (hω : ω=ν+γ*c) (p : ℂ × ℂ) :
    (shearMap ν γ p).1-(translate ω p).1=(γ : ℂ)*(p.2-(c : ℂ)) := by
  simp only [shearMap,translate,hω,Complex.ofReal_add,Complex.ofReal_mul]
  ring

theorem shear_residual_displacement {N : (ℂ × ℂ) → ℂ × ℂ} {h : ℂ → ℂ}
    {ν γ Hm : ℝ} {p : ℂ × ℂ} (hh : ‖h p.2‖≤Hm) :
    ‖N p-shearMap ν γ p‖≤‖driftResidual N ν γ h p‖+Hm := by
  have he : N p-shearMap ν γ p=driftResidual N ν γ h p+(0,h p.2) := by
    apply Prod.ext <;> simp [shearMap,driftResidual,angularResidual,radialResidual] <;> ring
  rw [he]
  have hb : ‖((0,h p.2) : ℂ × ℂ)‖≤Hm := by simpa using hh
  exact (norm_add_le _ _).trans (add_le_add (le_refl _) hb)

theorem correction_shear_bound {f g : (ℂ × ℂ) → ℂ}
    {ω γ ν c β r s t Kf Kg C : ℝ} {P : Set ℂ} {p : ℂ × ℂ}
    (hf : StripFamily f r Kf P) (hg : StripFamily g r Kg P) (hc : RotationEstimate ω C)
    (hs : 0<s) (hts : t<s) (hsr : s<r) (hw₁ : r-s≤1) (hw₂ : s-t≤1)
    (hω : ω=ν+γ*c) (hy : p.2∈P)
    (hT : (translate ω p).1∈strip t) (hA : (shearMap ν γ p).1∈strip t)
    (hb : ‖p.2-(c : ℂ)‖≤β) :
    ‖correction f g ω γ (translate ω p)-correction f g ω γ (shearMap ν γ p)‖≤
      max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)*|γ| * β := by
  have hh := correction_angle_norm_sub (γ := γ) hf hg hc hs hts hsr hw₁ hw₂ hy hT hA
  have hbounds := correction_bounds (γ := γ) (hf.slice hy) (hg.slice hy)
    hc hs hts hsr hw₁ hw₂ hT.le
  have hA0 : 0≤max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s) :=
    ((norm_nonneg _).trans hbounds.2.2.1).trans (le_max_left _ _)
  change ‖correction f g ω γ (shearMap ν γ p)-correction f g ω γ (translate ω p)‖≤
    max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)*
      ‖(shearMap ν γ p).1-(translate ω p).1‖ at hh
  rw [shear_translate_difference hω,norm_mul,Complex.norm_real,Real.norm_eq_abs] at hh
  rw [norm_sub_rev]
  exact hh.trans (by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left hb (abs_nonneg γ)) hA0)

end ABCFlow.Moser

