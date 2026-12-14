/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState46
import ABCFlow.Leg8Data.Q0TangentState45
import ABCFlow.Leg8Trace.Q0Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(21790468678501 : ℚ) / 288230376151711744, (102109993359261 : ℚ) / 1152921504606846976⟩, ⟨(-69720736330759 : ℚ) / 1152921504606846976, (-57905943474835 : ℚ) / 1152921504606846976⟩, ⟨(30243665075653 : ℚ) / 576460752303423488, (17854676926743 : ℚ) / 288230376151711744⟩], ![⟨(419339876849511 : ℚ) / 1152921504606846976, (248592799261299 : ℚ) / 576460752303423488⟩, ⟨(-116278097711023 : ℚ) / 144115188075855872, (-890326868488067 : ℚ) / 1152921504606846976⟩, ⟨(-241559245528997 : ℚ) / 1152921504606846976, (-153213081756221 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg8Trace.Q0.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
