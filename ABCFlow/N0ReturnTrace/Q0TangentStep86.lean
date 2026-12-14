/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState87
import ABCFlow.N0ReturnData.Q0TangentState86
import ABCFlow.N0ReturnTrace.Q0Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(12825965680993 : ℚ) / 576460752303423488, (48435554025013 : ℚ) / 1152921504606846976⟩, ⟨(-488346774627607 : ℚ) / 1152921504606846976, (-214285957884601 : ℚ) / 576460752303423488⟩, ⟨(-539777603407327 : ℚ) / 1152921504606846976, (-480597887882523 : ℚ) / 1152921504606846976⟩], ![⟨(13823627332197 : ℚ) / 1152921504606846976, (12013785734731 : ℚ) / 144115188075855872⟩, ⟨(-1829781663603729 : ℚ) / 1152921504606846976, (-202143109815923 : ℚ) / 144115188075855872⟩, ⟨(-55752518148849 : ℚ) / 36028797018963968, (-778370687022451 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.N0ReturnTrace.Q0.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
