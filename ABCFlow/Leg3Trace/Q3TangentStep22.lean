/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState23
import ABCFlow.Leg3Data.Q3TangentState22
import ABCFlow.Leg3Trace.Q3Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(174088037639 : ℚ) / 72057594037927936, (3155143803823 : ℚ) / 1152921504606846976⟩, ⟨(-24488505567 : ℚ) / 72057594037927936, (-326580784829 : ℚ) / 1152921504606846976⟩, ⟨(2781504088839 : ℚ) / 1152921504606846976, (3061820073575 : ℚ) / 1152921504606846976⟩], ![⟨(-3313894708875 : ℚ) / 72057594037927936, (-43299763140665 : ℚ) / 1152921504606846976⟩, ⟨(-297848531093069 : ℚ) / 576460752303423488, (-568193136698625 : ℚ) / 1152921504606846976⟩, ⟨(-278835548653023 : ℚ) / 576460752303423488, (-531471616378427 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg3Trace.Q3.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
