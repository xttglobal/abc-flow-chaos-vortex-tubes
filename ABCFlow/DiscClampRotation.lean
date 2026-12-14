/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialDiskSeparation

/-! Elementary coordinates for the closed disc and its Alexander isotopy. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.DiscGeometry

abbrev Disc := Metric.closedBall (0 : ℂ) 1
def center : Disc := ⟨0,by simp⟩
def boundary (w : Circle) : Disc := ⟨(w : ℂ),by simp [Metric.mem_closedBall]⟩

theorem norm_le (z : Disc) : ‖(z : ℂ)‖≤1 := by
  simpa only [Metric.mem_closedBall,dist_zero_right] using z.property

theorem exists_boundary {z : Disc} (hz : ‖(z : ℂ)‖=1) : ∃ w : Circle, boundary w=z :=
  ⟨⟨(z : ℂ),mem_sphere_zero_iff_norm.mpr hz⟩,Subtype.ext rfl⟩

theorem clamp_norm_le (z : ℂ) : ‖(max 1 ‖z‖)⁻¹ • z‖≤1 := by
  have hp : 0 < max 1 ‖z‖ := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hp),inv_mul_eq_div]
  exact (div_le_one hp).mpr (le_max_right _ _)

def clamp (z : ℂ) : Disc :=
  ⟨(max 1 ‖z‖)⁻¹ • z,by simpa only [Metric.mem_closedBall,dist_zero_right] using clamp_norm_le z⟩

theorem clamp_continuous : Continuous clamp := by
  have hc : Continuous (fun z : ℂ => (max 1 ‖z‖)⁻¹ • z) :=
    ((continuous_const.max continuous_norm).inv₀
      (fun z => (lt_of_lt_of_le zero_lt_one (le_max_left 1 ‖z‖)).ne')).smul continuous_id
  exact hc.subtype_mk _

theorem clamp_of_norm_le {z : ℂ} (hz : ‖z‖≤1) : (clamp z : ℂ)=z := by
  simp only [clamp,max_eq_left hz,inv_one,one_smul]

theorem clamp_norm_of_le_norm {z : ℂ} (hz : 1≤‖z‖) : ‖(clamp z : ℂ)‖=1 := by
  have hp : 0<‖z‖ := lt_of_lt_of_le zero_lt_one hz
  simp only [clamp,max_eq_right hz,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hp),inv_mul_cancel₀ hp.ne']

def rotate (w : Circle) : Disc ≃ₜ Disc where
  toFun z := ⟨(z : ℂ)*(w : ℂ),by
    simpa only [Metric.mem_closedBall,dist_zero_right,norm_mul,Circle.norm_coe,mul_one] using norm_le z⟩
  invFun z := ⟨(z : ℂ)*((w⁻¹ : Circle) : ℂ),by
    simpa only [Metric.mem_closedBall,dist_zero_right,norm_mul,Circle.norm_coe,mul_one] using norm_le z⟩
  left_inv z := by apply Subtype.ext; simp
  right_inv z := by apply Subtype.ext; simp
  continuous_toFun := (continuous_subtype_val.mul_const (w : ℂ)).subtype_mk _
  continuous_invFun := (continuous_subtype_val.mul_const ((w⁻¹ : Circle) : ℂ)).subtype_mk _

theorem rotate_apply (w : Circle) (z : Disc) : ((rotate w z) : ℂ)=(z : ℂ)*(w : ℂ) := rfl
theorem rotate_symm (w : Circle) : (rotate w).symm=rotate w⁻¹ := by
  ext z
  rfl

theorem rotate_center (w : Circle) : rotate w center=center := by
  apply Subtype.ext
  exact zero_mul _

theorem rotate_boundary (v w : Circle) : rotate v (boundary w)=boundary (w*v) := rfl

theorem rotate_one : rotate 1=Homeomorph.refl Disc := by
  ext z
  exact mul_one _

theorem rotate_trans (v w : Circle) : (rotate v).trans (rotate w)=rotate (v*w) := by
  ext z
  exact mul_assoc _ _ _

theorem rotate_joint_continuous : Continuous (fun p : Circle × Disc => rotate p.1 p.2) :=
  ((continuous_subtype_val.comp continuous_snd).mul
    (continuous_subtype_val.comp continuous_fst)).subtype_mk _

theorem rotate_exp_joint_continuous : Continuous (fun p : ℝ × Disc => rotate (Circle.exp p.1) p.2) :=
  rotate_joint_continuous.comp ((Circle.exp.continuous.comp continuous_fst).prodMk continuous_snd)

end ABCFlow.DiscGeometry
