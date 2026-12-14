/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState94
import ABCFlow.Leg4Data.Q2TangentState93
import ABCFlow.Leg4Trace.Q2Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-127033887391637 : ℚ) / 1152921504606846976, (-92079401740239 : ℚ) / 1152921504606846976⟩, ⟨(-466045931846397 : ℚ) / 576460752303423488, (-831622133857715 : ℚ) / 1152921504606846976⟩, ⟨(-964099289536145 : ℚ) / 1152921504606846976, (-867049674215775 : ℚ) / 1152921504606846976⟩], ![⟨(-470417119249399 : ℚ) / 1152921504606846976, (-358149794821557 : ℚ) / 1152921504606846976⟩, ⟨(-1632717685925589 : ℚ) / 576460752303423488, (-2902815262547425 : ℚ) / 1152921504606846976⟩, ⟨(-1614667571085757 : ℚ) / 576460752303423488, (-1434620255108169 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg4Trace.Q2.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
