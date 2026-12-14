/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState92
import ABCFlow.N0ReturnData.Q1TangentState91
import ABCFlow.N0ReturnTrace.Q1Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-63802250412339 : ℚ) / 576460752303423488, (-45721001213947 : ℚ) / 576460752303423488⟩, ⟨(-453027218628101 : ℚ) / 576460752303423488, (-807810118041471 : ℚ) / 1152921504606846976⟩, ⟨(-470184888586167 : ℚ) / 576460752303423488, (-845532476464441 : ℚ) / 1152921504606846976⟩], ![⟨(-247327548739131 : ℚ) / 576460752303423488, (-188032643546341 : ℚ) / 576460752303423488⟩, ⟨(-3294083036524321 : ℚ) / 1152921504606846976, (-733058256642609 : ℚ) / 288230376151711744⟩, ⟨(-811725093657785 : ℚ) / 288230376151711744, (-2886895299357749 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.N0ReturnTrace.Q1.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
