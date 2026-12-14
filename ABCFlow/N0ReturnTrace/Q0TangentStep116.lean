/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState117
import ABCFlow.N0ReturnData.Q0TangentState116
import ABCFlow.N0ReturnTrace.Q0Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(120147569473293 : ℚ) / 1152921504606846976, (144624575113165 : ℚ) / 1152921504606846976⟩, ⟨(-92124474430963 : ℚ) / 1152921504606846976, (-26382680949201 : ℚ) / 576460752303423488⟩, ⟨(-139345895920943 : ℚ) / 576460752303423488, (-271476886496353 : ℚ) / 1152921504606846976⟩], ![⟨(555005926208457 : ℚ) / 1152921504606846976, (663199552806703 : ℚ) / 1152921504606846976⟩, ⟨(-268577837132445 : ℚ) / 1152921504606846976, (-98867379699549 : ℚ) / 1152921504606846976⟩, ⟨(-1105758853765753 : ℚ) / 1152921504606846976, (-130807221766475 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.N0ReturnTrace.Q0.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
