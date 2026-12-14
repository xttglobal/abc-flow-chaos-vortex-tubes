/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState57
import ABCFlow.Leg8Data.Q3TangentState56
import ABCFlow.Leg8Trace.Q3Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(234668745478229 : ℚ) / 576460752303423488, (533142858043609 : ℚ) / 1152921504606846976⟩, ⟨(-229955686193435 : ℚ) / 576460752303423488, (-397750705629025 : ℚ) / 1152921504606846976⟩, ⟨(89532836033771 : ℚ) / 288230376151711744, (409144078276655 : ℚ) / 1152921504606846976⟩], ![⟨(2421372233271803 : ℚ) / 1152921504606846976, (2762882789686627 : ℚ) / 1152921504606846976⟩, ⟨(-2827601759798847 : ℚ) / 1152921504606846976, (-625150479521135 : ℚ) / 288230376151711744⟩, ⟨(872801105715647 : ℚ) / 576460752303423488, (1033382067266479 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg8Trace.Q3.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
