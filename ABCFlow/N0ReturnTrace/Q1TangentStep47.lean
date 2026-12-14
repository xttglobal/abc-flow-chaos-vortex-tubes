/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState48
import ABCFlow.N0ReturnData.Q1TangentState47
import ABCFlow.N0ReturnTrace.Q1Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(28256728735807 : ℚ) / 288230376151711744, (132529101054199 : ℚ) / 1152921504606846976⟩, ⟨(-5960168571635 : ℚ) / 72057594037927936, (-2479496004723 : ℚ) / 36028797018963968⟩, ⟨(19954938323087 : ℚ) / 288230376151711744, (94475434805685 : ℚ) / 1152921504606846976⟩], ![⟨(295498597328733 : ℚ) / 576460752303423488, (699647259786699 : ℚ) / 1152921504606846976⟩, ⟨(-261754913320731 : ℚ) / 288230376151711744, (-977907026049879 : ℚ) / 1152921504606846976⟩, ⟨(-5278432828161 : ℚ) / 144115188075855872, (73444504168509 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.N0ReturnTrace.Q1.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
