/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState94
import ABCFlow.Leg8Data.Q3TangentState93
import ABCFlow.Leg8Trace.Q3Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-51560448613115 : ℚ) / 288230376151711744, (-41834621819779 : ℚ) / 288230376151711744⟩, ⟨(-581307012444711 : ℚ) / 576460752303423488, (-1056024152323039 : ℚ) / 1152921504606846976⟩, ⟨(-74838260460919 : ℚ) / 72057594037927936, (-1092770424565251 : ℚ) / 1152921504606846976⟩], ![⟨(-355814933831367 : ℚ) / 576460752303423488, (-295258010111281 : ℚ) / 576460752303423488⟩, ⟨(-249273558686175 : ℚ) / 72057594037927936, (-3611805692762097 : ℚ) / 1152921504606846976⟩, ⟨(-493912308234647 : ℚ) / 144115188075855872, (-3571631641072767 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg8Trace.Q3.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
