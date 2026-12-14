/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState54
import ABCFlow.Leg8Data.Q3TangentState53
import ABCFlow.Leg8Trace.Q3Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(153006536518809 : ℚ) / 576460752303423488, (177770373582793 : ℚ) / 576460752303423488⟩, ⟨(-290288888446165 : ℚ) / 1152921504606846976, (-61240334418299 : ℚ) / 288230376151711744⟩, ⟨(14273840775381 : ℚ) / 72057594037927936, (133799992336581 : ℚ) / 576460752303423488⟩], ![⟨(1563594812481711 : ℚ) / 1152921504606846976, (1827378244875109 : ℚ) / 1152921504606846976⟩, ⟨(-122171820985739 : ℚ) / 72057594037927936, (-862039926200773 : ℚ) / 576460752303423488⟩, ⟨(29026376465425 : ℚ) / 36028797018963968, (295008522624473 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg8Trace.Q3.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
