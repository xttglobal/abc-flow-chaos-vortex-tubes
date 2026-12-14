/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState116
import ABCFlow.Leg8Data.Q1TangentState115
import ABCFlow.Leg8Trace.Q1Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(106584826401775 : ℚ) / 1152921504606846976, (32509319768715 : ℚ) / 288230376151711744⟩, ⟨(-140787058949913 : ℚ) / 1152921504606846976, (-49682133181921 : ℚ) / 576460752303423488⟩, ⟨(-75329150134449 : ℚ) / 288230376151711744, (-288449641030177 : ℚ) / 1152921504606846976⟩], ![⟨(479385381505617 : ℚ) / 1152921504606846976, (575191263756199 : ℚ) / 1152921504606846976⟩, ⟨(-433417860866221 : ℚ) / 1152921504606846976, (-266946610016589 : ℚ) / 1152921504606846976⟩, ⟨(-1084504416578677 : ℚ) / 1152921504606846976, (-1047124946731083 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg8Trace.Q1.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
