/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState25
import ABCFlow.Leg7Data.Q1TangentState24
import ABCFlow.Leg7Trace.Q1Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(1023144218647 : ℚ) / 288230376151711744, (2316503686287 : ℚ) / 576460752303423488⟩, ⟨(-722256193671 : ℚ) / 1152921504606846976, (-286558613421 : ℚ) / 576460752303423488⟩, ⟨(3842762663159 : ℚ) / 1152921504606846976, (264832011409 : ℚ) / 72057594037927936⟩], ![⟨(-35445792167209 : ℚ) / 1152921504606846976, (-27109047084919 : ℚ) / 1152921504606846976⟩, ⟨(-674936311418901 : ℚ) / 1152921504606846976, (-161271047784201 : ℚ) / 288230376151711744⟩, ⟨(-636844481004927 : ℚ) / 1152921504606846976, (-304614300234669 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg7Trace.Q1.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
