/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState68
import ABCFlow.Leg7Data.Q0TangentState67
import ABCFlow.Leg7Trace.Q0Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(579794650437569 : ℚ) / 1152921504606846976, (645884376417903 : ℚ) / 1152921504606846976⟩, ⟨(-620219323841661 : ℚ) / 1152921504606846976, (-558790175430021 : ℚ) / 1152921504606846976⟩, ⟨(374597773355539 : ℚ) / 1152921504606846976, (445088072859031 : ℚ) / 1152921504606846976⟩], ![⟨(1481437008721047 : ℚ) / 576460752303423488, (3352493709417239 : ℚ) / 1152921504606846976⟩, ⟨(-3633809361874581 : ℚ) / 1152921504606846976, (-3253492581126899 : ℚ) / 1152921504606846976⟩, ⟨(295561062793501 : ℚ) / 144115188075855872, (1364184788058135 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg7Trace.Q0.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
