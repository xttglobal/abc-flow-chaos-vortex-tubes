/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState117
import ABCFlow.N0ReturnData.Q3TangentState116
import ABCFlow.N0ReturnTrace.Q3Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(119896251456945 : ℚ) / 1152921504606846976, (144400468762355 : ℚ) / 1152921504606846976⟩, ⟨(-11673723341829 : ℚ) / 144115188075855872, (-53914563755199 : ℚ) / 1152921504606846976⟩, ⟨(-279241369168381 : ℚ) / 1152921504606846976, (-68035624959605 : ℚ) / 288230376151711744⟩], ![⟨(69908860986879 : ℚ) / 144115188075855872, (668615007151675 : ℚ) / 1152921504606846976⟩, ⟨(-277671759433257 : ℚ) / 1152921504606846976, (-105780638022909 : ℚ) / 1152921504606846976⟩, ⟨(-1119156047068307 : ℚ) / 1152921504606846976, (-66245465304245 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.N0ReturnTrace.Q3.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
