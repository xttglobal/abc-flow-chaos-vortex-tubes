/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState116
import ABCFlow.N0ReturnData.Q3TangentState115
import ABCFlow.N0ReturnTrace.Q3Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(101047204370965 : ℚ) / 1152921504606846976, (30735289130825 : ℚ) / 288230376151711744⟩, ⟨(-32042102164425 : ℚ) / 288230376151711744, (-89703439842141 : ℚ) / 1152921504606846976⟩, ⟨(-17537010597681 : ℚ) / 72057594037927936, (-269283420600257 : ℚ) / 1152921504606846976⟩], ![⟨(484582767222319 : ℚ) / 1152921504606846976, (145052452877443 : ℚ) / 288230376151711744⟩, ⟨(-419954107550685 : ℚ) / 1152921504606846976, (-254533286752761 : ℚ) / 1152921504606846976⟩, ⟨(-1083200985033639 : ℚ) / 1152921504606846976, (-1048836933350387 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.N0ReturnTrace.Q3.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
