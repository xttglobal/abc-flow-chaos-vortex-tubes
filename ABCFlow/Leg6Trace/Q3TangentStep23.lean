/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState24
import ABCFlow.Leg6Data.Q3TangentState23
import ABCFlow.Leg6Trace.Q3Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(-7053355866913 : ℚ) / 576460752303423488, (-6169821380413 : ℚ) / 576460752303423488⟩, ⟨(-32738806233603 : ℚ) / 1152921504606846976, (-15308761023305 : ℚ) / 576460752303423488⟩, ⟨(-10687840540639 : ℚ) / 1152921504606846976, (-8627280562913 : ℚ) / 1152921504606846976⟩], ![⟨(-135189927605001 : ℚ) / 576460752303423488, (-248866864452985 : ℚ) / 1152921504606846976⟩, ⟨(622295320033525 : ℚ) / 1152921504606846976, (709304868013307 : ℚ) / 1152921504606846976⟩, ⟨(403293310688405 : ℚ) / 576460752303423488, (905842715628371 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg6Trace.Q3.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
