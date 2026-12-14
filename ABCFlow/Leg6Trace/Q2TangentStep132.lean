/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState133
import ABCFlow.Leg6Data.Q2TangentState132
import ABCFlow.Leg6Trace.Q2Step132

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step132 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step132
  inputBox := box132
  outputBox := box133
  tubeBox := ![![⟨(-485806054586701 : ℚ) / 1152921504606846976, (-424618947755625 : ℚ) / 1152921504606846976⟩, ⟨(201996533042119 : ℚ) / 576460752303423488, (229281051988771 : ℚ) / 576460752303423488⟩, ⟨(-14831287549561 : ℚ) / 144115188075855872, (-39718341264947 : ℚ) / 1152921504606846976⟩], ![⟨(184430408348203 : ℚ) / 144115188075855872, (1789996405245411 : ℚ) / 1152921504606846976⟩, ⟨(-1105690859219109 : ℚ) / 576460752303423488, (-1897704145519407 : ℚ) / 1152921504606846976⟩, ⟨(900206002188525 : ℚ) / 1152921504606846976, (1224086264893639 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step132_accepted : step132.check = true := by
  apply step132.check_of_parts ABCFlow.Leg6Trace.Q2.step132_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
