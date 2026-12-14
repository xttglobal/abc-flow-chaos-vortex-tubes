/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState7
import ABCFlow.Leg4Data.Q3TangentState6
import ABCFlow.Leg4Trace.Q3Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-415387531077 : ℚ) / 1152921504606846976, (-299740442765 : ℚ) / 1152921504606846976⟩, ⟨(-1591956128929 : ℚ) / 1152921504606846976, (-1511635866299 : ℚ) / 1152921504606846976⟩, ⟨(224817956665 : ℚ) / 288230376151711744, (996233456317 : ℚ) / 1152921504606846976⟩], ![⟨(-175642565022957 : ℚ) / 576460752303423488, (-83212871758835 : ℚ) / 288230376151711744⟩, ⟨(-140704651442113 : ℚ) / 1152921504606846976, (-96901419351753 : ℚ) / 1152921504606846976⟩, ⟨(-60418799053933 : ℚ) / 576460752303423488, (-96221464200387 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg4Trace.Q3.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
