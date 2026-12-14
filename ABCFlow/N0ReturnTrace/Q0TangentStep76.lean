/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState77
import ABCFlow.N0ReturnData.Q0TangentState76
import ABCFlow.N0ReturnTrace.Q0Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(85667234883845 : ℚ) / 576460752303423488, (189954559238453 : ℚ) / 1152921504606846976⟩, ⟨(-216056851756301 : ℚ) / 1152921504606846976, (-207423985341465 : ℚ) / 1152921504606846976⟩, ⟨(-134075238415673 : ℚ) / 1152921504606846976, (-49372114591183 : ℚ) / 576460752303423488⟩], ![⟨(41178256546055 : ℚ) / 72057594037927936, (193200624197599 : ℚ) / 288230376151711744⟩, ⟨(-276154802021637 : ℚ) / 288230376151711744, (-1017845943762207 : ℚ) / 1152921504606846976⟩, ⟨(-12155700397255 : ℚ) / 72057594037927936, (-7204269254347 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.N0ReturnTrace.Q0.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
