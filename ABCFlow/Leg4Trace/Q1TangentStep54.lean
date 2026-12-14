/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState55
import ABCFlow.Leg4Data.Q1TangentState54
import ABCFlow.Leg4Trace.Q1Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(279548798727945 : ℚ) / 1152921504606846976, (10159265745927 : ℚ) / 36028797018963968⟩, ⟨(-269179995186941 : ℚ) / 1152921504606846976, (-113602952480103 : ℚ) / 576460752303423488⟩, ⟨(106462865358359 : ℚ) / 576460752303423488, (249775865831443 : ℚ) / 1152921504606846976⟩], ![⟨(746259610911623 : ℚ) / 576460752303423488, (1746878442139519 : ℚ) / 1152921504606846976⟩, ⟨(-1872900214685169 : ℚ) / 1152921504606846976, (-824442330110837 : ℚ) / 576460752303423488⟩, ⟨(922702762883261 : ℚ) / 1152921504606846976, (72991741886859 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg4Trace.Q1.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
