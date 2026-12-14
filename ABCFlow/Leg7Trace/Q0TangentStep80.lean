/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState81
import ABCFlow.Leg7Data.Q0TangentState80
import ABCFlow.Leg7Trace.Q0Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(154143085655571 : ℚ) / 1152921504606846976, (84628918201759 : ℚ) / 576460752303423488⟩, ⟨(-131426938651927 : ℚ) / 576460752303423488, (-124488040845849 : ℚ) / 576460752303423488⟩, ⟨(-258755548425617 : ℚ) / 1152921504606846976, (-55159332298981 : ℚ) / 288230376151711744⟩], ![⟨(15895864739713 : ℚ) / 36028797018963968, (148683812164623 : ℚ) / 288230376151711744⟩, ⟨(-568930204386505 : ℚ) / 576460752303423488, (-1112038381324647 : ℚ) / 1152921504606846976⟩, ⟨(-668332442927115 : ℚ) / 1152921504606846976, (-126517297645027 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg7Trace.Q0.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
