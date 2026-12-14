/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState88
import ABCFlow.Leg8Data.Q2TangentState87
import ABCFlow.Leg8Trace.Q2Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(3843183747343 : ℚ) / 1152921504606846976, (31354264068039 : ℚ) / 1152921504606846976⟩, ⟨(-73716878106805 : ℚ) / 144115188075855872, (-516726060549135 : ℚ) / 1152921504606846976⟩, ⟨(-642901752010291 : ℚ) / 1152921504606846976, (-572255605545579 : ℚ) / 1152921504606846976⟩], ![⟨(-1971479622139 : ℚ) / 36028797018963968, (14222577903771 : ℚ) / 576460752303423488⟩, ⟨(-1038450533787879 : ℚ) / 576460752303423488, (-914148763809845 : ℚ) / 576460752303423488⟩, ⟨(-2037575300860525 : ℚ) / 1152921504606846976, (-1781419142479593 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg8Trace.Q2.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
