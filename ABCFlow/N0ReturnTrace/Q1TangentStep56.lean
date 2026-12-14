/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState57
import ABCFlow.N0ReturnData.Q1TangentState56
import ABCFlow.N0ReturnTrace.Q1Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(442890571566219 : ℚ) / 1152921504606846976, (502361019829507 : ℚ) / 1152921504606846976⟩, ⟨(-434230183350169 : ℚ) / 1152921504606846976, (-94029241298519 : ℚ) / 288230376151711744⟩, ⟨(21138264206381 : ℚ) / 72057594037927936, (192877506845663 : ℚ) / 576460752303423488⟩], ![⟨(2419001632620617 : ℚ) / 1152921504606846976, (688991688283285 : ℚ) / 288230376151711744⟩, ⟨(-1410820268121777 : ℚ) / 576460752303423488, (-2497894686286567 : ℚ) / 1152921504606846976⟩, ⟨(1752106566570227 : ℚ) / 1152921504606846976, (2069408201279713 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.N0ReturnTrace.Q1.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
