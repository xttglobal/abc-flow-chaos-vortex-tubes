/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState85
import ABCFlow.Leg8Data.Q0TangentState84
import ABCFlow.Leg8Trace.Q0Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(18430462654137 : ℚ) / 288230376151711744, (92228710866199 : ℚ) / 1152921504606846976⟩, ⟨(-50277692591287 : ℚ) / 144115188075855872, (-178290885321475 : ℚ) / 576460752303423488⟩, ⟨(-227972929768209 : ℚ) / 576460752303423488, (-202784397383041 : ℚ) / 576460752303423488⟩], ![⟨(169919404574215 : ℚ) / 1152921504606846976, (239426551738509 : ℚ) / 1152921504606846976⟩, ⟨(-365191621957343 : ℚ) / 288230376151711744, (-656271109012235 : ℚ) / 576460752303423488⟩, ⟨(-1373238827784103 : ℚ) / 1152921504606846976, (-593692799265459 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg8Trace.Q0.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
