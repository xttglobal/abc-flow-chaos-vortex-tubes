/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState124
import ABCFlow.N0ReturnData.Q1TangentState123
import ABCFlow.N0ReturnTrace.Q1Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(178273145141559 : ℚ) / 576460752303423488, (13222639053117 : ℚ) / 36028797018963968⟩, ⟨(217470482295975 : ℚ) / 1152921504606846976, (143694667897383 : ℚ) / 576460752303423488⟩, ⟨(-126408323154313 : ℚ) / 288230376151711744, (-110028612841733 : ℚ) / 288230376151711744⟩], ![⟨(1557290618677545 : ℚ) / 1152921504606846976, (1868678993091365 : ℚ) / 1152921504606846976⟩, ⟨(262403112285787 : ℚ) / 288230376151711744, (1370560523570039 : ℚ) / 1152921504606846976⟩, ⟨(-2214711232756973 : ℚ) / 1152921504606846976, (-1889669637755107 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.N0ReturnTrace.Q1.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
