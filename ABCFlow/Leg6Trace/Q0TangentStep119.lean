/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState120
import ABCFlow.Leg6Data.Q0TangentState119
import ABCFlow.Leg6Trace.Q0Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(-454071546352243 : ℚ) / 576460752303423488, (-817926998431401 : ℚ) / 1152921504606846976⟩, ⟨(685246090947757 : ℚ) / 1152921504606846976, (776283840193021 : ℚ) / 1152921504606846976⟩, ⟨(-347340964047715 : ℚ) / 576460752303423488, (-313470633394767 : ℚ) / 576460752303423488⟩], ![⟨(1797525175630597 : ℚ) / 576460752303423488, (4014804214101883 : ℚ) / 1152921504606846976⟩, ⟨(-4189974261422193 : ℚ) / 1152921504606846976, (-1886939324056005 : ℚ) / 576460752303423488⟩, ⟨(2757414312166215 : ℚ) / 1152921504606846976, (3161413926744953 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg6Trace.Q0.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
