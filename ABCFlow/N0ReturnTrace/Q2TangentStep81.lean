/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState82
import ABCFlow.N0ReturnData.Q2TangentState81
import ABCFlow.N0ReturnTrace.Q2Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(111820195310185 : ℚ) / 1152921504606846976, (973577592049 : ℚ) / 9007199254740992⟩, ⟨(-272007860505599 : ℚ) / 1152921504606846976, (-31087418240623 : ℚ) / 144115188075855872⟩, ⟨(-301363330819225 : ℚ) / 1152921504606846976, (-264759100759479 : ℚ) / 1152921504606846976⟩], ![⟨(173119343289335 : ℚ) / 576460752303423488, (410600849560945 : ℚ) / 1152921504606846976⟩, ⟨(-141158358434479 : ℚ) / 144115188075855872, (-1059109983808627 : ℚ) / 1152921504606846976⟩, ⟨(-897737639196579 : ℚ) / 1152921504606846976, (-373523679832767 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.N0ReturnTrace.Q2.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
