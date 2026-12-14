/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState19
import ABCFlow.Leg3Data.Q1TangentState18
import ABCFlow.Leg3Trace.Q1Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1669441648881 : ℚ) / 1152921504606846976, (1907171318415 : ℚ) / 1152921504606846976⟩, ⟨(-43379461913 : ℚ) / 144115188075855872, (-290050402583 : ℚ) / 1152921504606846976⟩, ⟨(1925064035631 : ℚ) / 1152921504606846976, (1052245999937 : ℚ) / 576460752303423488⟩], ![⟨(-98209332115965 : ℚ) / 1152921504606846976, (-41916372619229 : ℚ) / 576460752303423488⟩, ⟨(-486080359063977 : ℚ) / 1152921504606846976, (-229235365883207 : ℚ) / 576460752303423488⟩, ⟨(-452583385728049 : ℚ) / 1152921504606846976, (-425252068305673 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg3Trace.Q1.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
