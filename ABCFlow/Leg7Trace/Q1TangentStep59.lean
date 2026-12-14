/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState60
import ABCFlow.Leg7Data.Q1TangentState59
import ABCFlow.Leg7Trace.Q1Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(625068382997029 : ℚ) / 1152921504606846976, (693396187402897 : ℚ) / 1152921504606846976⟩, ⟨(-308839592759843 : ℚ) / 576460752303423488, (-549367837636715 : ℚ) / 1152921504606846976⟩, ⟨(480921571342615 : ℚ) / 1152921504606846976, (535518488376679 : ℚ) / 1152921504606846976⟩], ![⟨(3339428679144043 : ℚ) / 1152921504606846976, (464934489421715 : ℚ) / 144115188075855872⟩, ⟨(-3788435652098695 : ℚ) / 1152921504606846976, (-426686400401205 : ℚ) / 144115188075855872⟩, ⟨(2567468031336949 : ℚ) / 1152921504606846976, (2925679347041149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg7Trace.Q1.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
