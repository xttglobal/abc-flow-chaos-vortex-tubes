/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState79
import ABCFlow.Leg8Data.Q0TangentState78
import ABCFlow.Leg8Trace.Q0Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(158256063607217 : ℚ) / 1152921504606846976, (21720800655941 : ℚ) / 144115188075855872⟩, ⟨(-117607914814915 : ℚ) / 576460752303423488, (-227514312475265 : ℚ) / 1152921504606846976⟩, ⟨(-209624813265941 : ℚ) / 1152921504606846976, (-43505552627585 : ℚ) / 288230376151711744⟩], ![⟨(32887429774379 : ℚ) / 72057594037927936, (38336196510941 : ℚ) / 72057594037927936⟩, ⟨(-64578808701333 : ℚ) / 72057594037927936, (-994085575493471 : ℚ) / 1152921504606846976⟩, ⟨(-116498311431037 : ℚ) / 288230376151711744, (-315538555953681 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg8Trace.Q0.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
