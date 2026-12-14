/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState28
import ABCFlow.N0ReturnData.Q1TangentState27
import ABCFlow.N0ReturnTrace.Q1Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(6044139211525 : ℚ) / 1152921504606846976, (6887341302603 : ℚ) / 1152921504606846976⟩, ⟨(-1603699276847 : ℚ) / 1152921504606846976, (-1238203182911 : ℚ) / 1152921504606846976⟩, ⟨(655893804857 : ℚ) / 144115188075855872, (5815176735681 : ℚ) / 1152921504606846976⟩], ![⟨(-11598580056415 : ℚ) / 1152921504606846976, (-462674218967 : ℚ) / 144115188075855872⟩, ⟨(-713303710559585 : ℚ) / 1152921504606846976, (-690753801752535 : ℚ) / 1152921504606846976⟩, ⟨(-660231877923025 : ℚ) / 1152921504606846976, (-641191122563043 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.N0ReturnTrace.Q1.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
