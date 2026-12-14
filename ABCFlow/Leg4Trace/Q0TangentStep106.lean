/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState107
import ABCFlow.Leg4Data.Q0TangentState106
import ABCFlow.Leg4Trace.Q0Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-112574248095699 : ℚ) / 1152921504606846976, (-82718424781115 : ℚ) / 1152921504606846976⟩, ⟨(-707317410066613 : ℚ) / 1152921504606846976, (-612065637309989 : ℚ) / 1152921504606846976⟩, ⟨(-384050982594829 : ℚ) / 576460752303423488, (-334992894144117 : ℚ) / 576460752303423488⟩], ![⟨(-291194082902129 : ℚ) / 1152921504606846976, (-90700162687027 : ℚ) / 576460752303423488⟩, ⟨(-1223245648316611 : ℚ) / 576460752303423488, (-2103257967157245 : ℚ) / 1152921504606846976⟩, ⟨(-2580469574934221 : ℚ) / 1152921504606846976, (-2233705857188425 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg4Trace.Q0.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
