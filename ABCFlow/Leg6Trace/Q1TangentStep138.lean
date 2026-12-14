/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState139
import ABCFlow.Leg6Data.Q1TangentState138
import ABCFlow.Leg6Trace.Q1Step138

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step138 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step138
  inputBox := box138
  outputBox := box139
  tubeBox := ![![⟨(-137249920221947 : ℚ) / 576460752303423488, (-124812613587329 : ℚ) / 576460752303423488⟩, ⟨(164087356330671 : ℚ) / 576460752303423488, (84542424650291 : ℚ) / 288230376151711744⟩, ⟨(15262119225083 : ℚ) / 72057594037927936, (18660952342453 : ℚ) / 72057594037927936⟩], ![⟨(147554634518269 : ℚ) / 288230376151711744, (719929949564149 : ℚ) / 1152921504606846976⟩, ⟨(-321753759728195 : ℚ) / 288230376151711744, (-37593441101299 : ℚ) / 36028797018963968⟩, ⟨(-316942251931487 : ℚ) / 1152921504606846976, (-124436422263839 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step138_accepted : step138.check = true := by
  apply step138.check_of_parts ABCFlow.Leg6Trace.Q1.step138_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
