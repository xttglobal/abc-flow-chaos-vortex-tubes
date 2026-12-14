/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState115
import ABCFlow.Leg2Data.Q1TangentState114
import ABCFlow.Leg2Trace.Q1Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(19517326352721 : ℚ) / 288230376151711744, (96495444695749 : ℚ) / 1152921504606846976⟩, ⟨(-37881906842259 : ℚ) / 288230376151711744, (-57751550518687 : ℚ) / 576460752303423488⟩, ⟨(-268567376311261 : ℚ) / 1152921504606846976, (-126406719190287 : ℚ) / 576460752303423488⟩], ![⟨(414953636216371 : ℚ) / 1152921504606846976, (124534747463121 : ℚ) / 288230376151711744⟩, ⟨(-552119195011079 : ℚ) / 1152921504606846976, (-392332183013599 : ℚ) / 1152921504606846976⟩, ⟨(-33865206354433 : ℚ) / 36028797018963968, (-257204181699563 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg2Trace.Q1.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
