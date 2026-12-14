/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState20
import ABCFlow.Leg8Data.Q0TangentState19
import ABCFlow.Leg8Trace.Q0Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(584468551129 : ℚ) / 288230376151711744, (2658622434437 : ℚ) / 1152921504606846976⟩, ⟨(-192264736963 : ℚ) / 576460752303423488, (-337906246265 : ℚ) / 1152921504606846976⟩, ⟨(2577586282053 : ℚ) / 1152921504606846976, (2824865892977 : ℚ) / 1152921504606846976⟩], ![⟨(-85012930706121 : ℚ) / 1152921504606846976, (-36034673516543 : ℚ) / 576460752303423488⟩, ⟨(-514792213916703 : ℚ) / 1152921504606846976, (-243422106429263 : ℚ) / 576460752303423488⟩, ⟨(-240477799840409 : ℚ) / 576460752303423488, (-453587711398411 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg8Trace.Q0.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
