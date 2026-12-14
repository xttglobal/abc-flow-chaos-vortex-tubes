/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState44
import ABCFlow.Leg8Data.Q2TangentState43
import ABCFlow.Leg8Trace.Q2Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(63673899834865 : ℚ) / 1152921504606846976, (74470603691053 : ℚ) / 1152921504606846976⟩, ⟨(-24029672385933 : ℚ) / 576460752303423488, (-39842146883651 : ℚ) / 1152921504606846976⟩, ⟨(21837238443989 : ℚ) / 576460752303423488, (12835446626923 : ℚ) / 288230376151711744⟩], ![⟨(300653959972997 : ℚ) / 1152921504606846976, (357061508624653 : ℚ) / 1152921504606846976⟩, ⟨(-432811253737665 : ℚ) / 576460752303423488, (-844148738337539 : ℚ) / 1152921504606846976⟩, ⟨(-387340340258819 : ℚ) / 1152921504606846976, (-318868795788543 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg8Trace.Q2.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
