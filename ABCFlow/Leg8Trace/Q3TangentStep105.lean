/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState106
import ABCFlow.Leg8Data.Q3TangentState105
import ABCFlow.Leg8Trace.Q3Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-104004321972009 : ℚ) / 1152921504606846976, (-72345408498761 : ℚ) / 1152921504606846976⟩, ⟨(-676348455471515 : ℚ) / 1152921504606846976, (-582467565664721 : ℚ) / 1152921504606846976⟩, ⟨(-11555111363785 : ℚ) / 18014398509481984, (-641718445853309 : ℚ) / 1152921504606846976⟩], ![⟨(-240568679284193 : ℚ) / 1152921504606846976, (-126799837251835 : ℚ) / 1152921504606846976⟩, ⟨(-291174773283971 : ℚ) / 144115188075855872, (-998264966873747 : ℚ) / 576460752303423488⟩, ⟨(-2461914016375551 : ℚ) / 1152921504606846976, (-1062060590807443 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg8Trace.Q3.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
