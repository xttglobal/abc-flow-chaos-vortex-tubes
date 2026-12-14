/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState4
import ABCFlow.Leg8Data.Q1TangentState3
import ABCFlow.Leg8Trace.Q1Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-795710909249 : ℚ) / 1152921504606846976, (-46227129553 : ℚ) / 72057594037927936⟩, ⟨(-1081026007251 : ℚ) / 576460752303423488, (-1043167081779 : ℚ) / 576460752303423488⟩, ⟨(693584729137 : ℚ) / 1152921504606846976, (918206057921 : ℚ) / 1152921504606846976⟩], ![⟨(-188727172640805 : ℚ) / 576460752303423488, (-373319831363927 : ℚ) / 1152921504606846976⟩, ⟨(-10245080338187 : ℚ) / 1152921504606846976, (599744820035 : ℚ) / 18014398509481984⟩, ⟨(-55735278947299 : ℚ) / 1152921504606846976, (-39556495449509 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg8Trace.Q1.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
