/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState120
import ABCFlow.N0ReturnData.Q3TangentState119
import ABCFlow.N0ReturnTrace.Q3Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(192417943632373 : ℚ) / 1152921504606846976, (229427197146305 : ℚ) / 1152921504606846976⟩, ⟨(9633361108027 : ℚ) / 576460752303423488, (66376143614275 : ℚ) / 1152921504606846976⟩, ⟨(-330447270109023 : ℚ) / 1152921504606846976, (-301256292646837 : ℚ) / 1152921504606846976⟩], ![⟨(429732204795749 : ℚ) / 576460752303423488, (1030453484747171 : ℚ) / 1152921504606846976⟩, ⟨(197015922442463 : ℚ) / 1152921504606846976, (203410862671305 : ℚ) / 576460752303423488⟩, ⟨(-1396409311457313 : ℚ) / 1152921504606846976, (-1238125248533497 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.N0ReturnTrace.Q3.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
