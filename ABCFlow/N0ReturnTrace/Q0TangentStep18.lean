/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState19
import ABCFlow.N0ReturnData.Q0TangentState18
import ABCFlow.N0ReturnTrace.Q0Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1927702736163 : ℚ) / 1152921504606846976, (2202185128143 : ℚ) / 1152921504606846976⟩, ⟨(-200019499495 : ℚ) / 576460752303423488, (-167098098245 : ℚ) / 576460752303423488⟩, ⟨(2223471301563 : ℚ) / 1152921504606846976, (2430677788917 : ℚ) / 1152921504606846976⟩], ![⟨(-49040593741005 : ℚ) / 576460752303423488, (-83685745956101 : ℚ) / 1152921504606846976⟩, ⟨(-243034650430543 : ℚ) / 576460752303423488, (-458465813041223 : ℚ) / 1152921504606846976⟩, ⟨(-113093504409541 : ℚ) / 288230376151711744, (-212529682890273 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.N0ReturnTrace.Q0.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
