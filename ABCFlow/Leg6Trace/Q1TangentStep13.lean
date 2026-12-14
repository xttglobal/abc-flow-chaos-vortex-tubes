/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState14
import ABCFlow.Leg6Data.Q1TangentState13
import ABCFlow.Leg6Trace.Q1Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(-17198062616585 : ℚ) / 1152921504606846976, (-2085728459597 : ℚ) / 144115188075855872⟩, ⟨(-16947123301395 : ℚ) / 1152921504606846976, (-7889317929283 : ℚ) / 576460752303423488⟩, ⟨(678663757285 : ℚ) / 1152921504606846976, (122418939787 : ℚ) / 144115188075855872⟩], ![⟨(-86707628339973 : ℚ) / 1152921504606846976, (-4657368524753 : ℚ) / 72057594037927936⟩, ⟨(179877152487647 : ℚ) / 1152921504606846976, (199044084636341 : ℚ) / 1152921504606846976⟩, ⟨(226320473076613 : ℚ) / 1152921504606846976, (257638460339231 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg6Trace.Q1.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
