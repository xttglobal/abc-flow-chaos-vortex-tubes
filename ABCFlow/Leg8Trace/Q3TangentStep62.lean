/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState63
import ABCFlow.Leg8Data.Q3TangentState62
import ABCFlow.Leg8Trace.Q3Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(733512305613115 : ℚ) / 1152921504606846976, (374114544343315 : ℚ) / 576460752303423488⟩, ⟨(-703075101190041 : ℚ) / 1152921504606846976, (-680786243186609 : ℚ) / 1152921504606846976⟩, ⟨(138818978254713 : ℚ) / 288230376151711744, (570782727513067 : ℚ) / 1152921504606846976⟩], ![⟨(3783265959621105 : ℚ) / 1152921504606846976, (3863335024873773 : ℚ) / 1152921504606846976⟩, ⟨(-4046130807043831 : ℚ) / 1152921504606846976, (-3936142016307101 : ℚ) / 1152921504606846976⟩, ⟨(3095765543870761 : ℚ) / 1152921504606846976, (3188524208931431 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg8Trace.Q3.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
