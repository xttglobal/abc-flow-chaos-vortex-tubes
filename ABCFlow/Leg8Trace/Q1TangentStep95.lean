/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState96
import ABCFlow.Leg8Data.Q1TangentState95
import ABCFlow.Leg8Trace.Q1Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-16280671214431 : ℚ) / 72057594037927936, (-57355191775845 : ℚ) / 288230376151711744⟩, ⟨(-161893205870165 : ℚ) / 144115188075855872, (-151661728663821 : ℚ) / 144115188075855872⟩, ⟨(-334694051979463 : ℚ) / 288230376151711744, (-1253594775457121 : ℚ) / 1152921504606846976⟩], ![⟨(-427048384613471 : ℚ) / 576460752303423488, (-380550905674123 : ℚ) / 576460752303423488⟩, ⟨(-4394167832877583 : ℚ) / 1152921504606846976, (-4099774949132327 : ℚ) / 1152921504606846976⟩, ⟨(-4400896261422625 : ℚ) / 1152921504606846976, (-4087022520162689 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg8Trace.Q1.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
