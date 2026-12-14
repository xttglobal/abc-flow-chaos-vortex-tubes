/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState53
import ABCFlow.Leg6Data.Q1TangentState52
import ABCFlow.Leg6Trace.Q1Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(-3316529015649 : ℚ) / 288230376151711744, (-8381455282841 : ℚ) / 1152921504606846976⟩, ⟨(-21237755165735 : ℚ) / 576460752303423488, (-37697672176941 : ℚ) / 1152921504606846976⟩, ⟨(14850062305763 : ℚ) / 576460752303423488, (4235134110521 : ℚ) / 144115188075855872⟩], ![⟨(-19680495299913 : ℚ) / 1152921504606846976, (13130345713605 : ℚ) / 576460752303423488⟩, ⟨(-325763319553751 : ℚ) / 1152921504606846976, (-32740773733389 : ℚ) / 144115188075855872⟩, ⟨(129111809464271 : ℚ) / 288230376151711744, (539994713576711 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg6Trace.Q1.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
