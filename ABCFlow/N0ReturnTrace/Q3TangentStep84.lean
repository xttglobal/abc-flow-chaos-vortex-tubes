/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState85
import ABCFlow.N0ReturnData.Q3TangentState84
import ABCFlow.N0ReturnTrace.Q3Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(33772609289509 : ℚ) / 576460752303423488, (21237904470645 : ℚ) / 288230376151711744⟩, ⟨(-378706339140535 : ℚ) / 1152921504606846976, (-335585133058345 : ℚ) / 1152921504606846976⟩, ⟨(-429129584361787 : ℚ) / 1152921504606846976, (-381791211480395 : ℚ) / 1152921504606846976⟩], ![⟨(83456597963991 : ℚ) / 576460752303423488, (236792595072921 : ℚ) / 1152921504606846976⟩, ⟨(-737971664756911 : ℚ) / 576460752303423488, (-1325231377068371 : ℚ) / 1152921504606846976⟩, ⟨(-696804100734073 : ℚ) / 576460752303423488, (-1206287470177517 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.N0ReturnTrace.Q3.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
