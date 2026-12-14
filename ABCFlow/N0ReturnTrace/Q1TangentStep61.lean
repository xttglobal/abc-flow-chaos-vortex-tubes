/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState62
import ABCFlow.N0ReturnData.Q1TangentState61
import ABCFlow.N0ReturnTrace.Q1Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(168129133074139 : ℚ) / 288230376151711744, (175741676485111 : ℚ) / 288230376151711744⟩, ⟨(-654068307148735 : ℚ) / 1152921504606846976, (-308848911691067 : ℚ) / 576460752303423488⟩, ⟨(516104506139891 : ℚ) / 1152921504606846976, (538219045874043 : ℚ) / 1152921504606846976⟩], ![⟨(3681075544980601 : ℚ) / 1152921504606846976, (120387787320381 : ℚ) / 36028797018963968⟩, ⟨(-4004843449672441 : ℚ) / 1152921504606846976, (-3805121014091933 : ℚ) / 1152921504606846976⟩, ⟨(2988121492083575 : ℚ) / 1152921504606846976, (3165741548807299 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.N0ReturnTrace.Q1.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
