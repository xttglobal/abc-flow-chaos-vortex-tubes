/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState123
import ABCFlow.Leg8Data.Q0TangentState122
import ABCFlow.Leg8Trace.Q0Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(161588475450939 : ℚ) / 576460752303423488, (192426111929135 : ℚ) / 576460752303423488⟩, ⟨(166657704201615 : ℚ) / 1152921504606846976, (117247041174873 : ℚ) / 576460752303423488⟩, ⟨(-476895823028915 : ℚ) / 1152921504606846976, (-417173766557331 : ℚ) / 1152921504606846976⟩], ![⟨(1325653543702431 : ℚ) / 1152921504606846976, (797654357957903 : ℚ) / 576460752303423488⟩, ⟨(784157225805697 : ℚ) / 1152921504606846976, (1073898298744537 : ℚ) / 1152921504606846976⟩, ⟨(-1941912078454715 : ℚ) / 1152921504606846976, (-830190100450393 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg8Trace.Q0.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
