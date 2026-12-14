/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState113
import ABCFlow.Leg8Data.Q3TangentState112
import ABCFlow.Leg8Trace.Q3Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(13207748213863 : ℚ) / 288230376151711744, (72439172870839 : ℚ) / 1152921504606846976⟩, ⟨(-258578611104959 : ℚ) / 1152921504606846976, (-53101177195135 : ℚ) / 288230376151711744⟩, ⟨(-350273498994811 : ℚ) / 1152921504606846976, (-317350337825333 : ℚ) / 1152921504606846976⟩], ![⟨(36625388980733 : ℚ) / 144115188075855872, (364800148659949 : ℚ) / 1152921504606846976⟩, ⟨(-873705146354383 : ℚ) / 1152921504606846976, (-698854695511237 : ℚ) / 1152921504606846976⟩, ⟨(-605760439054525 : ℚ) / 576460752303423488, (-137818858616959 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg8Trace.Q3.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
