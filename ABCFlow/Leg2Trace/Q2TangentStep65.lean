/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState66
import ABCFlow.Leg2Data.Q2TangentState65
import ABCFlow.Leg2Trace.Q2Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(521275191211291 : ℚ) / 1152921504606846976, (572262468890529 : ℚ) / 1152921504606846976⟩, ⟨(-273215250910899 : ℚ) / 576460752303423488, (-250120471641899 : ℚ) / 576460752303423488⟩, ⟨(89150467097231 : ℚ) / 288230376151711744, (25639980073051 : ℚ) / 72057594037927936⟩], ![⟨(2979284466242083 : ℚ) / 1152921504606846976, (3312790951026315 : ℚ) / 1152921504606846976⟩, ⟨(-3552612138688137 : ℚ) / 1152921504606846976, (-1617184215326805 : ℚ) / 576460752303423488⟩, ⟨(2422830061014737 : ℚ) / 1152921504606846976, (1362355692406653 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg2Trace.Q2.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
