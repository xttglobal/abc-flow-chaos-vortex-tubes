/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState7
import ABCFlow.Leg7Data.Q1TangentState6
import ABCFlow.Leg7Trace.Q1Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-530380567607 : ℚ) / 1152921504606846976, (-96118226011 : ℚ) / 288230376151711744⟩, ⟨(-1995008584469 : ℚ) / 1152921504606846976, (-1896583360365 : ℚ) / 1152921504606846976⟩, ⟨(555731588141 : ℚ) / 576460752303423488, (1230325840003 : ℚ) / 1152921504606846976⟩], ![⟨(-174379997527877 : ℚ) / 576460752303423488, (-330184362724157 : ℚ) / 1152921504606846976⟩, ⟨(-137395898143559 : ℚ) / 1152921504606846976, (-46897901549759 : ℚ) / 576460752303423488⟩, ⟨(-127802113885221 : ℚ) / 1152921504606846976, (-25661829678877 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg7Trace.Q1.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
