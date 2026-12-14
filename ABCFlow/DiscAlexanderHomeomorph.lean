/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DiscAlexanderValue

/-! An explicit Alexander family with a jointly continuous inverse family.
The ambient inverse identity does not assume radial preservation. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.DiscGeometry

theorem boundary_fixed_symm (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    (w : Circle) : q.symm (boundary w)=boundary w := by
  apply q.injective
  rw [Homeomorph.apply_symm_apply,hb]

theorem alexander_left_inverse (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    {s : ℝ} (hs : 0≤s) (z : ℂ) : alexanderValue q.symm s (alexanderValue q s z)=z := by
  rcases hs.eq_or_lt with he | hp
  · rw [← he,alexander_zero,alexander_zero]
  · by_cases hz : ‖z‖≤s
    · have hi : ‖s⁻¹ • z‖≤1 := by rw [norm_inv_smul hp]; exact (div_le_one hp).mpr hz
      rw [alexander_inner q.symm hp (alexander_inner_norm_le q hp hz),
        alexander_inner q hp hz,smul_smul,inv_mul_cancel₀ hp.ne',one_smul,
        clamp_coe,Homeomorph.symm_apply_apply,clamp_of_norm_le hi,
        smul_smul,mul_inv_cancel₀ hp.ne',one_smul]
    · have ho : s≤‖z‖ := le_of_lt (lt_of_not_ge hz)
      rw [alexander_outer q hb hp ho,alexander_outer q.symm (boundary_fixed_symm q hb) hp ho]

theorem alexander_right_inverse (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    {s : ℝ} (hs : 0≤s) (z : ℂ) : alexanderValue q s (alexanderValue q.symm s z)=z := by
  simpa only [Homeomorph.symm_symm] using alexander_left_inverse q.symm (boundary_fixed_symm q hb) hs z

def alexanderHomeomorph (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    (s : Icc (0 : ℝ) 1) : Disc ≃ₜ Disc where
  toFun z := ⟨alexanderValue q s z,alexander_mem q hb s.property z⟩
  invFun z := ⟨alexanderValue q.symm s z,alexander_mem q.symm (boundary_fixed_symm q hb) s.property z⟩
  left_inv z := Subtype.ext (alexander_left_inverse q hb s.property.1 z)
  right_inv z := Subtype.ext (alexander_right_inverse q hb s.property.1 z)
  continuous_toFun := ((alexander_joint_continuous q).comp
    (continuous_const.prodMk continuous_subtype_val)).subtype_mk _
  continuous_invFun := ((alexander_joint_continuous q.symm).comp
    (continuous_const.prodMk continuous_subtype_val)).subtype_mk _

theorem alexander_homeomorph_joint_continuous (q : Disc ≃ₜ Disc)
    (hb : ∀ w, q (boundary w)=boundary w) :
    Continuous (fun p : Icc (0 : ℝ) 1 × Disc => alexanderHomeomorph q hb p.1 p.2) :=
  ((alexander_joint_continuous q).comp
    ((continuous_subtype_val.comp continuous_fst).prodMk
      (continuous_subtype_val.comp continuous_snd))).subtype_mk _

theorem alexander_homeomorph_inverse_joint_continuous (q : Disc ≃ₜ Disc)
    (hb : ∀ w, q (boundary w)=boundary w) :
    Continuous (fun p : Icc (0 : ℝ) 1 × Disc => (alexanderHomeomorph q hb p.1).symm p.2) :=
  ((alexander_joint_continuous q.symm).comp
    ((continuous_subtype_val.comp continuous_fst).prodMk
      (continuous_subtype_val.comp continuous_snd))).subtype_mk _

theorem alexander_homeomorph_zero (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w) :
    alexanderHomeomorph q hb ⟨0,by simp⟩=Homeomorph.refl Disc := by
  apply Homeomorph.ext
  intro z
  exact Subtype.ext (alexander_zero q z)

theorem alexander_homeomorph_one (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w) :
    alexanderHomeomorph q hb ⟨1,by simp⟩=q := by
  apply Homeomorph.ext
  intro z
  exact Subtype.ext (alexander_one q z)

theorem alexander_homeomorph_boundary (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    (s : Icc (0 : ℝ) 1) (w : Circle) : alexanderHomeomorph q hb s (boundary w)=boundary w := by
  apply Subtype.ext
  change alexanderValue q (s : ℝ) (w : ℂ)=(w : ℂ)
  rcases s.property.1.eq_or_lt with he | hp
  · rw [← he,alexander_zero]
  · exact alexander_outer q hb hp (by simpa only [Circle.norm_coe] using s.property.2)

theorem alexander_homeomorph_center (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    (hq : q center=center) (s : Icc (0 : ℝ) 1) : alexanderHomeomorph q hb s center=center :=
  Subtype.ext (alexander_center q hq s)

end ABCFlow.DiscGeometry
