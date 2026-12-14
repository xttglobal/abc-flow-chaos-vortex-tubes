/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState77
import ABCFlow.Leg3Data.Q1TangentState76
import ABCFlow.Leg3Trace.Q1Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(38107631560405 : ℚ) / 288230376151711744, (169115857166755 : ℚ) / 1152921504606846976⟩, ⟨(-190982831520089 : ℚ) / 1152921504606846976, (-11423625687913 : ℚ) / 72057594037927936⟩, ⟨(-56931053451073 : ℚ) / 576460752303423488, (-20635644220363 : ℚ) / 288230376151711744⟩], ![⟨(334704683801441 : ℚ) / 576460752303423488, (392665979098579 : ℚ) / 576460752303423488⟩, ⟨(-1110718479776855 : ℚ) / 1152921504606846976, (-1020532462500795 : ℚ) / 1152921504606846976⟩, ⟨(-86775461312181 : ℚ) / 576460752303423488, (-6614523140565 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg3Trace.Q1.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
