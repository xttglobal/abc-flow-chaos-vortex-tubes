/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState81
import ABCFlow.Leg7Data.Q2TangentState80
import ABCFlow.Leg7Trace.Q2Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(19336717437349 : ℚ) / 144115188075855872, (84934403281377 : ℚ) / 576460752303423488⟩, ⟨(-263077692351685 : ℚ) / 1152921504606846976, (-249279845762225 : ℚ) / 1152921504606846976⟩, ⟨(-129258737002071 : ℚ) / 576460752303423488, (-220334222301049 : ℚ) / 1152921504606846976⟩], ![⟨(64487283088803 : ℚ) / 144115188075855872, (602851482237275 : ℚ) / 1152921504606846976⟩, ⟨(-143504460090401 : ℚ) / 144115188075855872, (-1122154226690177 : ℚ) / 1152921504606846976⟩, ⟨(-337543381836789 : ℚ) / 576460752303423488, (-511212615301983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg7Trace.Q2.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
