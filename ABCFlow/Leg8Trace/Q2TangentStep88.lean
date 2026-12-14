/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState89
import ABCFlow.Leg8Data.Q2TangentState88
import ABCFlow.Leg8Trace.Q2Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-13127337633233 : ℚ) / 576460752303423488, (4701611591197 : ℚ) / 1152921504606846976⟩, ⟨(-671370471087443 : ℚ) / 1152921504606846976, (-294232185278039 : ℚ) / 576460752303423488⟩, ⟨(-180212401226185 : ℚ) / 288230376151711744, (-641784486975043 : ℚ) / 1152921504606846976⟩], ![⟨(-39819145929535 : ℚ) / 288230376151711744, (-29520440905149 : ℚ) / 576460752303423488⟩, ⟨(-1172456334714437 : ℚ) / 576460752303423488, (-2060698431295447 : ℚ) / 1152921504606846976⟩, ⟨(-2306191828616205 : ℚ) / 1152921504606846976, (-1010449935648469 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg8Trace.Q2.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
