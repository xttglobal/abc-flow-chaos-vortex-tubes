/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState8
import ABCFlow.Leg6Data.Q0TangentState7
import ABCFlow.Leg6Trace.Q0Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-7066814825907 : ℚ) / 576460752303423488, (-6837556678157 : ℚ) / 576460752303423488⟩, ⟨(-10172671824893 : ℚ) / 1152921504606846976, (-9007133191199 : ℚ) / 1152921504606846976⟩, ⟨(711484577907 : ℚ) / 576460752303423488, (1509558427033 : ℚ) / 1152921504606846976⟩], ![⟨(-14697896133817 : ℚ) / 576460752303423488, (-23061526080471 : ℚ) / 1152921504606846976⟩, ⟨(116782161524249 : ℚ) / 1152921504606846976, (61342229255403 : ℚ) / 576460752303423488⟩, ⟨(96849742862547 : ℚ) / 1152921504606846976, (56777542864329 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg6Trace.Q0.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
