/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState14
import ABCFlow.Leg4Data.Q0TangentState13
import ABCFlow.Leg4Trace.Q0Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(323299054863 : ℚ) / 576460752303423488, (408563458887 : ℚ) / 576460752303423488⟩, ⟨(-374567843617 : ℚ) / 576460752303423488, (-622744212733 : ℚ) / 1152921504606846976⟩, ⟨(625523726075 : ℚ) / 576460752303423488, (331694647809 : ℚ) / 288230376151711744⟩], ![⟨(-94100067418495 : ℚ) / 576460752303423488, (-164865261465653 : ℚ) / 1152921504606846976⟩, ⟨(-87645962438897 : ℚ) / 288230376151711744, (-5056427774817 : ℚ) / 18014398509481984⟩, ⟨(-79270437750825 : ℚ) / 288230376151711744, (-18050242163607 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg4Trace.Q0.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
