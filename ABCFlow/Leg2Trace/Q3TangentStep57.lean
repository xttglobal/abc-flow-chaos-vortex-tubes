/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState58
import ABCFlow.Leg2Data.Q3TangentState57
import ABCFlow.Leg2Trace.Q3Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(233041735591903 : ℚ) / 576460752303423488, (260935706798103 : ℚ) / 576460752303423488⟩, ⟨(-458480210924453 : ℚ) / 1152921504606846976, (-402855281676069 : ℚ) / 1152921504606846976⟩, ⟨(178871066388561 : ℚ) / 576460752303423488, (402377674359369 : ℚ) / 1152921504606846976⟩], ![⟨(2749428233067345 : ℚ) / 1152921504606846976, (193194886182121 : ℚ) / 72057594037927936⟩, ⟨(-3151567676708853 : ℚ) / 1152921504606846976, (-2816091610888207 : ℚ) / 1152921504606846976⟩, ⟨(2064027918140307 : ℚ) / 1152921504606846976, (1192665005700089 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg2Trace.Q3.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
