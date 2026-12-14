/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState106
import ABCFlow.Leg8Data.Q0TangentState105
import ABCFlow.Leg8Trace.Q0Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-25737501204207 : ℚ) / 288230376151711744, (-71440760043139 : ℚ) / 1152921504606846976⟩, ⟨(-672115402283455 : ℚ) / 1152921504606846976, (-578789261012683 : ℚ) / 1152921504606846976⟩, ⟨(-735071193238395 : ℚ) / 1152921504606846976, (-9966221171397 : ℚ) / 18014398509481984⟩], ![⟨(-116510062223193 : ℚ) / 576460752303423488, (-121154691370775 : ℚ) / 1152921504606846976⟩, ⟨(-2287295823576223 : ℚ) / 1152921504606846976, (-1960251264463901 : ℚ) / 1152921504606846976⟩, ⟨(-2417078159291189 : ℚ) / 1152921504606846976, (-1042682214655321 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg8Trace.Q0.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
