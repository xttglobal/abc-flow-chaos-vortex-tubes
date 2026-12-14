/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericReturnSuspension
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-! Exact normalized coordinates on a rotation return strip. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow

theorem unit_interval_coe_cases {u v : ℝ} (hu : u ∈ Icc 0 1) (hv : v ∈ Icc 0 1)
    (he : (u : AddCircle (1 : ℝ))=(v : AddCircle (1 : ℝ))) :
    u=v ∨ (u=0 ∧ v=1) ∨ (u=1 ∧ v=0) := by
  have hz : (0 : ℝ) ∈ Ico 0 (0+1 : ℝ) := ⟨le_rfl,by norm_num⟩
  by_cases hu1 : u=1
  · by_cases hv1 : v=1
    · exact Or.inl (hu1.trans hv1.symm)
    · have hv' : v ∈ Ico 0 (0+1 : ℝ) := ⟨hv.1,by simpa using lt_of_le_of_ne hv.2 hv1⟩
      have hv0 : v=0 := (AddCircle.coe_eq_coe_iff_of_mem_Ico hv' hz).mp (by
        simpa only [hu1,AddCircle.coe_period,AddCircle.coe_zero] using he.symm)
      exact Or.inr (Or.inr ⟨hu1,hv0⟩)
  · have hu' : u ∈ Ico 0 (0+1 : ℝ) := ⟨hu.1,by simpa using lt_of_le_of_ne hu.2 hu1⟩
    by_cases hv1 : v=1
    · have hu0 : u=0 := (AddCircle.coe_eq_coe_iff_of_mem_Ico hu' hz).mp (by
        simpa only [hv1,AddCircle.coe_period,AddCircle.coe_zero] using he)
      exact Or.inr (Or.inl ⟨hu0,hv1⟩)
    · have hv' : v ∈ Ico 0 (0+1 : ℝ) := ⟨hv.1,by simpa using lt_of_le_of_ne hv.2 hv1⟩
      exact Or.inl ((AddCircle.coe_eq_coe_iff_of_mem_Ico hu' hv').mp he)

namespace CompactReturnData
variable (D : CompactReturnData Circle)

def fraction (p : D.closedStrip) : ℝ := p.val.2 / D.roof p.val.1

theorem fraction_mem (p : D.closedStrip) : D.fraction p ∈ Icc 0 1 :=
  ⟨div_nonneg p.property.1 (D.roof_pos _).le,(div_le_one (D.roof_pos _)).mpr p.property.2⟩

theorem fraction_mul_roof (p : D.closedStrip) :
    D.fraction p * D.roof p.val.1=p.val.2 := div_mul_cancel₀ _ (D.roof_pos _).ne'

