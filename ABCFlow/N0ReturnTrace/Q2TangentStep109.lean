/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState110
import ABCFlow.N0ReturnData.Q2TangentState109
import ABCFlow.N0ReturnTrace.Q2Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-942424884885 : ℚ) / 576460752303423488, (19314453335807 : ℚ) / 1152921504606846976⟩, ⟨(-366959584048933 : ℚ) / 1152921504606846976, (-311477944169559 : ℚ) / 1152921504606846976⟩, ⟨(-426235278915125 : ℚ) / 1152921504606846976, (-186815112579329 : ℚ) / 576460752303423488⟩], ![⟨(52947859243971 : ℚ) / 576460752303423488, (91918004373289 : ℚ) / 576460752303423488⟩, ⟨(-1336062640666781 : ℚ) / 1152921504606846976, (-1122443792422575 : ℚ) / 1152921504606846976⟩, ⟨(-1520651949383629 : ℚ) / 1152921504606846976, (-1331781341479603 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.N0ReturnTrace.Q2.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
