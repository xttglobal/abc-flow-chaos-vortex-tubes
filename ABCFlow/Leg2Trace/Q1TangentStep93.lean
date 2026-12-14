/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState94
import ABCFlow.Leg2Data.Q1TangentState93
import ABCFlow.Leg2Trace.Q1Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-181534930381721 : ℚ) / 1152921504606846976, (-74024899544211 : ℚ) / 576460752303423488⟩, ⟨(-253601332946293 : ℚ) / 288230376151711744, (-922706844048981 : ℚ) / 1152921504606846976⟩, ⟨(-130591685411677 : ℚ) / 144115188075855872, (-477264228177923 : ℚ) / 576460752303423488⟩], ![⟨(-176429578063651 : ℚ) / 288230376151711744, (-36767388831621 : ℚ) / 72057594037927936⟩, ⟨(-3931659790070849 : ℚ) / 1152921504606846976, (-445726154063045 : ℚ) / 144115188075855872⟩, ⟨(-3896116620622675 : ℚ) / 1152921504606846976, (-440811085802575 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg2Trace.Q1.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
