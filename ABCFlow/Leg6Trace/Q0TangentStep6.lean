/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState7
import ABCFlow.Leg6Data.Q0TangentState6
import ABCFlow.Leg6Trace.Q0Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-6839441044801 : ℚ) / 576460752303423488, (-3318427561763 : ℚ) / 288230376151711744⟩, ⟨(-2259706611171 : ℚ) / 288230376151711744, (-3918384659173 : ℚ) / 576460752303423488⟩, ⟨(167138760139 : ℚ) / 144115188075855872, (732528051331 : ℚ) / 576460752303423488⟩], ![⟨(-2883361262643 : ℚ) / 144115188075855872, (-8756924647371 : ℚ) / 576460752303423488⟩, ⟨(112221784806773 : ℚ) / 1152921504606846976, (116782985654915 : ℚ) / 1152921504606846976⟩, ⟨(40660214629707 : ℚ) / 576460752303423488, (96851793057325 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg6Trace.Q0.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
