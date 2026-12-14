/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxReturn

/-! Literal binary64 producer rectangle and actual target-section equation. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIOriginalBox
open KAM Set

def originalCenter : Plane := ![-5296767879251047/9007199254740992,
  1409904248473365/2251799813685248]
def originalRadius : ℝ := 944473296573929/9444732965739290427392
def originalRectangle : Set Plane := {m | ∀ j, |m j-originalCenter j| ≤ originalRadius}

theorem original_rectangle_iff (m : Plane) :
    (∀ j, m j ∈ sourceBox j) ↔ m ∈ originalRectangle := by
  constructor
  · intro h j
    have hj := h j
    change ((sourceBox j).lo : ℝ) ≤ m j ∧ m j ≤ ((sourceBox j).hi : ℝ) at hj
    apply abs_le.mpr
    fin_cases j <;> norm_num [sourceBox,RationalInterval.Mem,originalCenter,originalRadius] at hj ⊢ <;>
      constructor <;> linarith [hj.1,hj.2]
  · intro h j
    have hj := abs_le.mp (h j)
    change ((sourceBox j).lo : ℝ) ≤ m j ∧ m j ≤ ((sourceBox j).hi : ℝ)
    fin_cases j <;> norm_num [sourceBox,RationalInterval.Mem,originalCenter,originalRadius] at hj ⊢ <;>
      constructor <;> linarith [hj.1,hj.2]

theorem literal_original_rectangle_unique :
    ∃! m, m ∈ originalRectangle ∧ targetReturn m=m := by
  obtain ⟨m,hm,hu⟩ := original_box_exactly_one_fixed_point
  refine ⟨m,⟨(original_rectangle_iff m).mp hm.1,hm.2⟩,?_⟩
  rintro n ⟨hn,hf⟩
  exact hu n ⟨(original_rectangle_iff n).mpr hn,hf⟩

theorem actual_target_equation (m : Plane) (hm : m ∈ originalRectangle) :
    coverFlow (hit m) (Real.pi • chart .ii m) =
      Real.pi • chart .ii (targetReturn m)+deck (winding .ii) := by
  have hd : deck (winding .ii) = ![-2*Real.pi,-2*Real.pi,2*Real.pi] := by
    ext i; fin_cases i <;> norm_num [ABCFlow.deck,winding]
  let y := coverFlow (hit m) (Real.pi • chart .ii m)
  have he := (hit_spec m ((original_rectangle_iff m).mpr hm)).2
  change coreIIEvent y=Real.pi*(6-sectionC) at he
  simp only [coreIIEvent,normal,ContinuousLinearMap.neg_apply,ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply,ContinuousLinearMap.proj_apply] at he
  change y=Real.pi • chart .ii ![-y 1/Real.pi-2,y 2/Real.pi-2]+deck (winding .ii)
  rw [hd]
  ext i
  fin_cases i <;> simp [chart_ii,Pi.smul_apply,smul_eq_mul] <;> field_simp
  all_goals nlinarith [Real.pi_ne_zero]

end ABCFlow.KAMCoreIIOriginalBox
