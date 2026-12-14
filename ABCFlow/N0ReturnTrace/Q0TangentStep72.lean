/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState73
import ABCFlow.N0ReturnData.Q0TangentState72
import ABCFlow.N0ReturnTrace.Q0Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(62213873431419 : ℚ) / 288230376151711744, (284429612332417 : ℚ) / 1152921504606846976⟩, ⟨(-140730263668233 : ℚ) / 576460752303423488, (-62382263537505 : ℚ) / 288230376151711744⟩, ⟨(2250670987485 : ℚ) / 288230376151711744, (56611396040161 : ℚ) / 1152921504606846976⟩], ![⟨(548725410527 : ℚ) / 562949953421312, (1339375022493037 : ℚ) / 1152921504606846976⟩, ⟨(-1603773160149637 : ℚ) / 1152921504606846976, (-694909165319857 : ℚ) / 576460752303423488⟩, ⟨(483476556976005 : ℚ) / 1152921504606846976, (727419158417823 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.N0ReturnTrace.Q0.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
