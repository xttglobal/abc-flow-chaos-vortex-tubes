/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DiscClampRotation

/-! A total Alexander formula with uniform control at collapsing time.
Boundary fixation is needed for the outer formula and disc preservation,
but not for joint continuity of this total correction. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.DiscGeometry

theorem clamp_coe (z : Disc) : clamp (z : ℂ)=z := Subtype.ext (clamp_of_norm_le (norm_le z))

def alexanderValue (q : Disc ≃ₜ Disc) (s : ℝ) (z : ℂ) : ℂ :=
  z+s • ((q (clamp (s⁻¹ • z)) : ℂ)-(clamp (s⁻¹ • z) : ℂ))

theorem alexander_zero (q : Disc ≃ₜ Disc) (z : ℂ) : alexanderValue q 0 z=z := by
  simp [alexanderValue]

theorem alexander_correction_bound (q : Disc ≃ₜ Disc) (s : ℝ) (z : ℂ) :
    ‖alexanderValue q s z-z‖≤2*|s| := by
  rw [alexanderValue,add_sub_cancel_left,norm_smul,Real.norm_eq_abs]
  have hb : ‖(q (clamp (s⁻¹ • z)) : ℂ)-(clamp (s⁻¹ • z) : ℂ)‖≤2 :=
    (norm_sub_le _ _).trans (by linarith [norm_le (q (clamp (s⁻¹ • z))),norm_le (clamp (s⁻¹ • z))])
  calc _ ≤ |s| * 2 := mul_le_mul_of_nonneg_left hb (abs_nonneg s)
       _ = 2*|s| := mul_comm _ _

theorem alexander_joint_continuous (q : Disc ≃ₜ Disc) :
    Continuous (fun p : ℝ × ℂ => alexanderValue q p.1 p.2) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  by_cases hs : p.1=0
  · have ht : Tendsto (fun v : ℝ × ℂ => 2*|v.1|) (𝓝 p) (𝓝 0) := by
      have hcont : Continuous (fun v : ℝ × ℂ => (2 : ℝ)*|v.1|) := continuous_fst.abs.const_mul 2
      simpa only [hs,abs_zero,mul_zero] using hcont.tendsto p
    have hc := squeeze_zero_norm (fun v : ℝ × ℂ => alexander_correction_bound q v.1 v.2) ht
    simpa only [ContinuousAt,sub_add_cancel,zero_add,hs,alexander_zero] using hc.add continuousAt_snd
  · have hc : ContinuousAt (fun v : ℝ × ℂ => clamp (v.1⁻¹ • v.2)) p :=
      clamp_continuous.continuousAt.comp ((continuousAt_fst.inv₀ hs).smul continuousAt_snd)
    exact continuousAt_snd.add (continuousAt_fst.smul
      (((continuous_subtype_val.comp q.continuous).continuousAt.comp hc).sub
        (continuous_subtype_val.continuousAt.comp hc)))

theorem norm_inv_smul {s : ℝ} (hs : 0<s) (z : ℂ) : ‖s⁻¹ • z‖=‖z‖/s := by
  rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hs),inv_mul_eq_div]

theorem alexander_inner (q : Disc ≃ₜ Disc) {s : ℝ} (hs : 0<s) {z : ℂ} (hz : ‖z‖≤s) :
    alexanderValue q s z=s • (q (clamp (s⁻¹ • z)) : ℂ) := by
  have hi : ‖s⁻¹ • z‖≤1 := by rw [norm_inv_smul hs]; exact (div_le_one hs).mpr hz
  rw [alexanderValue,clamp_of_norm_le hi,smul_sub,smul_smul,mul_inv_cancel₀ hs.ne',one_smul]
  abel

theorem alexander_outer (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    {s : ℝ} (hs : 0<s) {z : ℂ} (hz : s≤‖z‖) : alexanderValue q s z=z := by
  have hi : 1≤‖s⁻¹ • z‖ := by rw [norm_inv_smul hs]; exact (one_le_div hs).mpr hz
  obtain ⟨w,hw⟩ := exists_boundary (clamp_norm_of_le_norm hi)
  have hfix : q (clamp (s⁻¹ • z))=clamp (s⁻¹ • z) := by rw [← hw,hb]
  simp only [alexanderValue,hfix,sub_self,smul_zero,add_zero]

theorem alexander_inner_norm_le (q : Disc ≃ₜ Disc) {s : ℝ} (hs : 0<s)
    {z : ℂ} (hz : ‖z‖≤s) : ‖alexanderValue q s z‖≤s := by
  rw [alexander_inner q hs hz,norm_smul,Real.norm_eq_abs,abs_of_pos hs]
  simpa only [mul_one] using mul_le_mul_of_nonneg_left (norm_le (q (clamp (s⁻¹ • z)))) hs.le

theorem alexander_mem (q : Disc ≃ₜ Disc) (hb : ∀ w, q (boundary w)=boundary w)
    {s : ℝ} (hs : s∈Icc (0 : ℝ) 1) (z : Disc) : alexanderValue q s z∈Disc := by
  rw [Metric.mem_closedBall,dist_zero_right]
  rcases hs.1.eq_or_lt with he | hp
  · rw [← he,alexander_zero]
    exact norm_le z
  · by_cases hz : ‖(z : ℂ)‖≤s
    · exact (alexander_inner_norm_le q hp hz).trans hs.2
    · rw [alexander_outer q hb hp (le_of_lt (lt_of_not_ge hz))]
      exact norm_le z

theorem alexander_one (q : Disc ≃ₜ Disc) (z : Disc) : alexanderValue q 1 z=(q z : ℂ) := by
  rw [alexander_inner q zero_lt_one (norm_le z)]
  simp only [inv_one,one_smul,clamp_coe]

theorem alexander_center (q : Disc ≃ₜ Disc) (hq : q center=center) (s : ℝ) :
    alexanderValue q s 0=0 := by
  have hc : clamp 0=center := Subtype.ext (clamp_of_norm_le (by simp))
  simp only [alexanderValue,smul_zero,hc,hq,sub_self,smul_zero,add_zero]

end ABCFlow.DiscGeometry
