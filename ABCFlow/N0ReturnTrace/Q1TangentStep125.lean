/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState126
import ABCFlow.N0ReturnData.Q1TangentState125
import ABCFlow.N0ReturnTrace.Q1Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(7496347716773 : ℚ) / 18014398509481984, (563832026078051 : ℚ) / 1152921504606846976⟩, ⟨(86704566026593 : ℚ) / 288230376151711744, (107202559844531 : ℚ) / 288230376151711744⟩, ⟨(-640991997270247 : ℚ) / 1152921504606846976, (-557995089239497 : ℚ) / 1152921504606846976⟩], ![⟨(1046252324491007 : ℚ) / 576460752303423488, (2489246644500809 : ℚ) / 1152921504606846976⟩, ⟨(1612639932393027 : ℚ) / 1152921504606846976, (1994739218975327 : ℚ) / 1152921504606846976⟩, ⟨(-2837469766021409 : ℚ) / 1152921504606846976, (-1214685073510631 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.N0ReturnTrace.Q1.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
