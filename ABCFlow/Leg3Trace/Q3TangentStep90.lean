/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState91
import ABCFlow.Leg3Data.Q3TangentState90
import ABCFlow.Leg3Trace.Q3Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-75830010788791 : ℚ) / 1152921504606846976, (-22824120365401 : ℚ) / 576460752303423488⟩, ⟨(-43866563214053 : ℚ) / 72057594037927936, (-38729878449485 : ℚ) / 72057594037927936⟩, ⟨(-735424472118181 : ℚ) / 1152921504606846976, (-164295434461545 : ℚ) / 288230376151711744⟩], ![⟨(-180111110140105 : ℚ) / 576460752303423488, (-246364015967945 : ℚ) / 1152921504606846976⟩, ⟨(-2914903289874959 : ℚ) / 1152921504606846976, (-2572722736073539 : ℚ) / 1152921504606846976⟩, ⟨(-1435906735600235 : ℚ) / 576460752303423488, (-633546260372243 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg3Trace.Q3.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
