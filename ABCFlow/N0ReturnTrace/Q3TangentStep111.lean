/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState112
import ABCFlow.N0ReturnData.Q3TangentState111
import ABCFlow.N0ReturnTrace.Q3Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(8550699386935 : ℚ) / 288230376151711744, (52764558076537 : ℚ) / 1152921504606846976⟩, ⟨(-276534868195735 : ℚ) / 1152921504606846976, (-115381907173971 : ℚ) / 576460752303423488⟩, ⟨(-175412748956639 : ℚ) / 576460752303423488, (-157024305905713 : ℚ) / 576460752303423488⟩], ![⟨(235668823434563 : ℚ) / 1152921504606846976, (305690331781559 : ℚ) / 1152921504606846976⟩, ⟨(-500433363045021 : ℚ) / 576460752303423488, (-819568270446243 : ℚ) / 1152921504606846976⟩, ⟨(-638300306907737 : ℚ) / 576460752303423488, (-1146222529496729 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.N0ReturnTrace.Q3.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
