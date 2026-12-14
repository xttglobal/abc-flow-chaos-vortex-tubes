/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState91
import ABCFlow.Leg6Data.Q3TangentState90
import ABCFlow.Leg6Trace.Q3Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-17050325046167 : ℚ) / 1152921504606846976, (-7943159267649 : ℚ) / 576460752303423488⟩, ⟨(-60600448509609 : ℚ) / 1152921504606846976, (-60220316201259 : ℚ) / 1152921504606846976⟩, ⟨(-70690416160875 : ℚ) / 1152921504606846976, (-67746161907033 : ℚ) / 1152921504606846976⟩], ![⟨(15656003545849 : ℚ) / 1152921504606846976, (13701956304417 : ℚ) / 576460752303423488⟩, ⟨(-1020909444993565 : ℚ) / 1152921504606846976, (-499609070967655 : ℚ) / 576460752303423488⟩, ⟨(-926988062061503 : ℚ) / 1152921504606846976, (-450129165918837 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg6Trace.Q3.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
