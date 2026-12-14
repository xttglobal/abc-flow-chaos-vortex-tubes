/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SectionLegData

/-! The frozen affine charts remain injective after torus projection on a
large chart box containing all already-certified leg-map images. -/
set_option autoImplicit false
namespace ABCFlow
open Set Geometry

theorem rectangle_vectors_small (i : Fin 8) (j : Fin 2) :
    |(rectangles i).exit j| ≤ (1 : ℝ) / 1000 ∧
      |(rectangles i).entry j| ≤ (1 : ℝ) / 1000 := by
  fin_cases i <;> fin_cases j <;> norm_num [rectangles]

theorem rectangle_chart_coordinate_large (i : Fin 8) {u : Plane}
    (hu : ∀ j, |u j| ≤ 1000) (j : Fin 2) :
    |(rectangles i).chart u j.castSucc - (rectangles i).center j| ≤ 2 := by
  have he := (rectangle_vectors_small i j).1
  have hn := (rectangle_vectors_small i j).2
  have hform : (rectangles i).chart u j.castSucc - (rectangles i).center j =
      u 0 * (rectangles i).exit j + u 1 * (rectangles i).entry j := by
    fin_cases j
    · change (rectangles i).center 0 + u 0 * (rectangles i).exit 0 +
        u 1 * (rectangles i).entry 0 - (rectangles i).center 0 =
          u 0 * (rectangles i).exit 0 + u 1 * (rectangles i).entry 0
      ring
    · change (rectangles i).center 1 + u 0 * (rectangles i).exit 1 +
        u 1 * (rectangles i).entry 1 - (rectangles i).center 1 =
          u 0 * (rectangles i).exit 1 + u 1 * (rectangles i).entry 1
      ring
  rw [hform]
  calc
    |u 0 * (rectangles i).exit j + u 1 * (rectangles i).entry j| ≤
        |u 0 * (rectangles i).exit j| + |u 1 * (rectangles i).entry j| := abs_add_le _ _
    _ = |u 0| * |(rectangles i).exit j| + |u 1| * |(rectangles i).entry j| := by rw [abs_mul, abs_mul]
    _ ≤ 1000 * ((1 : ℝ) / 1000) + 1000 * ((1 : ℝ) / 1000) :=
      add_le_add (mul_le_mul (hu 0) he (abs_nonneg _) (by norm_num))
        (mul_le_mul (hu 1) hn (abs_nonneg _) (by norm_num))
    _ = 2 := by norm_num

theorem rectanglePoint_injective_large (i : Fin 8) {u v : Plane}
    (hu : ∀ j, |u j| ≤ 1000) (hv : ∀ j, |v j| ≤ 1000)
    (he : rectanglePoint i u = rectanglePoint i v) : u = v := by
  apply (rectangles i).chart_injective (rectangles_nondegenerate i)
  have hcoord (j : Fin 2) : (rectangles i).chart u j.castSucc = (rectangles i).chart v j.castSucc := by
    have hcu := abs_le.mp (rectangle_chart_coordinate_large i hu j)
    have hcv := abs_le.mp (rectangle_chart_coordinate_large i hv j)
    apply (AddCircle.coe_eq_coe_iff_of_mem_Ico (p := 2 * Real.pi)
      (a := (rectangles i).center j - 2)
      (show (rectangles i).chart u j.castSucc ∈ Ico ((rectangles i).center j - 2)
        ((rectangles i).center j - 2 + 2 * Real.pi) from
        ⟨by linarith, by linarith [Real.pi_gt_three]⟩)
      (show (rectangles i).chart v j.castSucc ∈ Ico ((rectangles i).center j - 2)
        ((rectangles i).center j - 2 + 2 * Real.pi) from
        ⟨by linarith, by linarith [Real.pi_gt_three]⟩)).mp
    exact congrFun he j.castSucc
  ext j
  fin_cases j
  · exact hcoord 0
  · exact hcoord 1
  · rfl

theorem square_abs_le_large (u : HSet.square) (j : Fin 2) : |u.val j| ≤ 1000 :=
  (abs_le.mpr ⟨u.property.1 j, u.property.2 j⟩).trans (by norm_num)

end ABCFlow
