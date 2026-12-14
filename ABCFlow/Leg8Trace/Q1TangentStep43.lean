/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState44
import ABCFlow.Leg8Data.Q1TangentState43
import ABCFlow.Leg8Trace.Q1Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(31852198040845 : ℚ) / 576460752303423488, (37253427274261 : ℚ) / 576460752303423488⟩, ⟨(-12023278773799 : ℚ) / 288230376151711744, (-19935090699767 : ℚ) / 576460752303423488⟩, ⟨(10924740786681 : ℚ) / 288230376151711744, (51371358963009 : ℚ) / 1152921504606846976⟩], ![⟨(18748509935279 : ℚ) / 72057594037927936, (356273390808359 : ℚ) / 1152921504606846976⟩, ⟨(-432271252782523 : ℚ) / 576460752303423488, (-843136367198027 : ℚ) / 1152921504606846976⟩, ⟨(-387109632639715 : ℚ) / 1152921504606846976, (-318717227105069 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg8Trace.Q1.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
