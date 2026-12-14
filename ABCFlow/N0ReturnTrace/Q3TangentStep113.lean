/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState114
import ABCFlow.N0ReturnData.Q3TangentState113
import ABCFlow.N0ReturnTrace.Q3Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(67229682676521 : ℚ) / 1152921504606846976, (85849356438365 : ℚ) / 1152921504606846976⟩, ⟨(-3110739714955 : ℚ) / 18014398509481984, (-39707474921055 : ℚ) / 288230376151711744⟩, ⟨(-303020274058267 : ℚ) / 1152921504606846976, (-279753599482113 : ℚ) / 1152921504606846976⟩], ![⟨(11113825214025 : ℚ) / 36028797018963968, (216060455141655 : ℚ) / 576460752303423488⟩, ⟨(-87704134939363 : ℚ) / 144115188075855872, (-268362591643585 : ℚ) / 576460752303423488⟩, ⟨(-35335396461125 : ℚ) / 36028797018963968, (-525525442866383 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.N0ReturnTrace.Q3.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
