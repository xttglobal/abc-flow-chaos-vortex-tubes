/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState21
import ABCFlow.N0ReturnData.Q0TangentState20
import ABCFlow.N0ReturnTrace.Q0Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(1251935828125 : ℚ) / 576460752303423488, (2840496326403 : ℚ) / 1152921504606846976⟩, ⟨(-5339160927 : ℚ) / 18014398509481984, (-10071351503 : ℚ) / 36028797018963968⟩, ⟨(2662949745785 : ℚ) / 1152921504606846976, (2923885698421 : ℚ) / 1152921504606846976⟩], ![⟨(-18332454093261 : ℚ) / 288230376151711744, (-15406938047467 : ℚ) / 288230376151711744⟩, ⟨(-541192407461217 : ℚ) / 1152921504606846976, (-513444177613379 : ℚ) / 1152921504606846976⟩, ⟨(-505826089610449 : ℚ) / 1152921504606846976, (-478809933091965 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.N0ReturnTrace.Q0.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
