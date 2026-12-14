/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState110
import ABCFlow.Leg3Data.Q1TangentState109
import ABCFlow.Leg3Trace.Q1Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-32014027135 : ℚ) / 9007199254740992, (7389729224691 : ℚ) / 576460752303423488⟩, ⟨(-82927540405057 : ℚ) / 288230376151711744, (-70479999371777 : ℚ) / 288230376151711744⟩, ⟨(-383763348969387 : ℚ) / 1152921504606846976, (-84061851336431 : ℚ) / 288230376151711744⟩], ![⟨(94478277398933 : ℚ) / 1152921504606846976, (21540665140927 : ℚ) / 144115188075855872⟩, ⟨(-1356739779988609 : ℚ) / 1152921504606846976, (-1141743547594913 : ℚ) / 1152921504606846976⟩, ⟨(-192086472360905 : ℚ) / 144115188075855872, (-1344788725818285 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg3Trace.Q1.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
