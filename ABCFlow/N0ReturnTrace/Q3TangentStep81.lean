/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState82
import ABCFlow.N0ReturnData.Q3TangentState81
import ABCFlow.N0ReturnTrace.Q3Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(14003597957265 : ℚ) / 144115188075855872, (7802112273037 : ℚ) / 72057594037927936⟩, ⟨(-136017340798699 : ℚ) / 576460752303423488, (-31094234757745 : ℚ) / 144115188075855872⟩, ⟨(-150652657590591 : ℚ) / 576460752303423488, (-264685580527205 : ℚ) / 1152921504606846976⟩], ![⟨(348618566834103 : ℚ) / 1152921504606846976, (103314157648705 : ℚ) / 288230376151711744⟩, ⟨(-1133536561296299 : ℚ) / 1152921504606846976, (-132896965590371 : ℚ) / 144115188075855872⟩, ⟨(-901587189871663 : ℚ) / 1152921504606846976, (-750283545260681 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.N0ReturnTrace.Q3.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
