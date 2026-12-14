/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState73
import ABCFlow.Leg4Data.Q0TangentState72
import ABCFlow.Leg4Trace.Q0Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(69384792616519 : ℚ) / 288230376151711744, (319846148746195 : ℚ) / 1152921504606846976⟩, ⟨(-157628793634093 : ℚ) / 576460752303423488, (-275574743842621 : ℚ) / 1152921504606846976⟩, ⟨(17640156652163 : ℚ) / 288230376151711744, (119916817807 : ℚ) / 1125899906842624⟩], ![⟨(1295372544542109 : ℚ) / 1152921504606846976, (386774925424547 : ℚ) / 288230376151711744⟩, ⟨(-1792379033313737 : ℚ) / 1152921504606846976, (-1538153693428191 : ℚ) / 1152921504606846976⟩, ⟨(47897390428765 : ℚ) / 72057594037927936, (1035871034706109 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg4Trace.Q0.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
