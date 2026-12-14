/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState96
import ABCFlow.Leg3Data.Q1TangentState95
import ABCFlow.Leg3Trace.Q1Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-212241514804123 : ℚ) / 1152921504606846976, (-93228399770273 : ℚ) / 576460752303423488⟩, ⟨(-1063622660665107 : ℚ) / 1152921504606846976, (-995245642284779 : ℚ) / 1152921504606846976⟩, ⟨(-1098860774263133 : ℚ) / 1152921504606846976, (-1027938481032851 : ℚ) / 1152921504606846976⟩], ![⟨(-417499909325327 : ℚ) / 576460752303423488, (-742342947356343 : ℚ) / 1152921504606846976⟩, ⟨(-540512107001121 : ℚ) / 144115188075855872, (-4030065084524859 : ℚ) / 1152921504606846976⟩, ⟨(-1082350707925685 : ℚ) / 288230376151711744, (-251059872504427 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg3Trace.Q1.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
