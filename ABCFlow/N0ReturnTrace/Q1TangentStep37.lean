/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState38
import ABCFlow.N0ReturnData.Q1TangentState37
import ABCFlow.N0ReturnTrace.Q1Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(24199871293189 : ℚ) / 1152921504606846976, (7022080599941 : ℚ) / 288230376151711744⟩, ⟨(-14546312193485 : ℚ) / 1152921504606846976, (-2981194490597 : ℚ) / 288230376151711744⟩, ⟨(16883339611541 : ℚ) / 1152921504606846976, (9708410531659 : ℚ) / 576460752303423488⟩], ![⟨(104162837819491 : ℚ) / 1152921504606846976, (126142684276795 : ℚ) / 1152921504606846976⟩, ⟨(-802902058582273 : ℚ) / 1152921504606846976, (-399722827944127 : ℚ) / 576460752303423488⟩, ⟨(-633357265742863 : ℚ) / 1152921504606846976, (-302934639471819 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.N0ReturnTrace.Q1.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
