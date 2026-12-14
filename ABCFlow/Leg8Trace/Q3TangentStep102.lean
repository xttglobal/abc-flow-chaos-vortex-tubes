/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState103
import ABCFlow.Leg8Data.Q3TangentState102
import ABCFlow.Leg8Trace.Q3Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-24263497727445 : ℚ) / 144115188075855872, (-161156095095055 : ℚ) / 1152921504606846976⟩, ⟨(-959565633501227 : ℚ) / 1152921504606846976, (-425299004146481 : ℚ) / 576460752303423488⟩, ⟨(-1031209187078235 : ℚ) / 1152921504606846976, (-459809526688111 : ℚ) / 576460752303423488⟩], ![⟨(-139560439323705 : ℚ) / 288230376151711744, (-435302163995115 : ℚ) / 1152921504606846976⟩, ⟨(-411415841545281 : ℚ) / 144115188075855872, (-2904288598655477 : ℚ) / 1152921504606846976⟩, ⟨(-1713988424349913 : ℚ) / 576460752303423488, (-3038040878887359 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg8Trace.Q3.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
