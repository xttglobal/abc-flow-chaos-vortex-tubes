/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState149
import ABCFlow.Leg6Data.Q0TangentState148
import ABCFlow.Leg6Trace.Q0Step148

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step148 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step148
  inputBox := box148
  outputBox := box149
  tubeBox := ![![⟨(-18340890885477 : ℚ) / 576460752303423488, (3505955012555 : ℚ) / 576460752303423488⟩, ⟨(822581042564611 : ℚ) / 1152921504606846976, (943901593235915 : ℚ) / 1152921504606846976⟩, ⟨(228967035406783 : ℚ) / 288230376151711744, (1032599712582459 : ℚ) / 1152921504606846976⟩], ![⟨(-185273324011771 : ℚ) / 1152921504606846976, (-10100891017511 : ℚ) / 144115188075855872⟩, ⟨(-2479223600103157 : ℚ) / 1152921504606846976, (-16852589808305 : ℚ) / 9007199254740992⟩, ⟨(-2299649268183407 : ℚ) / 1152921504606846976, (-245796152841925 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step148_accepted : step148.check = true := by
  apply step148.check_of_parts ABCFlow.Leg6Trace.Q0.step148_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
