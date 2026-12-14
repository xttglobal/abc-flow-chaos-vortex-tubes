/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState109
import ABCFlow.Leg6Data.Q1TangentState108
import ABCFlow.Leg6Trace.Q1Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-197990783006131 : ℚ) / 1152921504606846976, (-42159884507501 : ℚ) / 288230376151711744⟩, ⟨(71710413466515 : ℚ) / 1152921504606846976, (48813641490683 : ℚ) / 576460752303423488⟩, ⟨(-176100371181359 : ℚ) / 1152921504606846976, (-157156516856269 : ℚ) / 1152921504606846976⟩], ![⟨(702857052061261 : ℚ) / 1152921504606846976, (417561948461097 : ℚ) / 576460752303423488⟩, ⟨(-672299852391913 : ℚ) / 576460752303423488, (-1261961927505369 : ℚ) / 1152921504606846976⟩, ⟨(-9769493408071 : ℚ) / 72057594037927936, (-1975359668305 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg6Trace.Q1.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
