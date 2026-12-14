/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState17
import ABCFlow.Leg6Data.Q2TangentState16
import ABCFlow.Leg6Trace.Q2Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(-18057384376689 : ℚ) / 1152921504606846976, (-8880824892751 : ℚ) / 576460752303423488⟩, ⟨(-5175921776141 : ℚ) / 288230376151711744, (-9698244749609 : ℚ) / 576460752303423488⟩, ⟨(-214538900463 : ℚ) / 288230376151711744, (-218303074679 : ℚ) / 1152921504606846976⟩], ![⟨(-130814459049905 : ℚ) / 1152921504606846976, (-114782918087607 : ℚ) / 1152921504606846976⟩, ⟨(248828849517915 : ℚ) / 1152921504606846976, (280805630798859 : ℚ) / 1152921504606846976⟩, ⟨(333290289157525 : ℚ) / 1152921504606846976, (94754483863651 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg6Trace.Q2.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
