/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState87
import ABCFlow.Leg7Data.Q1TangentState86
import ABCFlow.Leg7Trace.Q1Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(28129913153593 : ℚ) / 576460752303423488, (78726410342181 : ℚ) / 1152921504606846976⟩, ⟨(-483096058065891 : ℚ) / 1152921504606846976, (-425612959352289 : ℚ) / 1152921504606846976⟩, ⟨(-135304283282291 : ℚ) / 288230376151711744, (-240784969999933 : ℚ) / 576460752303423488⟩], ![⟨(107173476736121 : ℚ) / 1152921504606846976, (191668261290271 : ℚ) / 1152921504606846976⟩, ⟨(-907197244522955 : ℚ) / 576460752303423488, (-1612903994687663 : ℚ) / 1152921504606846976⟩, ⟨(-1742950395135047 : ℚ) / 1152921504606846976, (-1512924664806231 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg7Trace.Q1.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
