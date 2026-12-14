/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState93
import ABCFlow.N0ReturnData.Q0TangentState92
import ABCFlow.N0ReturnTrace.Q0Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-40617998433531 : ℚ) / 288230376151711744, (-63110734110909 : ℚ) / 576460752303423488⟩, ⟨(-1000748121512937 : ℚ) / 1152921504606846976, (-225443805100117 : ℚ) / 288230376151711744⟩, ⟨(-1032833607884805 : ℚ) / 1152921504606846976, (-937066849716917 : ℚ) / 1152921504606846976⟩], ![⟨(-603763631107747 : ℚ) / 1152921504606846976, (-484548866346525 : ℚ) / 1152921504606846976⟩, ⟨(-1806028125427063 : ℚ) / 576460752303423488, (-3247294042625095 : ℚ) / 1152921504606846976⟩, ⟨(-1783029528069131 : ℚ) / 576460752303423488, (-1601350655843111 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.N0ReturnTrace.Q0.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
