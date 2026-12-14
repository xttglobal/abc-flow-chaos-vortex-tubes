/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState18
import ABCFlow.Leg8Data.Q3TangentState17
import ABCFlow.Leg8Trace.Q3Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1779095728671 : ℚ) / 1152921504606846976, (1023300091473 : ℚ) / 576460752303423488⟩, ⟨(-497700905213 : ℚ) / 1152921504606846976, (-25368764261 : ℚ) / 72057594037927936⟩, ⟨(270535383301 : ℚ) / 144115188075855872, (1178812285877 : ℚ) / 576460752303423488⟩], ![⟨(-28085712479823 : ℚ) / 288230376151711744, (-96336116154579 : ℚ) / 1152921504606846976⟩, ⟨(-229729676370109 : ℚ) / 576460752303423488, (-431857364552767 : ℚ) / 1152921504606846976⟩, ⟨(-426863056809645 : ℚ) / 1152921504606846976, (-199674434457713 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg8Trace.Q3.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
