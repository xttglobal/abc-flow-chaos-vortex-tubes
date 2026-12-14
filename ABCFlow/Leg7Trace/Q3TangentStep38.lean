/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState39
import ABCFlow.Leg7Data.Q3TangentState38
import ABCFlow.Leg7Trace.Q3Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(27014528991361 : ℚ) / 1152921504606846976, (7837632940889 : ℚ) / 288230376151711744⟩, ⟨(-8206620997893 : ℚ) / 576460752303423488, (-6747495987627 : ℚ) / 576460752303423488⟩, ⟨(18596115453347 : ℚ) / 1152921504606846976, (21410878030333 : ℚ) / 1152921504606846976⟩], ![⟨(116980450557257 : ℚ) / 1152921504606846976, (4400715462431 : ℚ) / 36028797018963968⟩, ⟨(-882942813079313 : ℚ) / 1152921504606846976, (-878459681969223 : ℚ) / 1152921504606846976⟩, ⟨(-349938090096261 : ℚ) / 576460752303423488, (-670270691166897 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg7Trace.Q3.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
