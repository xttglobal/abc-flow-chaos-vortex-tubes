/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState75
import ABCFlow.Leg2Data.Q3TangentState74
import ABCFlow.Leg2Trace.Q3Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(95462256592625 : ℚ) / 576460752303423488, (107545846839837 : ℚ) / 576460752303423488⟩, ⟨(-111204033106417 : ℚ) / 576460752303423488, (-203851056982731 : ℚ) / 1152921504606846976⟩, ⟨(-61083225483599 : ℚ) / 1152921504606846976, (-11693139227425 : ℚ) / 576460752303423488⟩], ![⟨(433410001135365 : ℚ) / 576460752303423488, (513170121451781 : ℚ) / 576460752303423488⟩, ⟨(-1310275653863205 : ℚ) / 1152921504606846976, (-1162506610704653 : ℚ) / 1152921504606846976⟩, ⟨(119348988331817 : ℚ) / 1152921504606846976, (160129933046603 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg2Trace.Q3.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
