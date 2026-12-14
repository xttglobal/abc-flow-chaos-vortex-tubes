/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState174
import ABCFlow.Leg6Data.Q1TangentState173
import ABCFlow.Leg6Trace.Q1Step173

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step173 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step173
  inputBox := box173
  outputBox := box174
  tubeBox := ![![⟨(-97629676318051 : ℚ) / 1152921504606846976, (-34456809788549 : ℚ) / 576460752303423488⟩, ⟨(79561072726351 : ℚ) / 288230376151711744, (24228913944943 : ℚ) / 72057594037927936⟩, ⟨(221416716592021 : ℚ) / 576460752303423488, (248619753760695 : ℚ) / 576460752303423488⟩], ![⟨(95020842849555 : ℚ) / 288230376151711744, (231723030630223 : ℚ) / 576460752303423488⟩, ⟨(-251761869409657 : ℚ) / 288230376151711744, (-797387276573481 : ℚ) / 1152921504606846976⟩, ⟨(-1224076782587999 : ℚ) / 1152921504606846976, (-269400431306779 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step173_accepted : step173.check = true := by
  apply step173.check_of_parts ABCFlow.Leg6Trace.Q1.step173_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
