/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState10
import ABCFlow.Leg6Data.Q2TangentState9
import ABCFlow.Leg6Trace.Q2Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-15150848020635 : ℚ) / 1152921504606846976, (-7311581103377 : ℚ) / 576460752303423488⟩, ⟨(-12400287009501 : ℚ) / 1152921504606846976, (-11277621583979 : ℚ) / 1152921504606846976⟩, ⟨(1444983403761 : ℚ) / 1152921504606846976, (744994750741 : ℚ) / 576460752303423488⟩], ![⟨(-44584515563279 : ℚ) / 1152921504606846976, (-36550736447697 : ℚ) / 1152921504606846976⟩, ⟨(130105224413375 : ℚ) / 1152921504606846976, (4351835275423 : ℚ) / 36028797018963968⟩, ⟨(131731147189261 : ℚ) / 1152921504606846976, (75856322095343 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg6Trace.Q2.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
