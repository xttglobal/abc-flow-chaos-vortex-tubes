/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState62
import ABCFlow.N0ReturnData.Q2TangentState61
import ABCFlow.N0ReturnTrace.Q2Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(672971765016773 : ℚ) / 1152921504606846976, (703611492695695 : ℚ) / 1152921504606846976⟩, ⟨(-654603218529223 : ℚ) / 1152921504606846976, (-154513021060769 : ℚ) / 288230376151711744⟩, ⟨(516483305200871 : ℚ) / 1152921504606846976, (134690249564117 : ℚ) / 288230376151711744⟩], ![⟨(230808027759279 : ℚ) / 72057594037927936, (3865777624150937 : ℚ) / 1152921504606846976⟩, ⟨(-4017271876954353 : ℚ) / 1152921504606846976, (-3815995069421291 : ℚ) / 1152921504606846976⟩, ⟨(1498510712779613 : ℚ) / 576460752303423488, (3175925053909441 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.N0ReturnTrace.Q2.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
