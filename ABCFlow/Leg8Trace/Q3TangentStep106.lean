/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState107
import ABCFlow.Leg8Data.Q3TangentState106
import ABCFlow.Leg8Trace.Q3Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-76099021476699 : ℚ) / 1152921504606846976, (-23194891104849 : ℚ) / 576460752303423488⟩, ⟨(-297835094851139 : ℚ) / 576460752303423488, (-255425862818869 : ℚ) / 576460752303423488⟩, ⟨(-656271914299761 : ℚ) / 1152921504606846976, (-284155723526343 : ℚ) / 576460752303423488⟩], ![⟨(-9025873526329 : ℚ) / 72057594037927936, (-38935397856577 : ℚ) / 1152921504606846976⟩, ⟨(-513415157218791 : ℚ) / 288230376151711744, (-1751747497718321 : ℚ) / 1152921504606846976⟩, ⟨(-2187832147861777 : ℚ) / 1152921504606846976, (-1885001096869467 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg8Trace.Q3.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
