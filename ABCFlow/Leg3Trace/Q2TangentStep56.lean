/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState57
import ABCFlow.Leg3Data.Q2TangentState56
import ABCFlow.Leg3Trace.Q2Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(385236223950459 : ℚ) / 1152921504606846976, (13674304007589 : ℚ) / 36028797018963968⟩, ⟨(-377907658688315 : ℚ) / 1152921504606846976, (-163442615098615 : ℚ) / 576460752303423488⟩, ⟨(147303685111931 : ℚ) / 576460752303423488, (168271484657179 : ℚ) / 576460752303423488⟩], ![⟨(2384865472294253 : ℚ) / 1152921504606846976, (42518570510501 : ℚ) / 18014398509481984⟩, ⟨(-2786983933428563 : ℚ) / 1152921504606846976, (-1232421973973295 : ℚ) / 576460752303423488⟩, ⟨(862296718084435 : ℚ) / 576460752303423488, (2041420985780803 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg3Trace.Q2.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
