/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState73
import ABCFlow.Leg2Data.Q0TangentState72
import ABCFlow.Leg2Trace.Q0Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(231986097101545 : ℚ) / 1152921504606846976, (66281946241939 : ℚ) / 288230376151711744⟩, ⟨(-131178940332101 : ℚ) / 576460752303423488, (-14537585688887 : ℚ) / 72057594037927936⟩, ⟨(2188286023545 : ℚ) / 288230376151711744, (53101255347439 : ℚ) / 1152921504606846976⟩], ![⟨(1123946814418659 : ℚ) / 1152921504606846976, (669699054201465 : ℚ) / 576460752303423488⟩, ⟨(-1603436372231255 : ℚ) / 1152921504606846976, (-1389566753118923 : ℚ) / 1152921504606846976⟩, ⟨(121243755098353 : ℚ) / 288230376151711744, (364365844438707 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg2Trace.Q0.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
