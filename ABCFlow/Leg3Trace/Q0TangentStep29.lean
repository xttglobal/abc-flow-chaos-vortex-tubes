/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState30
import ABCFlow.Leg3Data.Q0TangentState29
import ABCFlow.Leg3Trace.Q0Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(3404627244527 : ℚ) / 576460752303423488, (7788639395309 : ℚ) / 1152921504606846976⟩, ⟨(-2278236453897 : ℚ) / 1152921504606846976, (-223265582871 : ℚ) / 144115188075855872⟩, ⟨(21848345163 : ℚ) / 4503599627370496, (1557269649639 : ℚ) / 288230376151711744⟩], ![⟨(853482376451 : ℚ) / 288230376151711744, (5953586853569 : ℚ) / 576460752303423488⟩, ⟨(-747012980252943 : ℚ) / 1152921504606846976, (-364160562062565 : ℚ) / 576460752303423488⟩, ⟨(-683801809853893 : ℚ) / 1152921504606846976, (-670132048646715 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg3Trace.Q0.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
