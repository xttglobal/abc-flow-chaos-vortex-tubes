/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState28
import ABCFlow.Leg7Data.Q0TangentState27
import ABCFlow.Leg7Trace.Q0Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5957415964539 : ℚ) / 1152921504606846976, (6774030360097 : ℚ) / 1152921504606846976⟩, ⟨(-1522223017271 : ℚ) / 1152921504606846976, (-1185762030857 : ℚ) / 1152921504606846976⟩, ⟨(1291921879263 : ℚ) / 288230376151711744, (5721302933019 : ℚ) / 1152921504606846976⟩], ![⟨(-12462176527975 : ℚ) / 1152921504606846976, (-4858900553449 : ℚ) / 1152921504606846976⟩, ⟨(-188458720736573 : ℚ) / 288230376151711744, (-363529674523643 : ℚ) / 576460752303423488⟩, ⟨(-705416112578557 : ℚ) / 1152921504606846976, (-682136451587991 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg7Trace.Q0.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
