/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState181
import ABCFlow.Leg6Data.Q3TangentState180
import ABCFlow.Leg6Trace.Q3Step180

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step180 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step180
  inputBox := box180
  outputBox := box181
  tubeBox := ![![⟨(-80278414288065 : ℚ) / 288230376151711744, (-258000753609847 : ℚ) / 1152921504606846976⟩, ⟨(-59087875721837 : ℚ) / 1152921504606846976, (7397779565199 : ℚ) / 576460752303423488⟩, ⟨(418307160972531 : ℚ) / 1152921504606846976, (467921646819541 : ℚ) / 1152921504606846976⟩], ![⟨(436756124695205 : ℚ) / 576460752303423488, (1107293658078237 : ℚ) / 1152921504606846976⟩, ⟨(70008097019517 : ℚ) / 1152921504606846976, (80926658330437 : ℚ) / 288230376151711744⟩, ⟨(-1392953342245987 : ℚ) / 1152921504606846976, (-583551121366959 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step180_accepted : step180.check = true := by
  apply step180.check_of_parts ABCFlow.Leg6Trace.Q3.step180_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
