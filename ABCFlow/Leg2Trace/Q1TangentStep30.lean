/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState31
import ABCFlow.Leg2Data.Q1TangentState30
import ABCFlow.Leg2Trace.Q1Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(4180236914395 : ℚ) / 576460752303423488, (4790672635489 : ℚ) / 576460752303423488⟩, ⟨(-772808387875 : ℚ) / 288230376151711744, (-1221176851065 : ℚ) / 576460752303423488⟩, ⟨(1671914914977 : ℚ) / 288230376151711744, (3735117918985 : ℚ) / 576460752303423488⟩], ![⟨(6323010444085 : ℚ) / 576460752303423488, (21906358361403 : ℚ) / 1152921504606846976⟩, ⟨(-380820115521867 : ℚ) / 576460752303423488, (-372503414078919 : ℚ) / 576460752303423488⟩, ⟨(-690020735674911 : ℚ) / 1152921504606846976, (-679633980407197 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg2Trace.Q1.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
