/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState124
import ABCFlow.Leg2Data.Q3TangentState123
import ABCFlow.Leg2Trace.Q3Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(331667999058103 : ℚ) / 1152921504606846976, (393238574564975 : ℚ) / 1152921504606846976⟩, ⟨(12603521212497 : ℚ) / 72057594037927936, (266454907525829 : ℚ) / 1152921504606846976⟩, ⟨(-235170669598595 : ℚ) / 576460752303423488, (-204934789918527 : ℚ) / 576460752303423488⟩], ![⟨(1563004502338907 : ℚ) / 1152921504606846976, (936595910265405 : ℚ) / 576460752303423488⟩, ⟨(1050003974437683 : ℚ) / 1152921504606846976, (685200209718077 : ℚ) / 576460752303423488⟩, ⟨(-1110844376955407 : ℚ) / 576460752303423488, (-949187051022841 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg2Trace.Q3.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
