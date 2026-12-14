/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState123
import ABCFlow.Leg6Data.Q3TangentState122
import ABCFlow.Leg6Trace.Q3Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(-1036885783863973 : ℚ) / 1152921504606846976, (-247244374850555 : ℚ) / 288230376151711744⟩, ⟨(218830111243633 : ℚ) / 288230376151711744, (932329606194329 : ℚ) / 1152921504606846976⟩, ⟨(-387095232877821 : ℚ) / 576460752303423488, (-185841232721973 : ℚ) / 288230376151711744⟩], ![⟨(4361180390770215 : ℚ) / 1152921504606846976, (4583732382300649 : ℚ) / 1152921504606846976⟩, ⟨(-1216084756185163 : ℚ) / 288230376151711744, (-1152036301123581 : ℚ) / 288230376151711744⟩, ⟨(1778237305401245 : ℚ) / 576460752303423488, (3794125633786177 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg6Trace.Q3.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
