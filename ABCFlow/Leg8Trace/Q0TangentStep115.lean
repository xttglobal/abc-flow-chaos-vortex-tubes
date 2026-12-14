/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState116
import ABCFlow.Leg8Data.Q0TangentState115
import ABCFlow.Leg8Trace.Q0Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(3333534783093 : ℚ) / 36028797018963968, (32528194783377 : ℚ) / 288230376151711744⟩, ⟨(-140297056840693 : ℚ) / 1152921504606846976, (-98930589079253 : ℚ) / 1152921504606846976⟩, ⟨(-150494778757055 : ℚ) / 576460752303423488, (-36025959249353 : ℚ) / 144115188075855872⟩], ![⟨(478196222096751 : ℚ) / 1152921504606846976, (286820840134825 : ℚ) / 576460752303423488⟩, ⟨(-53711790966499 : ℚ) / 144115188075855872, (-263972341737939 : ℚ) / 1152921504606846976⟩, ⟨(-1079455089340999 : ℚ) / 1152921504606846976, (-1042577177167235 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg8Trace.Q0.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
