/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState7
import ABCFlow.Leg8Data.Q3TangentState6
import ABCFlow.Leg8Trace.Q3Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-539515164987 : ℚ) / 1152921504606846976, (-97170340917 : ℚ) / 288230376151711744⟩, ⟨(-2078798029265 : ℚ) / 1152921504606846976, (-1973562100591 : ℚ) / 1152921504606846976⟩, ⟨(587543524267 : ℚ) / 576460752303423488, (1301872362665 : ℚ) / 1152921504606846976⟩], ![⟨(-175671489904147 : ℚ) / 576460752303423488, (-332808450686995 : ℚ) / 1152921504606846976⟩, ⟨(-141549095138291 : ℚ) / 1152921504606846976, (-48901770400781 : ℚ) / 576460752303423488⟩, ⟨(-120740729781089 : ℚ) / 1152921504606846976, (-96130083889963 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg8Trace.Q3.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
