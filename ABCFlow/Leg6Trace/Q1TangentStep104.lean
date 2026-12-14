/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState105
import ABCFlow.Leg6Data.Q1TangentState104
import ABCFlow.Leg6Trace.Q1Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-106246999749391 : ℚ) / 1152921504606846976, (-45411312395677 : ℚ) / 576460752303423488⟩, ⟨(726313204247 : ℚ) / 288230376151711744, (8315877160015 : ℚ) / 576460752303423488⟩, ⟨(-60005975196077 : ℚ) / 576460752303423488, (-13953144831173 : ℚ) / 144115188075855872⟩], ![⟨(182088326168905 : ℚ) / 576460752303423488, (432759126453365 : ℚ) / 1152921504606846976⟩, ⟨(-1133477541180403 : ℚ) / 1152921504606846976, (-277095231406975 : ℚ) / 288230376151711744⟩, ⟨(-17891096358111 : ℚ) / 36028797018963968, (-483251640952249 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg6Trace.Q1.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
