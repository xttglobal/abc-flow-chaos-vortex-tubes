/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState116
import ABCFlow.Leg6Data.Q3TangentState115
import ABCFlow.Leg6Trace.Q3Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(-286166570533599 : ℚ) / 576460752303423488, (-494343172854301 : ℚ) / 1152921504606846976⟩, ⟨(367028400963283 : ℚ) / 1152921504606846976, (110149398827677 : ℚ) / 288230376151711744⟩, ⟨(-222153863816821 : ℚ) / 576460752303423488, (-48272861030153 : ℚ) / 144115188075855872⟩], ![⟨(2159378050499601 : ℚ) / 1152921504606846976, (1260339164078307 : ℚ) / 576460752303423488⟩, ⟨(-2725921617302031 : ℚ) / 1152921504606846976, (-2399603847353553 : ℚ) / 1152921504606846976⟩, ⟨(21021781195935 : ℚ) / 18014398509481984, (1693223932953857 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg6Trace.Q3.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
