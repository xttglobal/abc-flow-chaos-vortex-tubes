/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState153
import ABCFlow.Leg6Data.Q2TangentState152
import ABCFlow.Leg6Trace.Q2Step152

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step152 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step152
  inputBox := box152
  outputBox := box153
  tubeBox := ![![⟨(155602571191533 : ℚ) / 1152921504606846976, (53760977286039 : ℚ) / 288230376151711744⟩, ⟨(1359282907167489 : ℚ) / 1152921504606846976, (381941213646831 : ℚ) / 288230376151711744⟩, ⟨(356895058806631 : ℚ) / 288230376151711744, (1590872432169729 : ℚ) / 1152921504606846976⟩], ![⟨(-78567736069313 : ℚ) / 144115188075855872, (-496816009697041 : ℚ) / 1152921504606846976⟩, ⟨(-3896800070200897 : ℚ) / 1152921504606846976, (-1716629623118117 : ℚ) / 576460752303423488⟩, ⟨(-465102331915859 : ℚ) / 144115188075855872, (-3253655416415795 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step152_accepted : step152.check = true := by
  apply step152.check_of_parts ABCFlow.Leg6Trace.Q2.step152_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
