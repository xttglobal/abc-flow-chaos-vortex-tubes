/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep19
import ABCFlow.M0QuadraticTrace.TangentStep20
import ABCFlow.M0QuadraticTrace.TangentStep21
import ABCFlow.M0QuadraticTrace.TangentStep22
import ABCFlow.M0QuadraticTrace.TangentStep23
import ABCFlow.M0QuadraticTrace.TangentStep24
import ABCFlow.M0QuadraticTrace.TangentStep25
import ABCFlow.M0QuadraticTrace.TangentStep26
import ABCFlow.M0QuadraticTrace.TangentStep27
import ABCFlow.M0QuadraticTrace.TangentStep28
import ABCFlow.M0QuadraticTrace.TangentStep29
import ABCFlow.M0QuadraticTrace.TangentStep30
import ABCFlow.M0QuadraticTrace.TangentStep31
import ABCFlow.M0QuadraticTrace.TangentStep32
import ABCFlow.M0QuadraticTrace.TangentStep33
import ABCFlow.M0QuadraticTrace.TangentStep34
import ABCFlow.M0QuadraticTrace.TangentStep35
import ABCFlow.M0QuadraticTrace.TangentStep36
import ABCFlow.M0QuadraticTrace.TangentStep37
import ABCFlow.M0QuadraticTrace.TangentStep38
import ABCFlow.M0QuadraticTrace.TangentStep39
import ABCFlow.M0QuadraticTrace.TangentStep40
import ABCFlow.M0QuadraticTrace.TangentStep41
import ABCFlow.M0QuadraticTrace.TangentStep42
import ABCFlow.M0QuadraticTrace.TangentStep43
import ABCFlow.M0QuadraticTrace.TangentStep44
import ABCFlow.M0QuadraticTrace.TangentStep45
import ABCFlow.M0QuadraticTrace.TangentStep46
import ABCFlow.M0QuadraticTrace.TangentStep47
import ABCFlow.M0QuadraticTrace.TangentStep48
import ABCFlow.M0QuadraticTrace.TangentStep49
import ABCFlow.M0QuadraticTrace.TangentStep50
import ABCFlow.M0QuadraticTrace.TangentStep51
import ABCFlow.M0QuadraticTrace.TangentStep52
import ABCFlow.M0QuadraticTrace.TangentStep53
import ABCFlow.M0QuadraticTrace.TangentStep54
import ABCFlow.M0QuadraticTrace.TangentStep55
import ABCFlow.M0QuadraticTrace.TangentStep56
import ABCFlow.M0QuadraticTrace.TangentStep57
import ABCFlow.M0QuadraticTrace.TangentStep58
import ABCFlow.M0QuadraticTrace.TangentStep59
import ABCFlow.M0QuadraticTrace.TangentStep60
import ABCFlow.M0QuadraticTrace.TangentStep61
import ABCFlow.M0QuadraticTrace.TangentStep62
import ABCFlow.M0QuadraticTrace.TangentStep63
import ABCFlow.M0QuadraticTrace.TangentStep64
import ABCFlow.M0QuadraticTrace.TangentStep65
import ABCFlow.M0QuadraticTrace.TangentStep66
import ABCFlow.M0QuadraticTrace.TangentStep67
import ABCFlow.M0QuadraticTrace.TangentStep68
import ABCFlow.M0QuadraticTrace.TangentStep69
import ABCFlow.M0QuadraticTrace.TangentStep70
import ABCFlow.M0QuadraticTrace.TangentStep71
import ABCFlow.M0QuadraticTrace.TangentStep72
import ABCFlow.M0QuadraticTrace.TangentStep73
import ABCFlow.M0QuadraticTrace.TangentStep74

/-! Complete whole-M0 position and original chart tangents to the declared right endpoint. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticReturnTrace

open M0QuadraticTangentTrace

def trace : List QuadraticTangentStepCertificate := [step0, step1, step2, step3, step4, step5, step6, step7, step8, step9, step10, step11, step12, step13, step14, step15, step16, step17, step18, step19, step20, step21, step22, step23, step24, step25, step26, step27, step28, step29, step30, step31, step32, step33, step34, step35, step36, step37, step38, step39, step40, step41, step42, step43, step44, step45, step46, step47, step48, step49, step50, step51, step52, step53, step54, step55, step56, step57, step58, step59, step60, step61, step62, step63, step64, step65, step66, step67, step68, step69, step70, step71, step72, step73, step74]

