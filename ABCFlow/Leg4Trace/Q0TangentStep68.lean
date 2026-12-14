/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState69
import ABCFlow.Leg4Data.Q0TangentState68
import ABCFlow.Leg4Trace.Q0Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(1770861405241 : ℚ) / 4503599627370496, (63851628238179 : ℚ) / 144115188075855872⟩, ⟨(-495009939714071 : ℚ) / 1152921504606846976, (-440732058877079 : ℚ) / 1152921504606846976⟩, ⟨(141410915644233 : ℚ) / 576460752303423488, (86334519223577 : ℚ) / 288230376151711744⟩], ![⟨(579600273782919 : ℚ) / 288230376151711744, (2660061856223721 : ℚ) / 1152921504606846976⟩, ⟨(-2908215525873489 : ℚ) / 1152921504606846976, (-1284599566233517 : ℚ) / 576460752303423488⟩, ⟨(463475866143601 : ℚ) / 288230376151711744, (1091826822871213 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg4Trace.Q0.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
