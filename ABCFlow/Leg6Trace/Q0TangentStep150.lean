/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState151
import ABCFlow.Leg6Data.Q0TangentState150
import ABCFlow.Leg6Trace.Q0Step150

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step150 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step150
  inputBox := box150
  outputBox := box151
  tubeBox := ![![⟨(12837218744819 : ℚ) / 288230376151711744, (6575732259593 : ℚ) / 72057594037927936⟩, ⟨(533617656141115 : ℚ) / 576460752303423488, (1218551075576931 : ℚ) / 1152921504606846976⟩, ⟨(1149246332534607 : ℚ) / 1152921504606846976, (1293182785322301 : ℚ) / 1152921504606846976⟩], ![⟨(-399423182111595 : ℚ) / 1152921504606846976, (-277691522662049 : ℚ) / 1152921504606846976⟩, ⟨(-3134259429451615 : ℚ) / 1152921504606846976, (-2726998138650807 : ℚ) / 1152921504606846976⟩, ⟨(-2956007886605597 : ℚ) / 1152921504606846976, (-2548047165903943 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step150_accepted : step150.check = true := by
  apply step150.check_of_parts ABCFlow.Leg6Trace.Q0.step150_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
