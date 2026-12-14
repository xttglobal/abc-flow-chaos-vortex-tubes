/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState75
import ABCFlow.N0ReturnData.Q3TangentState74
import ABCFlow.N0ReturnTrace.Q3Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(204834330416281 : ℚ) / 1152921504606846976, (115389579574687 : ℚ) / 576460752303423488⟩, ⟨(-238664404898499 : ℚ) / 1152921504606846976, (-109379328675057 : ℚ) / 576460752303423488⟩, ⟨(-65924598530181 : ℚ) / 1152921504606846976, (-3181765004297 : ℚ) / 144115188075855872⟩], ![⟨(433377328230697 : ℚ) / 576460752303423488, (128298762147541 : ℚ) / 144115188075855872⟩, ⟨(-655414726499735 : ℚ) / 576460752303423488, (-1163035842240809 : ℚ) / 1152921504606846976⟩, ⟨(117761660117851 : ℚ) / 1152921504606846976, (39855008077485 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.N0ReturnTrace.Q3.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
