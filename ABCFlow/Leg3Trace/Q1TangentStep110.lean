/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState111
import ABCFlow.Leg3Data.Q1TangentState110
import ABCFlow.Leg3Trace.Q1Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(12605345401509 : ℚ) / 1152921504606846976, (30074552927517 : ℚ) / 1152921504606846976⟩, ⟨(-144358883822839 : ℚ) / 576460752303423488, (-121965275654201 : ℚ) / 576460752303423488⟩, ⟨(-345705738033745 : ℚ) / 1152921504606846976, (-152809958288871 : ℚ) / 576460752303423488⟩], ![⟨(161585429335631 : ℚ) / 1152921504606846976, (116892479376739 : ℚ) / 576460752303423488⟩, ⟨(-36777270687293 : ℚ) / 36028797018963968, (-245374355059253 : ℚ) / 288230376151711744⟩, ⟨(-696684589897349 : ℚ) / 576460752303423488, (-616292158801757 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg3Trace.Q1.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
