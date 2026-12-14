/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState61
import ABCFlow.Leg2Data.Q3TangentState60
import ABCFlow.Leg2Trace.Q3Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(301258616021755 : ℚ) / 576460752303423488, (645399377127339 : ℚ) / 1152921504606846976⟩, ⟨(-592784624093401 : ℚ) / 1152921504606846976, (-546108306444331 : ℚ) / 1152921504606846976⟩, ⟨(14510758600021 : ℚ) / 36028797018963968, (248823763098745 : ℚ) / 576460752303423488⟩], ![⟨(3559827251723007 : ℚ) / 1152921504606846976, (3822013516380335 : ℚ) / 1152921504606846976⟩, ⟨(-1968315758889217 : ℚ) / 576460752303423488, (-1827743673644951 : ℚ) / 576460752303423488⟩, ⟨(2852791237602257 : ℚ) / 1152921504606846976, (777353960087715 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg2Trace.Q3.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
