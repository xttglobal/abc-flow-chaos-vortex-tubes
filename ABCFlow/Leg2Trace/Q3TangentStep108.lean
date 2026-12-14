/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState109
import ABCFlow.Leg2Data.Q3TangentState108
import ABCFlow.Leg2Trace.Q3Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-20976377160037 : ℚ) / 1152921504606846976, (273218235753 : ℚ) / 576460752303423488⟩, ⟨(-196474845621731 : ℚ) / 576460752303423488, (-167528467776245 : ℚ) / 576460752303423488⟩, ⟨(-445267167812069 : ℚ) / 1152921504606846976, (-193904987096179 : ℚ) / 576460752303423488⟩], ![⟨(31788424518189 : ℚ) / 1152921504606846976, (117115290880649 : ℚ) / 1152921504606846976⟩, ⟨(-771382968008853 : ℚ) / 576460752303423488, (-1305174655580197 : ℚ) / 1152921504606846976⟩, ⟨(-212659318442703 : ℚ) / 144115188075855872, (-1478092417284063 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg2Trace.Q3.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
