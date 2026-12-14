/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState29
import ABCFlow.N0ReturnData.Q3TangentState28
import ABCFlow.N0ReturnTrace.Q3Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(1720408484863 : ℚ) / 288230376151711744, (7855860297911 : ℚ) / 1152921504606846976⟩, ⟨(-2057460255969 : ℚ) / 1152921504606846976, (-400040109771 : ℚ) / 288230376151711744⟩, ⟨(1452773124971 : ℚ) / 288230376151711744, (1613572982875 : ℚ) / 288230376151711744⟩], ![⟨(-3627342846571 : ℚ) / 1152921504606846976, (4562480006737 : ℚ) / 1152921504606846976⟩, ⟨(-732510324265745 : ℚ) / 1152921504606846976, (-711644633883809 : ℚ) / 1152921504606846976⟩, ⟨(-337113457233065 : ℚ) / 576460752303423488, (-328817332203185 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.N0ReturnTrace.Q3.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
