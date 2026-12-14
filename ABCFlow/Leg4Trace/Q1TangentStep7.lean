/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState8
import ABCFlow.Leg4Data.Q1TangentState7
import ABCFlow.Leg4Trace.Q1Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-301266846829 : ℚ) / 1152921504606846976, (-163719622599 : ℚ) / 1152921504606846976⟩, ⟨(-757040915603 : ℚ) / 576460752303423488, (-1403894982283 : ℚ) / 1152921504606846976⟩, ⟨(972892790025 : ℚ) / 1152921504606846976, (1043778722985 : ℚ) / 1152921504606846976⟩], ![⟨(-333246996354189 : ℚ) / 1152921504606846976, (-155410851800577 : ℚ) / 576460752303423488⟩, ⟨(-177514376885407 : ℚ) / 1152921504606846976, (-4286759185553 : ℚ) / 36028797018963968⟩, ⟨(-147308290994561 : ℚ) / 1152921504606846976, (-30121099585183 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg4Trace.Q1.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