theorem accepted : QuadraticTangentTrace.check state0 trace = true := by
  refine QuadraticTangentTrace.check_cons_of_parts _ step0 _ rfl step0_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step1 _ rfl step1_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step2 _ rfl step2_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step3 _ rfl step3_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step4 _ rfl step4_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step5 _ rfl step5_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step6 _ rfl step6_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step7 _ rfl step7_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step8 _ rfl step8_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step9 _ rfl step9_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step10 _ rfl step10_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step11 _ rfl step11_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step12 _ rfl step12_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step13 _ rfl step13_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step14 _ rfl step14_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step15 _ rfl step15_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step16 _ rfl step16_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step17 _ rfl step17_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step18 _ rfl step18_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step19 _ rfl step19_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step20 _ rfl step20_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step21 _ rfl step21_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step22 _ rfl step22_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step23 _ rfl step23_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step24 _ rfl step24_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step25 _ rfl step25_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step26 _ rfl step26_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step27 _ rfl step27_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step28 _ rfl step28_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step29 _ rfl step29_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step30 _ rfl step30_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step31 _ rfl step31_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step32 _ rfl step32_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step33 _ rfl step33_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step34 _ rfl step34_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step35 _ rfl step35_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step36 _ rfl step36_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step37 _ rfl step37_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step38 _ rfl step38_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step39 _ rfl step39_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step40 _ rfl step40_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step41 _ rfl step41_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step42 _ rfl step42_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step43 _ rfl step43_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step44 _ rfl step44_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step45 _ rfl step45_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step46 _ rfl step46_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step47 _ rfl step47_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step48 _ rfl step48_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step49 _ rfl step49_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step50 _ rfl step50_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step51 _ rfl step51_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step52 _ rfl step52_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step53 _ rfl step53_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step54 _ rfl step54_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step55 _ rfl step55_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step56 _ rfl step56_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step57 _ rfl step57_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step58 _ rfl step58_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step59 _ rfl step59_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step60 _ rfl step60_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step61 _ rfl step61_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step62 _ rfl step62_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step63 _ rfl step63_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step64 _ rfl step64_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step65 _ rfl step65_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step66 _ rfl step66_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step67 _ rfl step67_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step68 _ rfl step68_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step69 _ rfl step69_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step70 _ rfl step70_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step71 _ rfl step71_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step72 _ rfl step72_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step73 _ rfl step73_accepted ?_
  refine QuadraticTangentTrace.check_cons_of_parts _ step74 _ rfl step74_accepted ?_
  rfl

theorem elapsed_eq : QuadraticTangentTrace.elapsed trace = (8497021593 : ℚ) / 1000000000 := by decide +kernel

theorem encloses_chart {v : Plane} (hv : v ∈ HSet.square) (j : Fin 2) :
    state75.Represents v
      (coverFlow ((8497021593 : ℝ) / 1000000000) ((Geometry.rectangles 4).chart v)) j
      (fderiv ℝ (fun w => coverFlow ((8497021593 : ℝ) / 1000000000)
        ((Geometry.rectangles 4).chart w)) v (HSet.coordinateDirection j)) := by
  have hh := RectangleTrace.tangent 4 trace accepted hv j
  simpa only [elapsed_eq, Rat.cast_div, Rat.cast_ofNat] using! hh

theorem encloses_chart_tube {v : Plane} (hv : v ∈ HSet.square) (j : Fin 2) {t : ℝ}
    (ht : t ∈ Set.Icc 0 ((8497021593 : ℝ) / 1000000000)) :
    ∃ c ∈ trace, ∀ i,
      fderiv ℝ (fun w => coverFlow t ((Geometry.rectangles 4).chart w)) v
        (HSet.coordinateDirection j) i ∈ c.tubeBox j i := by
  rw [HSet.flow_chart_fderiv_coordinate]
  apply QuadraticTangentTrace.exists_tube state0 trace accepted (by simp [trace])
    (initial_represents hv j)
  simpa only [elapsed_eq, Rat.cast_div, Rat.cast_ofNat] using! ht

end ABCFlow.M0QuadraticReturnTrace
