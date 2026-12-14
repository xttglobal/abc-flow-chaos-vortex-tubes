/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState16
import ABCFlow.Leg2Data.Q1TangentState15
import ABCFlow.Leg2Trace.Q1Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(141700401721 : ℚ) / 144115188075855872, (83789416667 : ℚ) / 72057594037927936⟩, ⟨(-304168767735 : ℚ) / 576460752303423488, (-246517163481 : ℚ) / 576460752303423488⟩, ⟨(812743228153 : ℚ) / 576460752303423488, (1751968069271 : ℚ) / 1152921504606846976⟩], ![⟨(-73193071359905 : ℚ) / 576460752303423488, (-126699687515059 : ℚ) / 1152921504606846976⟩, ⟨(-202123998806901 : ℚ) / 576460752303423488, (-94359218980309 : ℚ) / 288230376151711744⟩, ⟨(-2897118910513 : ℚ) / 9007199254740992, (-171587619150629 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg2Trace.Q1.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
