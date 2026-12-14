/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState7
import ABCFlow.N0ReturnData.Q0TangentState6
import ABCFlow.N0ReturnTrace.Q0Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-252967740999 : ℚ) / 576460752303423488, (-364295479407 : ℚ) / 1152921504606846976⟩, ⟨(-1954018060903 : ℚ) / 1152921504606846976, (-927412260185 : ℚ) / 576460752303423488⟩, ⟨(1106467049119 : ℚ) / 1152921504606846976, (1225973656863 : ℚ) / 1152921504606846976⟩], ![⟨(-351655544566649 : ℚ) / 1152921504606846976, (-333136587913011 : ℚ) / 1152921504606846976⟩, ⟨(-70987393314197 : ℚ) / 576460752303423488, (-98207160389509 : ℚ) / 1152921504606846976⟩, ⟨(-59932122584049 : ℚ) / 576460752303423488, (-23830685433275 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.N0ReturnTrace.Q0.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
