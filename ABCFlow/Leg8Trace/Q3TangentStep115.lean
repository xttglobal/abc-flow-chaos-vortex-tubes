/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState116
import ABCFlow.Leg8Data.Q3TangentState115
import ABCFlow.Leg8Trace.Q3Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(106407390041623 : ℚ) / 1152921504606846976, (129885917606977 : ℚ) / 1152921504606846976⟩, ⟨(-17722038874625 : ℚ) / 144115188075855872, (-100239360178739 : ℚ) / 1152921504606846976⟩, ⟨(-150989830086755 : ℚ) / 576460752303423488, (-288940842678489 : ℚ) / 1152921504606846976⟩], ![⟨(481756746435245 : ℚ) / 1152921504606846976, (578287033749859 : ℚ) / 1152921504606846976⟩, ⟨(-440943708496073 : ℚ) / 1152921504606846976, (-34120420698519 : ℚ) / 144115188075855872⟩, ⟨(-547334964262229 : ℚ) / 576460752303423488, (-528136559113475 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg8Trace.Q3.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