theorem fraction_continuous : Continuous D.fraction :=
  (continuous_snd.comp continuous_subtype_val).div
    (D.roof_continuous.comp (continuous_fst.comp continuous_subtype_val))
    (fun p => (D.roof_pos p.val.1).ne')

theorem fraction_eq_zero_iff (p : D.closedStrip) : D.fraction p=0 ↔ p.val.2=0 := by
  constructor
  · intro h
    rw [← D.fraction_mul_roof p,h,zero_mul]
  · intro h
    simp only [fraction,h,zero_div]

theorem fraction_eq_one_iff (p : D.closedStrip) : D.fraction p=1 ↔ p.val.2=D.roof p.val.1 := by
  constructor
  · intro h
    rw [← D.fraction_mul_roof p,h,one_mul]
  · intro h
    simp only [fraction,h,div_self (D.roof_pos _).ne']

def rotationCoordinates (ω : ℝ) (p : D.closedStrip) : Circle × AddCircle (1 : ℝ) :=
  (p.val.1 * Circle.exp (D.fraction p * ω),(D.fraction p : AddCircle (1 : ℝ)))

theorem rotationCoordinates_continuous (ω : ℝ) : Continuous (D.rotationCoordinates ω) :=
  ((continuous_fst.comp continuous_subtype_val).mul
    (Circle.exp.continuous.comp (D.fraction_continuous.mul_const ω))).prodMk
      ((AddCircle.continuous_mk' (1 : ℝ)).comp D.fraction_continuous)

theorem rotationCoordinates_eq_iff (ω : ℝ)
    (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) (p q : D.closedStrip) :
    D.rotationCoordinates ω p=D.rotationCoordinates ω q ↔ D.seamRel p q := by
  constructor
  · intro he
    have hf := congrArg Prod.fst he
    have ht := congrArg Prod.snd he
    change p.val.1*Circle.exp (D.fraction p*ω)=q.val.1*Circle.exp (D.fraction q*ω) at hf
    rcases unit_interval_coe_cases (D.fraction_mem p) (D.fraction_mem q) ht with h | h | h
    · have hb : p.val.1=q.val.1 := mul_right_cancel (by simpa only [h] using hf)
      have hs : p.val.2=q.val.2 := by
        change p.val.2/D.roof p.val.1=q.val.2/D.roof q.val.1 at h
        rw [← hb] at h
        exact (div_left_inj' (D.roof_pos _).ne').mp h
      exact Or.inl (Subtype.ext (Prod.ext hb hs))
    · refine Or.inr (Or.inl ⟨(D.fraction_eq_zero_iff p).mp h.1,
        (D.fraction_eq_one_iff q).mp h.2,?_⟩)
      rw [hrot]
      simpa only [h.1,h.2,zero_mul,one_mul,Circle.exp_zero,mul_one] using hf
    · refine Or.inr (Or.inr ⟨(D.fraction_eq_one_iff p).mp h.1,
        (D.fraction_eq_zero_iff q).mp h.2,?_⟩)
      rw [hrot]
      simpa only [h.1,h.2,zero_mul,one_mul,Circle.exp_zero,mul_one] using hf
  · rintro (rfl | h | h)
    · rfl
    · have hp := (D.fraction_eq_zero_iff p).mpr h.1
      have hq := (D.fraction_eq_one_iff q).mpr h.2.1
      apply Prod.ext
      · simpa only [rotationCoordinates,hp,hq,zero_mul,one_mul,Circle.exp_zero,mul_one,hrot]
          using h.2.2
      · simp only [rotationCoordinates,hp,hq,AddCircle.coe_zero,AddCircle.coe_period]
    · have hp := (D.fraction_eq_one_iff p).mpr h.1
      have hq := (D.fraction_eq_zero_iff q).mpr h.2.1
      apply Prod.ext
      · simpa only [rotationCoordinates,hp,hq,zero_mul,one_mul,Circle.exp_zero,mul_one,hrot]
          using h.2.2
      · simp only [rotationCoordinates,hp,hq,AddCircle.coe_zero,AddCircle.coe_period]

theorem rotationCoordinates_surjective (ω : ℝ) : Function.Surjective (D.rotationCoordinates ω) := by
  rintro ⟨z,a⟩
  let u := AddCircle.equivIco (1 : ℝ) 0 a
  let w := z*(Circle.exp ((u : ℝ)*ω))⁻¹
  have hu : (u : ℝ) ∈ Icc 0 1 := ⟨u.property.1,by simpa using u.property.2.le⟩
  let p : D.closedStrip := ⟨(w,(u : ℝ)*D.roof w),
    mul_nonneg hu.1 (D.roof_pos w).le,
    (mul_le_mul_of_nonneg_right hu.2 (D.roof_pos w).le).trans_eq (one_mul _)⟩
  have hp : D.fraction p=(u : ℝ) := mul_div_cancel_right₀ _ (D.roof_pos w).ne'
  refine ⟨p,Prod.ext ?_ ?_⟩
  · change w*Circle.exp (D.fraction p*ω)=z
    rw [hp]
    simp [w,mul_assoc]
  · change (D.fraction p : AddCircle (1 : ℝ))=a
    rw [hp]
    exact AddCircle.coe_equivIco

end CompactReturnData
end ABCFlow

