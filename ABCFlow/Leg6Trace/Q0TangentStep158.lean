/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState159
import ABCFlow.Leg6Data.Q0TangentState158
import ABCFlow.Leg6Trace.Q0Step158

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step158 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step158
  inputBox := box158
  outputBox := box159
  tubeBox := ![![⟨(194150635038757 : ℚ) / 576460752303423488, (202596678807253 : ℚ) / 576460752303423488⟩, ⟨(1905352116440187 : ℚ) / 1152921504606846976, (1973742841873109 : ℚ) / 1152921504606846976⟩, ⟨(2001272515229417 : ℚ) / 1152921504606846976, (2059833708852203 : ℚ) / 1152921504606846976⟩], ![⟨(-114681067121249 : ℚ) / 144115188075855872, (-53081228804949 : ℚ) / 72057594037927936⟩, ⟨(-2473133584310341 : ℚ) / 576460752303423488, (-4708356778917861 : ℚ) / 1152921504606846976⟩, ⟨(-1220773808957837 : ℚ) / 288230376151711744, (-2336795996181417 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step158_accepted : step158.check = true := by
  apply step158.check_of_parts ABCFlow.Leg6Trace.Q0.step158_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
