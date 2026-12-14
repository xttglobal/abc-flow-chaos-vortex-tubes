/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState73
import ABCFlow.Leg2Data.Q3TangentState72
import ABCFlow.Leg2Trace.Q3Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(116639660996421 : ℚ) / 576460752303423488, (266659239314485 : ℚ) / 1152921504606846976⟩, ⟨(-263796079044575 : ℚ) / 1152921504606846976, (-116895319166249 : ℚ) / 576460752303423488⟩, ⟨(1225991974325 : ℚ) / 144115188075855872, (1699665759391 : ℚ) / 36028797018963968⟩], ![⟨(1141792356139673 : ℚ) / 1152921504606846976, (680123621761453 : ℚ) / 576460752303423488⟩, ⟨(-1624714651375423 : ℚ) / 1152921504606846976, (-1407923243780189 : ℚ) / 1152921504606846976⟩, ⟨(245965730411475 : ℚ) / 576460752303423488, (739074696125097 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg2Trace.Q3.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
