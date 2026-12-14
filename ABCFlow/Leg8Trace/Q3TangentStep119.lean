/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState120
import ABCFlow.Leg8Data.Q3TangentState119
import ABCFlow.Leg8Trace.Q3Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(12692933633201 : ℚ) / 72057594037927936, (242597500138825 : ℚ) / 1152921504606846976⟩, ⟨(15820169967317 : ℚ) / 1152921504606846976, (66248947567443 : ℚ) / 1152921504606846976⟩, ⟨(-10996536268111 : ℚ) / 36028797018963968, (-320992694707155 : ℚ) / 1152921504606846976⟩], ![⟨(426921231815707 : ℚ) / 576460752303423488, (1025885590177405 : ℚ) / 1152921504606846976⟩, ⟨(178456077336547 : ℚ) / 1152921504606846976, (194920620394765 : ℚ) / 576460752303423488⟩, ⟨(-1396532072938731 : ℚ) / 1152921504606846976, (-619081893703613 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg8Trace.Q3.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
