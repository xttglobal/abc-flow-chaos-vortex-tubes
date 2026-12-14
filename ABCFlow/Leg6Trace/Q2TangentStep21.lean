/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState22
import ABCFlow.Leg6Data.Q2TangentState21
import ABCFlow.Leg6Trace.Q2Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(-8280033503999 : ℚ) / 576460752303423488, (-15501817195251 : ℚ) / 1152921504606846976⟩, ⟨(-28651038288801 : ℚ) / 1152921504606846976, (-26811781664419 : ℚ) / 1152921504606846976⟩, ⟨(-6799231904021 : ℚ) / 1152921504606846976, (-1292976044633 : ℚ) / 288230376151711744⟩], ![⟨(-114389957122327 : ℚ) / 576460752303423488, (-207290075925469 : ℚ) / 1152921504606846976⟩, ⟨(14845472931295 : ℚ) / 36028797018963968, (544393401596261 : ℚ) / 1152921504606846976⟩, ⟨(315837729450749 : ℚ) / 576460752303423488, (357672619453463 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg6Trace.Q2.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
