/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState112
import ABCFlow.Leg8Data.Q3TangentState111
import ABCFlow.Leg8Trace.Q3Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(17418673804793 : ℚ) / 576460752303423488, (27469513732555 : ℚ) / 576460752303423488⟩, ⟨(-301832289371967 : ℚ) / 1152921504606846976, (-15753980462209 : ℚ) / 72057594037927936⟩, ⟨(-380276185572693 : ℚ) / 1152921504606846976, (-339769904599115 : ℚ) / 1152921504606846976⟩], ![⟨(115889220623167 : ℚ) / 576460752303423488, (18944478424659 : ℚ) / 72057594037927936⟩, ⟨(-514799486175411 : ℚ) / 576460752303423488, (-211035792803481 : ℚ) / 288230376151711744⟩, ⟨(-650404462520965 : ℚ) / 576460752303423488, (-72822342779867 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg8Trace.Q3.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
