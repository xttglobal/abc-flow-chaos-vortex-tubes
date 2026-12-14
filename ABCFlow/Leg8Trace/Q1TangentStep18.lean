/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState19
import ABCFlow.Leg8Data.Q1TangentState18
import ABCFlow.Leg8Trace.Q1Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(511695405521 : ℚ) / 288230376151711744, (1168964248045 : ℚ) / 576460752303423488⟩, ⟨(-429075560829 : ℚ) / 1152921504606846976, (-359022908011 : ℚ) / 1152921504606846976⟩, ⟨(589495466355 : ℚ) / 288230376151711744, (1288811227969 : ℚ) / 576460752303423488⟩], ![⟨(-12246456527819 : ℚ) / 144115188075855872, (-83586968002337 : ℚ) / 1152921504606846976⟩, ⟨(-15220614736279 : ℚ) / 36028797018963968, (-459231269706877 : ℚ) / 1152921504606846976⟩, ⟨(-113491046963295 : ℚ) / 288230376151711744, (-426509073689369 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg8Trace.Q1.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
