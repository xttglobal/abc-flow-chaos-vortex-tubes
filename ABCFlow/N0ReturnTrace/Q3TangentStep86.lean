/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState87
import ABCFlow.N0ReturnData.Q3TangentState86
import ABCFlow.N0ReturnTrace.Q3Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(6585098862179 : ℚ) / 288230376151711744, (3069428818017 : ℚ) / 72057594037927936⟩, ⟨(-244011798369553 : ℚ) / 576460752303423488, (-13384683145899 : ℚ) / 36028797018963968⟩, ⟨(-539614078423445 : ℚ) / 1152921504606846976, (-240221536189287 : ℚ) / 576460752303423488⟩], ![⟨(4271130888001 : ℚ) / 288230376151711744, (100396781566117 : ℚ) / 1152921504606846976⟩, ⟨(-1850069757395889 : ℚ) / 1152921504606846976, (-1635100706915267 : ℚ) / 1152921504606846976⟩, ⟨(-451542994952481 : ℚ) / 288230376151711744, (-1576244244816285 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.N0ReturnTrace.Q3.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
