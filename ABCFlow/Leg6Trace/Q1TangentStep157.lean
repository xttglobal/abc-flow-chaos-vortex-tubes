/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState158
import ABCFlow.Leg6Data.Q1TangentState157
import ABCFlow.Leg6Trace.Q1Step157

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step157 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step157
  inputBox := box157
  outputBox := box158
  tubeBox := ![![⟨(11747105298379 : ℚ) / 36028797018963968, (407705321548215 : ℚ) / 1152921504606846976⟩, ⟨(963497351375097 : ℚ) / 576460752303423488, (1000166071107203 : ℚ) / 576460752303423488⟩, ⟨(62617224108637 : ℚ) / 36028797018963968, (260786730571177 : ℚ) / 144115188075855872⟩], ![⟨(-937584164229135 : ℚ) / 1152921504606846976, (-219399208890295 : ℚ) / 288230376151711744⟩, ⟨(-5023648901072737 : ℚ) / 1152921504606846976, (-4775870513988949 : ℚ) / 1152921504606846976⟩, ⟨(-2480385618421773 : ℚ) / 576460752303423488, (-1169442268093077 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step157_accepted : step157.check = true := by
  apply step157.check_of_parts ABCFlow.Leg6Trace.Q1.step157_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
