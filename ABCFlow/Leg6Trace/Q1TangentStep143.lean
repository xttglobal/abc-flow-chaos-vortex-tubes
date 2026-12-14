/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState144
import ABCFlow.Leg6Data.Q1TangentState143
import ABCFlow.Leg6Trace.Q1Step143

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step143 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step143
  inputBox := box143
  outputBox := box144
  tubeBox := ![![⟨(-89337169641027 : ℚ) / 576460752303423488, (-155165502767331 : ℚ) / 1152921504606846976⟩, ⟨(448187388279697 : ℚ) / 1152921504606846976, (125578962959203 : ℚ) / 288230376151711744⟩, ⟨(516460034671017 : ℚ) / 1152921504606846976, (4563866663071 : ℚ) / 9007199254740992⟩], ![⟨(55932633487591 : ℚ) / 288230376151711744, (307291072661395 : ℚ) / 1152921504606846976⟩, ⟨(-184022476215217 : ℚ) / 144115188075855872, (-1342941028625005 : ℚ) / 1152921504606846976⟩, ⟨(-285534544642241 : ℚ) / 288230376151711744, (-937076052515831 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step143_accepted : step143.check = true := by
  apply step143.check_of_parts ABCFlow.Leg6Trace.Q1.step143_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
