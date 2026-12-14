/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState30
import ABCFlow.N0ReturnData.Q3TangentState29
import ABCFlow.N0ReturnTrace.Q3Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(7853340551741 : ℚ) / 1152921504606846976, (8982277092751 : ℚ) / 1152921504606846976⟩, ⟨(-2622376316731 : ℚ) / 1152921504606846976, (-2055760152253 : ℚ) / 1152921504606846976⟩, ⟨(1613134631243 : ℚ) / 288230376151711744, (7185493302935 : ℚ) / 1152921504606846976⟩], ![⟨(4443049761485 : ℚ) / 1152921504606846976, (13089704066951 : ℚ) / 1152921504606846976⟩, ⟨(-187212615314931 : ℚ) / 288230376151711744, (-182489468334541 : ℚ) / 288230376151711744⟩, ⟨(-684403063624861 : ℚ) / 1152921504606846976, (-670692025234179 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.N0ReturnTrace.Q3.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
