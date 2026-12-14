/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState78
import ABCFlow.N0ReturnData.Q2TangentState77
import ABCFlow.N0ReturnTrace.Q2Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(79327372151523 : ℚ) / 576460752303423488, (174825560176245 : ℚ) / 1152921504606846976⟩, ⟨(-53380757549019 : ℚ) / 288230376151711744, (-3280271417435 : ℚ) / 18014398509481984⟩, ⟨(-166012496615311 : ℚ) / 1152921504606846976, (-132068091127779 : ℚ) / 1152921504606846976⟩], ![⟨(588809515514519 : ℚ) / 1152921504606846976, (687468553673739 : ℚ) / 1152921504606846976⟩, ⟨(-1058800570119601 : ℚ) / 1152921504606846976, (-997486998293227 : ℚ) / 1152921504606846976⟩, ⟨(-169858394530933 : ℚ) / 576460752303423488, (-183032310400569 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.N0ReturnTrace.Q2.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
