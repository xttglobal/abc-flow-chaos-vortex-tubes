/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState86
import ABCFlow.N0ReturnData.Q3TangentState85
import ABCFlow.N0ReturnTrace.Q3Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(12092750734331 : ℚ) / 288230376151711744, (68272612277195 : ℚ) / 1152921504606846976⟩, ⟨(-107281681190031 : ℚ) / 288230376151711744, (-189014012144409 : ℚ) / 576460752303423488⟩, ⟨(-240607076893353 : ℚ) / 576460752303423488, (-107110969838819 : ℚ) / 288230376151711744⟩], ![⟨(47925528165191 : ℚ) / 576460752303423488, (171768727056777 : ℚ) / 1152921504606846976⟩, ⟨(-411785857546303 : ℚ) / 288230376151711744, (-732684176374865 : ℚ) / 576460752303423488⟩, ⟨(-794500563357103 : ℚ) / 576460752303423488, (-1382280768655385 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.N0ReturnTrace.Q3.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
