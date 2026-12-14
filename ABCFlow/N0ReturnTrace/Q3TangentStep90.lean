/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState91
import ABCFlow.N0ReturnData.Q3TangentState90
import ABCFlow.N0ReturnTrace.Q3Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-5763334626695 : ℚ) / 72057594037927936, (-28726458377411 : ℚ) / 576460752303423488⟩, ⟨(-405125060012233 : ℚ) / 576460752303423488, (-716132385840167 : ℚ) / 1152921504606846976⟩, ⟨(-847800837307349 : ℚ) / 1152921504606846976, (-758040051450921 : ℚ) / 1152921504606846976⟩], ![⟨(-383218262137555 : ℚ) / 1152921504606846976, (-267196418447833 : ℚ) / 1152921504606846976⟩, ⟨(-2981394696252047 : ℚ) / 1152921504606846976, (-2633761723430957 : ℚ) / 1152921504606846976⟩, ⟨(-2936434586439581 : ℚ) / 1152921504606846976, (-2593196952956847 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.N0ReturnTrace.Q3.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
