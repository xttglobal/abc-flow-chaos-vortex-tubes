/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofLevels

/-! Corrected constant-mean coordinates on the original actual closed strip.
Their fibers are exactly the existing physical seam fibers. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

def height (p : D.closedStrip) : ℝ := (p.val.2+Q.transfer p.val.1)/Q.mean

theorem height_mul_mean (p : D.closedStrip) :
    Q.height p*Q.mean=p.val.2+Q.transfer p.val.1 :=
  div_mul_cancel₀ _ Q.mean_pos.ne'

def coordinates (p : D.closedStrip) : Circle × AddCircle (1 : ℝ) :=
  (p.val.1*Circle.exp (ω*Q.height p),(Q.height p : AddCircle (1 : ℝ)))

theorem height_continuous : Continuous Q.height :=
  ((continuous_snd.comp continuous_subtype_val).add
    (Q.transfer_continuous.comp (continuous_fst.comp continuous_subtype_val))).div_const _

theorem coordinates_continuous : Continuous Q.coordinates :=
  ((continuous_fst.comp continuous_subtype_val).mul
    (Circle.exp.continuous.comp (Q.height_continuous.const_mul ω))).prodMk
      ((AddCircle.continuous_mk' (1 : ℝ)).comp Q.height_continuous)

theorem coordinates_eq_of_level (p q : D.closedStrip) (n : ℤ)
    (hb : q.val.1=Q.rotate n p.val.1)
    (ht : p.val.2=q.val.2+Q.level p.val.1 n) :
    Q.coordinates p=Q.coordinates q := by
  have ha : Q.height p=Q.height q+(n : ℝ) := by
    have hp := Q.height_mul_mean p
    have hq := Q.height_mul_mean q
    dsimp [level] at ht
    rw [← hb] at ht
    nlinarith [Q.mean_pos]
  apply Prod.ext
  · change p.val.1*Circle.exp (ω*Q.height p)=q.val.1*Circle.exp (ω*Q.height q)
    rw [ha,hb]
    simp only [rotate]
    rw [mul_assoc,← Circle.exp_add]
    congr 2
    ring
  · change (Q.height p : AddCircle (1 : ℝ))=(Q.height q : AddCircle (1 : ℝ))
    have hn : ((n : ℝ) : AddCircle (1 : ℝ))=0 :=
      (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨n,by simp [zsmul_eq_mul]⟩
    rw [ha,AddCircle.coe_add,hn,add_zero]

theorem coordinates_eq_iff (p q : D.closedStrip) :
    Q.coordinates p=Q.coordinates q ↔ D.seamRel p q := by
  constructor
  · intro he
    have hf := congrArg Prod.fst he
    have hv := congrArg Prod.snd he
    change p.val.1*Circle.exp (ω*Q.height p)=q.val.1*Circle.exp (ω*Q.height q) at hf
    change (Q.height p : AddCircle (1 : ℝ))=(Q.height q : AddCircle (1 : ℝ)) at hv
    obtain ⟨n,hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp
      (show ((Q.height p-Q.height q : ℝ) : AddCircle (1 : ℝ))=0 by
        rw [AddCircle.coe_sub,hv,sub_self])
    have hdiff : Q.height p-Q.height q=(n : ℝ) := by
      simpa only [zsmul_eq_mul,mul_one] using hn.symm
    have hb : q.val.1=Q.rotate n p.val.1 := by
      have ha : (n : ℝ)*ω+ω*Q.height q=ω*Q.height p := by rw [← hdiff]; ring
      have hh : (p.val.1*Circle.exp ((n : ℝ)*ω))*Circle.exp (ω*Q.height q)=
          q.val.1*Circle.exp (ω*Q.height q) := by
        rw [mul_assoc,← Circle.exp_add,ha]
        exact hf
      exact (mul_right_cancel hh).symm
    apply Q.level_strip_cases p q n hb
    have hp := Q.height_mul_mean p
    have hq := Q.height_mul_mean q
    dsimp [level]
    rw [← hb]
    have hprod := congrArg (fun x : ℝ => x*Q.mean) hdiff
    nlinarith
  · rintro (rfl | h | h)
    · rfl
    · have hh : Q.coordinates q=Q.coordinates p := by
        apply Q.coordinates_eq_of_level q p 1
        · rw [Q.rotate_one]
          exact h.2.2
        · rw [Q.level_one,h.1,h.2.1,zero_add]
      exact hh.symm
    · apply Q.coordinates_eq_of_level p q 1
      · rw [Q.rotate_one]
        exact h.2.2.symm
      · rw [Q.level_one,h.1,h.2.1,zero_add]

theorem coordinates_eq_iff_physical (p q : D.closedStrip) :
    Q.coordinates p=Q.coordinates q ↔ D.stripPoint p=D.stripPoint q :=
  (Q.coordinates_eq_iff p q).trans (D.seamRel_iff_point_eq p q)

end ABCFlow.RotationRoofData

