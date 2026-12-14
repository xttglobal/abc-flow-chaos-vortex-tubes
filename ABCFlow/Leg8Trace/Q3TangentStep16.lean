/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState17
import ABCFlow.Leg8Data.Q3TangentState16
import ABCFlow.Leg8Trace.Q3Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(764950685295 : ℚ) / 576460752303423488, (1779310086735 : ℚ) / 1152921504606846976⟩, ⟨(-588108147953 : ℚ) / 1152921504606846976, (-475869946731 : ℚ) / 1152921504606846976⟩, ⟨(249557478701 : ℚ) / 144115188075855872, (2164656729123 : ℚ) / 1152921504606846976⟩], ![⟨(-32097542921613 : ℚ) / 288230376151711744, (-55304132972401 : ℚ) / 576460752303423488⟩, ⟨(-215963513448157 : ℚ) / 576460752303423488, (-404638316401383 : ℚ) / 1152921504606846976⟩, ⟨(-399510620127897 : ℚ) / 1152921504606846976, (-371918276217019 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg8Trace.Q3.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
