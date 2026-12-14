/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState126
import ABCFlow.Leg2Data.Q1TangentState125
import ABCFlow.Leg2Trace.Q1Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(27929447462531 : ℚ) / 72057594037927936, (262289291439799 : ℚ) / 576460752303423488⟩, ⟨(322917314189135 : ℚ) / 1152921504606846976, (398808722565681 : ℚ) / 1152921504606846976⟩, ⟨(-149134519207807 : ℚ) / 288230376151711744, (-519901417384787 : ℚ) / 1152921504606846976⟩], ![⟨(2089455290014173 : ℚ) / 1152921504606846976, (620527074070581 : ℚ) / 288230376151711744⟩, ⟨(1609752961311251 : ℚ) / 1152921504606846976, (1988382992882197 : ℚ) / 1152921504606846976⟩, ⟨(-2830073683104449 : ℚ) / 1152921504606846976, (-303304795734977 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg2Trace.Q1.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
