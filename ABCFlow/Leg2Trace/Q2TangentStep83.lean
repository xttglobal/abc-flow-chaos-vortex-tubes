/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState84
import ABCFlow.Leg2Data.Q2TangentState83
import ABCFlow.Leg2Trace.Q2Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(78446652373277 : ℚ) / 1152921504606846976, (92701901989883 : ℚ) / 1152921504606846976⟩, ⟨(-312773692312267 : ℚ) / 1152921504606846976, (-139721138031885 : ℚ) / 576460752303423488⟩, ⟨(-355827719026863 : ℚ) / 1152921504606846976, (-315963137698607 : ℚ) / 1152921504606846976⟩], ![⟨(57582897424457 : ℚ) / 288230376151711744, (147652627433977 : ℚ) / 576460752303423488⟩, ⟨(-1326581792097549 : ℚ) / 1152921504606846976, (-1205674684539571 : ℚ) / 1152921504606846976⟩, ⟨(-1208014418907743 : ℚ) / 1152921504606846976, (-1037472709383527 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg2Trace.Q2.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
