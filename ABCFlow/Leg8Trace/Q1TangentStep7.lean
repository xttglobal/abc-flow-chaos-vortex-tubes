/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState8
import ABCFlow.Leg8Data.Q1TangentState7
import ABCFlow.Leg8Trace.Q1Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-48835192843 : ℚ) / 144115188075855872, (-211299991749 : ℚ) / 1152921504606846976⟩, ⟨(-1976759048327 : ℚ) / 1152921504606846976, (-1832569332379 : ℚ) / 1152921504606846976⟩, ⟨(1271379177157 : ℚ) / 1152921504606846976, (1364106916841 : ℚ) / 1152921504606846976⟩], ![⟨(-166602503169683 : ℚ) / 576460752303423488, (-310670090402857 : ℚ) / 1152921504606846976⟩, ⟨(-178273409226357 : ℚ) / 1152921504606846976, (-138008346123777 : ℚ) / 1152921504606846976⟩, ⟨(-147201719718013 : ℚ) / 1152921504606846976, (-120386538804143 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg8Trace.Q1.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
