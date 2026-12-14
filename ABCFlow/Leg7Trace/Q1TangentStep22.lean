/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState23
import ABCFlow.Leg7Data.Q1TangentState22
import ABCFlow.Leg7Trace.Q1Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(3201454958709 : ℚ) / 1152921504606846976, (1809967475525 : ℚ) / 576460752303423488⟩, ⟨(-117301748971 : ℚ) / 288230376151711744, (-403151667443 : ℚ) / 1152921504606846976⟩, ⟨(3171187293191 : ℚ) / 1152921504606846976, (3489928473927 : ℚ) / 1152921504606846976⟩], ![⟨(-26344067215945 : ℚ) / 576460752303423488, (-21530327792107 : ℚ) / 576460752303423488⟩, ⟨(-308184938881375 : ℚ) / 576460752303423488, (-292940095538373 : ℚ) / 576460752303423488⟩, ⟨(-583008658424589 : ℚ) / 1152921504606846976, (-277109169597637 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg7Trace.Q1.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
