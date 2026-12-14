/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState79
import ABCFlow.Leg7Data.Q2TangentState78
import ABCFlow.Leg7Trace.Q2Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(5676585280587 : ℚ) / 36028797018963968, (25070703807291 : ℚ) / 144115188075855872⟩, ⟨(-30491928399227 : ℚ) / 144115188075855872, (-59767741262521 : ℚ) / 288230376151711744⟩, ⟨(-92257905892909 : ℚ) / 576460752303423488, (-72781596864093 : ℚ) / 576460752303423488⟩], ![⟨(662379909816469 : ℚ) / 1152921504606846976, (387772850598431 : ℚ) / 576460752303423488⟩, ⟨(-297354743152593 : ℚ) / 288230376151711744, (-1117390312227221 : ℚ) / 1152921504606846976⟩, ⟨(-366541079196453 : ℚ) / 1152921504606846976, (-94880788853451 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg7Trace.Q2.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
