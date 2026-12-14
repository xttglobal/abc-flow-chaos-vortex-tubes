/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState123
import ABCFlow.Leg8Data.Q1TangentState122
import ABCFlow.Leg8Trace.Q1Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(322976085740237 : ℚ) / 1152921504606846976, (192330413790135 : ℚ) / 576460752303423488⟩, ⟨(83122832109391 : ℚ) / 576460752303423488, (234111145428091 : ℚ) / 1152921504606846976⟩, ⟨(-14900502246967 : ℚ) / 36028797018963968, (-417090750146855 : ℚ) / 1152921504606846976⟩], ![⟨(1329152488395423 : ℚ) / 1152921504606846976, (1599695053147447 : ℚ) / 1152921504606846976⟩, ⟨(392358976291291 : ℚ) / 576460752303423488, (1075477908090899 : ℚ) / 1152921504606846976⟩, ⟨(-1947791794615429 : ℚ) / 1152921504606846976, (-1665391298681151 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg8Trace.Q1.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
