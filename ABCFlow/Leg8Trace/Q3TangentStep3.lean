/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState4
import ABCFlow.Leg8Data.Q3TangentState3
import ABCFlow.Leg8Trace.Q3Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-795762916649 : ℚ) / 1152921504606846976, (-739679410217 : ℚ) / 1152921504606846976⟩, ⟨(-135129963713 : ℚ) / 72057594037927936, (-1043177537279 : ℚ) / 576460752303423488⟩, ⟨(693502250711 : ℚ) / 1152921504606846976, (918097619617 : ℚ) / 1152921504606846976⟩], ![⟨(-1474381116025 : ℚ) / 4503599627370496, (-373301367848001 : ℚ) / 1152921504606846976⟩, ⟨(-1280348427409 : ℚ) / 144115188075855872, (19191998840387 : ℚ) / 576460752303423488⟩, ⟨(-6974427690503 : ℚ) / 144115188075855872, (-39602579631683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg8Trace.Q3.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
