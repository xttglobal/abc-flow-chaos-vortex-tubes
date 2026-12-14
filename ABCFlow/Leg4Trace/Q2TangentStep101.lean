/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState102
import ABCFlow.Leg4Data.Q2TangentState101
import ABCFlow.Leg4Trace.Q2Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-235043694343339 : ℚ) / 1152921504606846976, (-107861244788857 : ℚ) / 576460752303423488⟩, ⟨(-1156378126974217 : ℚ) / 1152921504606846976, (-535553848137151 : ℚ) / 576460752303423488⟩, ⟨(-1215565305263915 : ℚ) / 1152921504606846976, (-1134277455306347 : ℚ) / 1152921504606846976⟩], ![⟨(-749857895101569 : ℚ) / 1152921504606846976, (-665852402167497 : ℚ) / 1152921504606846976⟩, ⟨(-2010208923168159 : ℚ) / 576460752303423488, (-3699486808944881 : ℚ) / 1152921504606846976⟩, ⟨(-4121283509785873 : ℚ) / 1152921504606846976, (-3817583619332569 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg4Trace.Q2.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
