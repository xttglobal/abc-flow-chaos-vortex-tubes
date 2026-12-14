/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState127
import ABCFlow.Leg6Data.Q1TangentState126
import ABCFlow.Leg6Trace.Q1Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(-453784877074059 : ℚ) / 576460752303423488, (-826121001970273 : ℚ) / 1152921504606846976⟩, ⟨(95753642772275 : ℚ) / 144115188075855872, (838273675524775 : ℚ) / 1152921504606846976⟩, ⟨(-619873629165823 : ℚ) / 1152921504606846976, (-531296444481157 : ℚ) / 1152921504606846976⟩], ![⟨(1734412592446485 : ℚ) / 576460752303423488, (3889538014013033 : ℚ) / 1152921504606846976⟩, ⟨(-2139685001644863 : ℚ) / 576460752303423488, (-1939311851643595 : ℚ) / 576460752303423488⟩, ⟨(724426834418591 : ℚ) / 288230376151711744, (3264011353616837 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg6Trace.Q1.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
