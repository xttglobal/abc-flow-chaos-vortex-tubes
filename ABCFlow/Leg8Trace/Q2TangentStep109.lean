/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState110
import ABCFlow.Leg8Data.Q2TangentState109
import ABCFlow.Leg8Trace.Q2Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-4154876505667 : ℚ) / 1152921504606846976, (18881345246795 : ℚ) / 1152921504606846976⟩, ⟨(-12497401361765 : ℚ) / 36028797018963968, (-84865875895369 : ℚ) / 288230376151711744⟩, ⟨(-462959548147633 : ℚ) / 1152921504606846976, (-202648273626187 : ℚ) / 576460752303423488⟩], ![⟨(99914598362651 : ℚ) / 1152921504606846976, (44940349230095 : ℚ) / 288230376151711744⟩, ⟨(-1371253979430921 : ℚ) / 1152921504606846976, (-72011629420137 : ℚ) / 72057594037927936⟩, ⟨(-1553386926163577 : ℚ) / 1152921504606846976, (-1358084573132519 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg8Trace.Q2.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
