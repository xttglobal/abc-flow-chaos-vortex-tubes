/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState177
import ABCFlow.Leg6Data.Q1TangentState176
import ABCFlow.Leg6Trace.Q1Step176

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step176 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step176
  inputBox := box176
  outputBox := box177
  tubeBox := ![![⟨(-86483255529435 : ℚ) / 576460752303423488, (-138594756648799 : ℚ) / 1152921504606846976⟩, ⟨(81465116889961 : ℚ) / 576460752303423488, (226195753914639 : ℚ) / 1152921504606846976⟩, ⟨(24467262526131 : ℚ) / 72057594037927936, (210022290787975 : ℚ) / 576460752303423488⟩], ![⟨(274089698749153 : ℚ) / 576460752303423488, (662399193295479 : ℚ) / 1152921504606846976⟩, ⟨(-560672543401561 : ℚ) / 1152921504606846976, (-352991282049539 : ℚ) / 1152921504606846976⟩, ⟨(-1096956507682747 : ℚ) / 1152921504606846976, (-15843353047309 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step176_accepted : step176.check = true := by
  apply step176.check_of_parts ABCFlow.Leg6Trace.Q1.step176_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
