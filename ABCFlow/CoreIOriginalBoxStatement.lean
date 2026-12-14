/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIOriginalBoxReturn

/-! Literal binary64 original producer rectangle, exact real endpoint arithmetic. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIOriginalBox
open KAM Set

def originalRectangle : Set Plane :=
  {m | ∀ j, |m j-(originalCenter j : ℝ)| ≤ (originalRadius : ℝ)}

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

theorem literal_actual_target_equation (m : Plane) (hm : m ∈ originalRectangle) :
    coverFlow (hit m) (Real.pi • chart .i m) =
      Real.pi • chart .i (targetReturn m)+deck (winding .i) :=
  actual_target_equation m ((original_rectangle_iff m).mpr hm)

end ABCFlow.KAMCoreIOriginalBox
