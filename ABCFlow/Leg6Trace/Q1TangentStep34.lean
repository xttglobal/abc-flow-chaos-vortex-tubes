/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState35
import ABCFlow.Leg6Data.Q1TangentState34
import ABCFlow.Leg6Trace.Q1Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(1596280585987 : ℚ) / 144115188075855872, (454017252791 : ℚ) / 36028797018963968⟩, ⟨(-587715654039 : ℚ) / 18014398509481984, (-35276807675109 : ℚ) / 1152921504606846976⟩, ⟨(-6280687489549 : ℚ) / 576460752303423488, (-9652296203853 : ℚ) / 1152921504606846976⟩], ![⟨(-55275332446061 : ℚ) / 576460752303423488, (-3732997356089 : ℚ) / 72057594037927936⟩, ⟨(827507634956349 : ℚ) / 1152921504606846976, (929338057906861 : ℚ) / 1152921504606846976⟩, ⟨(1082916835506921 : ℚ) / 1152921504606846976, (293128911816611 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg6Trace.Q1.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
