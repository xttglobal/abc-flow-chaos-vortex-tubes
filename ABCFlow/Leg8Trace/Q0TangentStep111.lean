/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState112
import ABCFlow.Leg8Data.Q0TangentState111
import ABCFlow.Leg8Trace.Q0Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(35249722584947 : ℚ) / 1152921504606846976, (55252981456871 : ℚ) / 1152921504606846976⟩, ⟨(-74931643876451 : ℚ) / 288230376151711744, (-125122305844459 : ℚ) / 576460752303423488⟩, ⟨(-378306636414475 : ℚ) / 1152921504606846976, (-338166898982373 : ℚ) / 1152921504606846976⟩], ![⟨(115719269427857 : ℚ) / 576460752303423488, (75408259960471 : ℚ) / 288230376151711744⟩, ⟨(-1009805040398721 : ℚ) / 1152921504606846976, (-103425552900271 : ℚ) / 144115188075855872⟩, ⟨(-159877126798275 : ℚ) / 144115188075855872, (-573173871779943 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg8Trace.Q0.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
