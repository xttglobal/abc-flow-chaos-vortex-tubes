/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState43
import ABCFlow.Leg8Data.Q2TangentState42
import ABCFlow.Leg8Trace.Q2Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(27264545170167 : ℚ) / 576460752303423488, (63709517092345 : ℚ) / 1152921504606846976⟩, ⟨(-623022663053 : ℚ) / 18014398509481984, (-33018728881203 : ℚ) / 1152921504606846976⟩, ⟨(37282793504381 : ℚ) / 1152921504606846976, (43703705722849 : ℚ) / 1152921504606846976⟩], ![⟨(126793290841261 : ℚ) / 576460752303423488, (75387291370253 : ℚ) / 288230376151711744⟩, ⟨(-845341176665283 : ℚ) / 1152921504606846976, (-415145863936325 : ℚ) / 576460752303423488⟩, ⟨(-223493717030461 : ℚ) / 576460752303423488, (-193460020727005 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg8Trace.Q2.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
