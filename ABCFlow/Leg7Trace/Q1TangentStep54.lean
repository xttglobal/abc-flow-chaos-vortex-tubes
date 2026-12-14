/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState55
import ABCFlow.Leg7Data.Q1TangentState54
import ABCFlow.Leg7Trace.Q1Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(40415270889979 : ℚ) / 144115188075855872, (187839516280159 : ℚ) / 576460752303423488⟩, ⟨(-153479122952353 : ℚ) / 576460752303423488, (-32379923695405 : ℚ) / 144115188075855872⟩, ⟨(241035258433047 : ℚ) / 1152921504606846976, (282499648298549 : ℚ) / 1152921504606846976⟩], ![⟨(1705502225339729 : ℚ) / 1152921504606846976, (1993864354946781 : ℚ) / 1152921504606846976⟩, ⟨(-1065625211316489 : ℚ) / 576460752303423488, (-1878952182110537 : ℚ) / 1152921504606846976⟩, ⟨(1011641201640237 : ℚ) / 1152921504606846976, (642952173821701 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg7Trace.Q1.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
