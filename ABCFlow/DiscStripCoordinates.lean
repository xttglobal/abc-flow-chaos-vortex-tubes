/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericReturnFraction
import ABCFlow.DiscRotationIsotopy
import ABCFlow.RotationStripCoordinates

/-! Coordinates on the complete physical disc-return strip. Exact fibers
are the physical seam relation, including both endpoint representatives. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow
namespace DiscGeometry.RotatingIsotopy
variable {f : Disc ≃ₜ Disc} {ω : ℝ} (J : RotatingIsotopy f ω)

theorem map_eq_center_iff (s : Icc (0 : ℝ) 1) (x : Disc) : J.map s x=center ↔ x=center := by
  constructor
  · intro h
    exact (J.map s).injective (h.trans (J.fixes_center s).symm)
  · rintro rfl
    exact J.fixes_center s

theorem map_mem_boundary_iff (s : Icc (0 : ℝ) 1) (x : Disc) :
    J.map s x ∈ range boundary ↔ x ∈ range boundary := by
  constructor
  · rintro ⟨v,hv⟩
    let w := v*(Circle.exp ((s : ℝ)*ω))⁻¹
    have hw : J.map s (boundary w)=J.map s x := by
      rw [J.on_boundary]
      simpa only [w,inv_mul_cancel_right] using hv
    exact ⟨w,(J.map s).injective hw⟩
  · rintro ⟨w,rfl⟩
    exact ⟨w*Circle.exp ((s : ℝ)*ω),(J.on_boundary s w).symm⟩
end DiscGeometry.RotatingIsotopy

namespace CompactReturnData
open DiscGeometry
variable (D : CompactReturnData Disc) {ω : ℝ} (J : RotatingIsotopy D.baseMap ω)

def discCoordinates (p : D.closedStrip) : Disc × AddCircle (1 : ℝ) :=
  (J.map (D.fractionPoint p) p.val.1,(D.normalizedFraction p : AddCircle (1 : ℝ)))

theorem discCoordinates_continuous : Continuous (D.discCoordinates J) :=
  (J.joint.comp (D.fractionPoint_continuous.prodMk
    (continuous_fst.comp continuous_subtype_val))).prodMk
      ((AddCircle.continuous_mk' (1 : ℝ)).comp D.normalizedFraction_continuous)

theorem discCoordinates_zero (p : D.closedStrip) (hp : p.val.2=0) :
    D.discCoordinates J p=(p.val.1,0) := by
  have hf := (D.normalizedFraction_eq_zero_iff p).mpr hp
  have hs : D.fractionPoint p=⟨0,by simp⟩ := Subtype.ext hf
  simp only [discCoordinates,hs,J.initial,Homeomorph.refl_apply,hf,AddCircle.coe_zero,id_eq]

theorem discCoordinates_one (p : D.closedStrip) (hp : p.val.2=D.roof p.val.1) :
    D.discCoordinates J p=(D.baseMap p.val.1,0) := by
  have hf := (D.normalizedFraction_eq_one_iff p).mpr hp
  have hs : D.fractionPoint p=⟨1,by simp⟩ := Subtype.ext hf
  simp only [discCoordinates,hs,J.terminal,hf,AddCircle.coe_period]

theorem discCoordinates_eq_iff (p q : D.closedStrip) :
    D.discCoordinates J p=D.discCoordinates J q ↔ D.seamRel p q := by
  constructor
  · intro he
    have hf := congrArg Prod.fst he
    have ht := congrArg Prod.snd he
    change J.map (D.fractionPoint p) p.val.1=J.map (D.fractionPoint q) q.val.1 at hf
    rcases unit_interval_coe_cases (D.normalizedFraction_mem p) (D.normalizedFraction_mem q) ht with h | h | h
    · have hs : D.fractionPoint p=D.fractionPoint q := Subtype.ext h
      rw [hs] at hf
      have hb := (J.map (D.fractionPoint q)).injective hf
      have htime : p.val.2=q.val.2 := by
        calc p.val.2 = D.normalizedFraction p*D.roof p.val.1 := (D.normalizedFraction_mul_roof p).symm
             _ = D.normalizedFraction q*D.roof q.val.1 := by rw [h,hb]
             _ = q.val.2 := D.normalizedFraction_mul_roof q
      exact Or.inl (Subtype.ext (Prod.ext hb htime))
    · have hp := (D.normalizedFraction_eq_zero_iff p).mp h.1
      have hq := (D.normalizedFraction_eq_one_iff q).mp h.2
      rw [D.discCoordinates_zero J p hp,D.discCoordinates_one J q hq] at he
      exact Or.inr (Or.inl ⟨hp,hq,congrArg Prod.fst he⟩)
    · have hp := (D.normalizedFraction_eq_one_iff p).mp h.1
      have hq := (D.normalizedFraction_eq_zero_iff q).mp h.2
      rw [D.discCoordinates_one J p hp,D.discCoordinates_zero J q hq] at he
      exact Or.inr (Or.inr ⟨hp,hq,congrArg Prod.fst he⟩)
  · rintro (rfl | h | h)
    · rfl
    · rw [D.discCoordinates_zero J p h.1,D.discCoordinates_one J q h.2.1]
      exact Prod.ext h.2.2 rfl
    · rw [D.discCoordinates_one J p h.1,D.discCoordinates_zero J q h.2.1]
      exact Prod.ext h.2.2 rfl

theorem discCoordinates_surjective : Function.Surjective (D.discCoordinates J) := by
  rintro ⟨z,a⟩
  let u := AddCircle.equivIco (1 : ℝ) 0 a
  have hu : (u : ℝ) ∈ Icc 0 1 := ⟨u.property.1,by simpa using u.property.2.le⟩
  let s : Icc (0 : ℝ) 1 := ⟨(u : ℝ),hu⟩
  let w := (J.map s).symm z
  let p : D.closedStrip := ⟨(w,(u : ℝ)*D.roof w),
    mul_nonneg hu.1 (D.roof_pos w).le,
    (mul_le_mul_of_nonneg_right hu.2 (D.roof_pos w).le).trans_eq (one_mul _)⟩
  have hp : D.normalizedFraction p=(u : ℝ) := mul_div_cancel_right₀ _ (D.roof_pos w).ne'
  have hs : D.fractionPoint p=s := Subtype.ext hp
  refine ⟨p,Prod.ext ?_ ?_⟩
  · change J.map (D.fractionPoint p) w=z
    rw [hs]
    exact (J.map s).apply_symm_apply z
  · change (D.normalizedFraction p : AddCircle (1 : ℝ))=a
    rw [hp]
    exact AddCircle.coe_equivIco

theorem discCoordinates_center (p : D.closedStrip) (hp : p.val.1=DiscGeometry.center) :
    D.discCoordinates J p=(DiscGeometry.center,(D.normalizedFraction p : AddCircle (1 : ℝ))) := by
  simp only [discCoordinates,hp,J.fixes_center]

theorem discCoordinates_boundary (p : D.closedStrip) (w : Circle) (hp : p.val.1=boundary w) :
    D.discCoordinates J p=(boundary (w*Circle.exp (D.normalizedFraction p*ω)),
      (D.normalizedFraction p : AddCircle (1 : ℝ))) := by
  simp only [discCoordinates,hp,J.on_boundary,fractionPoint]

end CompactReturnData
end ABCFlow
