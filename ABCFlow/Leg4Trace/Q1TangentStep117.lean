/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState118
import ABCFlow.Leg4Data.Q1TangentState117
import ABCFlow.Leg4Trace.Q1Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(111274383706203 : ℚ) / 1152921504606846976, (134992883935061 : ℚ) / 1152921504606846976⟩, ⟨(-60028033147439 : ℚ) / 576460752303423488, (-19818979713593 : ℚ) / 288230376151711744⟩, ⟨(-73408431088435 : ℚ) / 288230376151711744, (-8872043213353 : ℚ) / 36028797018963968⟩], ![⟨(485035855704557 : ℚ) / 1152921504606846976, (146309333546295 : ℚ) / 288230376151711744⟩, ⟨(-46478131906915 : ℚ) / 144115188075855872, (-204798620713281 : ℚ) / 1152921504606846976⟩, ⟨(-1081242091587501 : ℚ) / 1152921504606846976, (-1039688729272305 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg4Trace.Q1.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
