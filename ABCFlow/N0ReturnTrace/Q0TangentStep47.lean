/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState48
import ABCFlow.N0ReturnData.Q0TangentState47
import ABCFlow.N0ReturnTrace.Q0Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(7067697770587 : ℚ) / 72057594037927936, (132595151900623 : ℚ) / 1152921504606846976⟩, ⟨(-95428093186941 : ℚ) / 1152921504606846976, (-79398688563709 : ℚ) / 1152921504606846976⟩, ⟨(2495857860901 : ℚ) / 36028797018963968, (94531982704345 : ℚ) / 1152921504606846976⟩], ![⟨(294877292590569 : ℚ) / 576460752303423488, (349096806159181 : ℚ) / 576460752303423488⟩, ⟨(-1045533168738783 : ℚ) / 1152921504606846976, (-976557976311911 : ℚ) / 1152921504606846976⟩, ⟨(-42432718621417 : ℚ) / 1152921504606846976, (73076537122975 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.N0ReturnTrace.Q0.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
