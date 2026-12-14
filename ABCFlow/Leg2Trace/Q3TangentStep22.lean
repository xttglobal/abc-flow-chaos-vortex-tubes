/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState23
import ABCFlow.Leg2Data.Q3TangentState22
import ABCFlow.Leg2Trace.Q3Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1496008920899 : ℚ) / 576460752303423488, (3389145928573 : ℚ) / 1152921504606846976⟩, ⟨(-420070969487 : ℚ) / 1152921504606846976, (-350042230917 : ℚ) / 1152921504606846976⟩, ⟨(2988524279901 : ℚ) / 1152921504606846976, (3289635815417 : ℚ) / 1152921504606846976⟩], ![⟨(-26387731599251 : ℚ) / 576460752303423488, (-21510729758517 : ℚ) / 576460752303423488⟩, ⟨(-74467246492033 : ℚ) / 144115188075855872, (-284113180845929 : ℚ) / 576460752303423488⟩, ⟨(-557405778587021 : ℚ) / 1152921504606846976, (-265614196317061 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg2Trace.Q3.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
