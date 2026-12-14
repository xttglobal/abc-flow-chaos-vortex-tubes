/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState94
import ABCFlow.N0ReturnData.Q3TangentState93
import ABCFlow.N0ReturnTrace.Q3Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-97561643635977 : ℚ) / 576460752303423488, (-79533165283997 : ℚ) / 576460752303423488⟩, ⟨(-1090243113348385 : ℚ) / 1152921504606846976, (-991523558963295 : ℚ) / 1152921504606846976⟩, ⟨(-1122857000438277 : ℚ) / 1152921504606846976, (-512874407475707 : ℚ) / 576460752303423488⟩], ![⟨(-713227584170501 : ℚ) / 1152921504606846976, (-37137343706411 : ℚ) / 72057594037927936⟩, ⟨(-3972564962978253 : ℚ) / 1152921504606846976, (-1801109651020993 : ℚ) / 576460752303423488⟩, ⟨(-3937650503107337 : ℚ) / 1152921504606846976, (-3563574884279269 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.N0ReturnTrace.Q3.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
