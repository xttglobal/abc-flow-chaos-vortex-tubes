/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState98
import ABCFlow.Leg6Data.Q3TangentState97
import ABCFlow.Leg6Trace.Q3Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-18917057244445 : ℚ) / 576460752303423488, (-16467616309349 : ℚ) / 576460752303423488⟩, ⟨(-24487661463343 : ℚ) / 576460752303423488, (-11163300516577 : ℚ) / 288230376151711744⟩, ⟨(-86354436664425 : ℚ) / 1152921504606846976, (-83951476733517 : ℚ) / 1152921504606846976⟩], ![⟨(113456284125591 : ℚ) / 1152921504606846976, (68062023866597 : ℚ) / 576460752303423488⟩, ⟨(-270561508096925 : ℚ) / 288230376151711744, (-1075854515022047 : ℚ) / 1152921504606846976⟩, ⟨(-229071002125133 : ℚ) / 288230376151711744, (-222283306712477 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg6Trace.Q3.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
