/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState26
import ABCFlow.Leg2Data.Q3TangentState25
import ABCFlow.Leg2Trace.Q3Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(1088358412559 : ℚ) / 288230376151711744, (2472218068309 : ℚ) / 576460752303423488⟩, ⟨(-885576350339 : ℚ) / 1152921504606846976, (-340144957637 : ℚ) / 576460752303423488⟩, ⟨(1998090292875 : ℚ) / 576460752303423488, (4413858527057 : ℚ) / 1152921504606846976⟩], ![⟨(-1694706986847 : ℚ) / 72057594037927936, (-1188047949999 : ℚ) / 72057594037927936⟩, ⟨(-167725180242753 : ℚ) / 288230376151711744, (-322773712543831 : ℚ) / 576460752303423488⟩, ⟨(-625367402628123 : ℚ) / 1152921504606846976, (-150607384478205 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg2Trace.Q3.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
