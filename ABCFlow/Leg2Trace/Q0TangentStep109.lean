/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState110
import ABCFlow.Leg2Data.Q0TangentState109
import ABCFlow.Leg2Trace.Q0Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-801432903681 : ℚ) / 576460752303423488, (9023410173525 : ℚ) / 576460752303423488⟩, ⟨(-170530127910105 : ℚ) / 576460752303423488, (-289613686821891 : ℚ) / 1152921504606846976⟩, ⟨(-198140855615277 : ℚ) / 576460752303423488, (-21721266234721 : ℚ) / 72057594037927936⟩], ![⟨(106143690938535 : ℚ) / 1152921504606846976, (182893369381429 : ℚ) / 1152921504606846976⟩, ⟨(-660347885048223 : ℚ) / 576460752303423488, (-1110009523109739 : ℚ) / 1152921504606846976⟩, ⟨(-1503720812221837 : ℚ) / 1152921504606846976, (-658874415179479 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg2Trace.Q0.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
