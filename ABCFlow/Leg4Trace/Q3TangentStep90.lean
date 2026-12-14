/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState91
import ABCFlow.Leg4Data.Q3TangentState90
import ABCFlow.Leg4Trace.Q3Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-30160093695479 : ℚ) / 1152921504606846976, (-1994559583689 : ℚ) / 1152921504606846976⟩, ⟨(-163024698416025 : ℚ) / 288230376151711744, (-571595589934323 : ℚ) / 1152921504606846976⟩, ⟨(-695822257286685 : ℚ) / 1152921504606846976, (-309698522354449 : ℚ) / 576460752303423488⟩], ![⟨(-40750408529289 : ℚ) / 288230376151711744, (-69169737065895 : ℚ) / 1152921504606846976⟩, ⟨(-2328129355495337 : ℚ) / 1152921504606846976, (-2040967406387445 : ℚ) / 1152921504606846976⟩, ⟨(-1152296887998429 : ℚ) / 576460752303423488, (-1009485158065231 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg4Trace.Q3.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
