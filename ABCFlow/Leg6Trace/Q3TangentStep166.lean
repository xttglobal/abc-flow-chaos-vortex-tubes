/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState167
import ABCFlow.Leg6Data.Q3TangentState166
import ABCFlow.Leg6Trace.Q3Step166

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step166 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step166
  inputBox := box166
  outputBox := box167
  tubeBox := ![![⟨(49432033298357 : ℚ) / 576460752303423488, (36487726476107 : ℚ) / 288230376151711744⟩, ⟨(845455285888887 : ℚ) / 1152921504606846976, (987848209615973 : ℚ) / 1152921504606846976⟩, ⟨(28841347071179 : ℚ) / 36028797018963968, (268320536990173 : ℚ) / 288230376151711744⟩], ![⟨(-35794747288329 : ℚ) / 288230376151711744, (-4117045647515 : ℚ) / 576460752303423488⟩, ⟨(-638070508462323 : ℚ) / 288230376151711744, (-2159859351464889 : ℚ) / 1152921504606846976⟩, ⟨(-1279112117335935 : ℚ) / 576460752303423488, (-539236026595045 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step166_accepted : step166.check = true := by
  apply step166.check_of_parts ABCFlow.Leg6Trace.Q3.step166_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
