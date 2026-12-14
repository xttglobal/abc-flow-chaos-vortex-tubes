/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState116
import ABCFlow.Leg2Data.Q3TangentState115
import ABCFlow.Leg2Trace.Q3Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(94085342918119 : ℚ) / 1152921504606846976, (114320318854513 : ℚ) / 1152921504606846976⟩, ⟨(-119725108335317 : ℚ) / 1152921504606846976, (-42025078125615 : ℚ) / 576460752303423488⟩, ⟨(-130785459805139 : ℚ) / 576460752303423488, (-251129852704311 : ℚ) / 1152921504606846976⟩], ![⟨(120951201746431 : ℚ) / 288230376151711744, (144587306936511 : ℚ) / 288230376151711744⟩, ⟨(-420744257588795 : ℚ) / 1152921504606846976, (-256459949234185 : ℚ) / 1152921504606846976⟩, ⟨(-1082264424264327 : ℚ) / 1152921504606846976, (-1048500626729171 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg2Trace.Q3.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
