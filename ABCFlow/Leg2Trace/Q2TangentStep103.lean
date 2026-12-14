/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState104
import ABCFlow.Leg2Data.Q2TangentState103
import ABCFlow.Leg2Trace.Q2Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-139207826009039 : ℚ) / 1152921504606846976, (-110791302364395 : ℚ) / 1152921504606846976⟩, ⟨(-737314517643483 : ℚ) / 1152921504606846976, (-644560840442203 : ℚ) / 1152921504606846976⟩, ⟨(-796982138566967 : ℚ) / 1152921504606846976, (-701819740906299 : ℚ) / 1152921504606846976⟩], ![⟨(-431215587960825 : ℚ) / 1152921504606846976, (-156128758813665 : ℚ) / 576460752303423488⟩, ⟨(-2873241562866011 : ℚ) / 1152921504606846976, (-2501317831845739 : ℚ) / 1152921504606846976⟩, ⟨(-1503259418227589 : ℚ) / 576460752303423488, (-1315747480258417 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg2Trace.Q2.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
