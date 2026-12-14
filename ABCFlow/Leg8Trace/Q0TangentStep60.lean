/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState61
import ABCFlow.Leg8Data.Q0TangentState60
import ABCFlow.Leg8Trace.Q0Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(172576901042811 : ℚ) / 288230376151711744, (92578646393943 : ℚ) / 144115188075855872⟩, ⟨(-84947142065503 : ℚ) / 144115188075855872, (-156262390990911 : ℚ) / 288230376151711744⟩, ⟨(531922753074701 : ℚ) / 1152921504606846976, (571091078005197 : ℚ) / 1152921504606846976⟩], ![⟨(1773864913221893 : ℚ) / 576460752303423488, (953839019491339 : ℚ) / 288230376151711744⟩, ⟨(-3930649055373123 : ℚ) / 1152921504606846976, (-3644874149165271 : ℚ) / 1152921504606846976⟩, ⟨(88751477285187 : ℚ) / 36028797018963968, (1550834197653511 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg8Trace.Q0.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
