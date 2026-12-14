/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState4
import ABCFlow.N0ReturnData.Q3TangentState3
import ABCFlow.N0ReturnTrace.Q3Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-373298368017 : ℚ) / 576460752303423488, (-346956900997 : ℚ) / 576460752303423488⟩, ⟨(-63525078473 : ℚ) / 36028797018963968, (-980905760721 : ℚ) / 576460752303423488⟩, ⟨(652706976077 : ℚ) / 1152921504606846976, (432044205159 : ℚ) / 576460752303423488⟩], ![⟨(-377644939927067 : ℚ) / 1152921504606846976, (-186764926173323 : ℚ) / 576460752303423488⟩, ⟨(-5300596758103 : ℚ) / 576460752303423488, (2378080789025 : ℚ) / 72057594037927936⟩, ⟨(-55291175718047 : ℚ) / 1152921504606846976, (-39213706122389 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.N0ReturnTrace.Q3.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
