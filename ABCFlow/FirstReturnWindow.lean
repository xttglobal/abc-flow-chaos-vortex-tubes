/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CrossingWindow
import ABCFlow.Departure

/-!
The crossing-window root is a physical first return when an earlier corridor
is excluded and the window remains above the preceding periodic plane.
The torus argument covers every lattice translate of the section plane.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

noncomputable def sectionPlane : Set Torus :=
  {y | y 2 = (Real.pi : AddCircle (2 * Real.pi))}

theorem IsFirstReturn.of_subset {S N : Set Torus} {x : Torus} {t : ℝ}
    (ht : IsFirstReturn S x t) (hNS : N ⊆ S) (hreturn : torusFlow t x ∈ N) :
    IsFirstReturn N x t :=
  ⟨ht.1, hreturn, fun s hs hn => ht.2.2 s hs (hNS hn)⟩

noncomputable def sectionLevel (k : ℤ) : ℝ := Real.pi + (k : ℝ) * (2 * Real.pi)

theorem sectionLevel_sub_period (k : ℤ) :
    sectionLevel k - 2 * Real.pi = sectionLevel (k - 1) := by
  simp only [sectionLevel, Int.cast_sub, Int.cast_one]
  ring

theorem sectionLevel_project (k : ℤ) :
    (sectionLevel k : AddCircle (2 * Real.pi)) = (Real.pi : AddCircle (2 * Real.pi)) := by
  unfold sectionLevel
  rw [AddCircle.coe_add]
  have h : (((k : ℝ) * (2 * Real.pi) : ℝ) : AddCircle (2 * Real.pi)) = 0 := by
    apply (AddCircle.coe_eq_zero_iff _).mpr
    exact ⟨k, by simp [zsmul_eq_mul]⟩
  rw [h, add_zero]

theorem project_not_on_section_of_height {z level : ℝ}
    (hlevel : (level : AddCircle (2 * Real.pi)) = (Real.pi : AddCircle (2 * Real.pi)))
    (hz : z ∈ Ioo (level - 2 * Real.pi) level) :
    (z : AddCircle (2 * Real.pi)) ≠ (Real.pi : AddCircle (2 * Real.pi)) := by
  have hbase : ((level - 2 * Real.pi : ℝ) : AddCircle (2 * Real.pi)) =
      (Real.pi : AddCircle (2 * Real.pi)) := by
    rw [AddCircle.coe_sub, AddCircle.coe_period, sub_zero]
    exact hlevel
  intro he
  have hz' : z ∈ Ico (level - 2 * Real.pi) (level - 2 * Real.pi + 2 * Real.pi) := by
    constructor <;> linarith [hz.1, hz.2]
  have hb : level - 2 * Real.pi ∈ Ico (level - 2 * Real.pi)
      (level - 2 * Real.pi + 2 * Real.pi) := by
    constructor
    · exact le_rfl
    · linarith [Real.pi_pos]
  have heq := (AddCircle.coe_eq_coe_iff_of_mem_Ico hz' hb).mp (he.trans hbase.symm)
  exact hz.1.ne' heq

namespace CrossingWindow

/-- The early exclusion is an explicit premise; the rest of the exclusion
is derived from monotonicity up to the uniquely established crossing. -/
theorem isFirstReturn (W : CrossingWindow) (x : W.domain) {N : Set Torus}
    (hleft : 0 < W.left)
    (hlevel : (W.level : AddCircle (2 * Real.pi)) = (Real.pi : AddCircle (2 * Real.pi)))
    (hN : ∀ y ∈ N, y 2 = (Real.pi : AddCircle (2 * Real.pi)))
    (hearly : ∀ t ∈ Ioo 0 W.left, torusFlow t (project x) ∉ N)
    (hlower : ∀ t ∈ Icc W.left W.right, W.level - 2 * Real.pi < coverFlow t x 2)
    (hreturn : project (W.hitPoint x) ∈ N) :
    IsFirstReturn N (project x) (W.hitTime x) := by
  refine ⟨hleft.trans_le (W.hitTime_mem x).1, ?_, ?_⟩
  · simpa only [torusFlow_project, hitPoint] using! hreturn
  · intro t ht
    rcases lt_or_ge t W.left with h | h
    · exact hearly t ⟨ht.1, h⟩
    · have htime : t ∈ Icc W.left W.right :=
        ⟨h, ht.2.le.trans (W.hitTime_mem x).2⟩
      have hz := project_not_on_section_of_height hlevel
        ⟨hlower t htime, W.height_lt_before x htime ht.2⟩
      intro hn
      apply hz
      simpa only [torusFlow_project, project] using hN _ hn

/-- In particular, membership of the full section plane follows from the
proved event equation; it does not require a separate return-point premise. -/
theorem isFirstSectionReturn (W : CrossingWindow) (x : W.domain)
    (hleft : 0 < W.left)
    (hlevel : (W.level : AddCircle (2 * Real.pi)) = (Real.pi : AddCircle (2 * Real.pi)))
    (hearly : ∀ t ∈ Ioo 0 W.left,
      torusFlow t (project x) 2 ≠ (Real.pi : AddCircle (2 * Real.pi)))
    (hlower : ∀ t ∈ Icc W.left W.right, W.level - 2 * Real.pi < coverFlow t x 2) :
    IsFirstReturn sectionPlane (project x) (W.hitTime x) := by
  apply W.isFirstReturn x hleft hlevel (fun _ hy => hy) hearly hlower
  change ((W.hitPoint x 2 : ℝ) : AddCircle (2 * Real.pi)) = _
  rw [W.hitPoint_level]
  exact hlevel

/-- The universal departure theorem supplies the initial part of a corridor
for every source point of every exact rectangle. -/
theorem rectangle_isFirstReturn (W : CrossingWindow) {i : Fin 8} {u : Plane}
    (hu : u ∈ HSet.square) (hx : (Geometry.rectangles i).chart u ∈ W.domain)
    {N : Set Torus} (hN : ∀ y ∈ N, y 2 = (Real.pi : AddCircle (2 * Real.pi)))
    (hleft : (1 : ℝ) / 4 ≤ W.left)
    (hlevel : (W.level : AddCircle (2 * Real.pi)) = (Real.pi : AddCircle (2 * Real.pi)))
    (hcorridor : ∀ t ∈ Ioo ((1 : ℝ) / 4) W.left,
      torusFlow t (project ((Geometry.rectangles i).chart u)) ∉ N)
    (hlower : ∀ t ∈ Icc W.left W.right,
      W.level - 2 * Real.pi < coverFlow t ((Geometry.rectangles i).chart u) 2)
    (hreturn : project (W.hitPoint ⟨(Geometry.rectangles i).chart u, hx⟩) ∈ N) :
    IsFirstReturn N (project ((Geometry.rectangles i).chart u))
      (W.hitTime ⟨(Geometry.rectangles i).chart u, hx⟩) := by
  apply W.isFirstReturn ⟨(Geometry.rectangles i).chart u, hx⟩ (by linarith) hlevel hN
    (fun t ht => ?_) hlower hreturn
  rcases le_or_gt t ((1 : ℝ) / 4) with h | h
  · intro hn
    exact rectangle_no_section_return i
      (show project ((Geometry.rectangles i).chart u) ∈ (Geometry.rectangles i).carrier from
        ⟨u, hu, rfl⟩) ⟨ht.1, h⟩ (hN _ hn)
  · exact hcorridor t ⟨h, ht.2⟩

end CrossingWindow
end ABCFlow
