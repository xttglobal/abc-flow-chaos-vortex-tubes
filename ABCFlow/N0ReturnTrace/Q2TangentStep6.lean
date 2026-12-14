/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState7
import ABCFlow.N0ReturnData.Q2TangentState6
import ABCFlow.N0ReturnTrace.Q2Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-505948211203 : ℚ) / 1152921504606846976, (-364291899503 : ℚ) / 1152921504606846976⟩, ⟨(-61064347973 : ℚ) / 36028797018963968, (-927439138271 : ℚ) / 576460752303423488⟩, ⟨(1106308458383 : ℚ) / 1152921504606846976, (612893271833 : ℚ) / 576460752303423488⟩], ![⟨(-351625269966143 : ℚ) / 1152921504606846976, (-333101011060189 : ℚ) / 1152921504606846976⟩, ⟨(-141960594248999 : ℚ) / 1152921504606846976, (-98197149124625 : ℚ) / 1152921504606846976⟩, ⟨(-119954045830469 : ℚ) / 1152921504606846976, (-2981412708609 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.N0ReturnTrace.Q2.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
