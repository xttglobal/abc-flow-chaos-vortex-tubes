/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState117
import ABCFlow.Leg3Data.Q3TangentState116
import ABCFlow.Leg3Trace.Q3Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(103753397651115 : ℚ) / 1152921504606846976, (3900661411091 : ℚ) / 36028797018963968⟩, ⟨(-43647219600567 : ℚ) / 576460752303423488, (-1647830910413 : ℚ) / 36028797018963968⟩, ⟨(-247002945793667 : ℚ) / 1152921504606846976, (-241520453486395 : ℚ) / 1152921504606846976⟩], ![⟨(545981014123455 : ℚ) / 1152921504606846976, (325686380880123 : ℚ) / 576460752303423488⟩, ⟨(-149641630437703 : ℚ) / 576460752303423488, (-130279723078189 : ℚ) / 1152921504606846976⟩, ⟨(-555423081352065 : ℚ) / 576460752303423488, (-264349495647779 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg3Trace.Q3.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
