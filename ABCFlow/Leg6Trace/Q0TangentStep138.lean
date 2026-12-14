/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState139
import ABCFlow.Leg6Data.Q0TangentState138
import ABCFlow.Leg6Trace.Q0Step138

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step138 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step138
  inputBox := box138
  outputBox := box139
  tubeBox := ![![⟨(-274137333580737 : ℚ) / 1152921504606846976, (-124654798432409 : ℚ) / 576460752303423488⟩, ⟨(328082670663731 : ℚ) / 1152921504606846976, (169073475652749 : ℚ) / 576460752303423488⟩, ⟨(61154111352925 : ℚ) / 288230376151711744, (298957738157281 : ℚ) / 1152921504606846976⟩], ![⟨(587427581917525 : ℚ) / 1152921504606846976, (716645606477893 : ℚ) / 1152921504606846976⟩, ⟨(-1283323078109215 : ℚ) / 1152921504606846976, (-1199762841651135 : ℚ) / 1152921504606846976⟩, ⟨(-158457778572221 : ℚ) / 576460752303423488, (-31258989813415 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step138_accepted : step138.check = true := by
  apply step138.check_of_parts ABCFlow.Leg6Trace.Q0.step138_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
