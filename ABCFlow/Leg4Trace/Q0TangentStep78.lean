/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState79
import ABCFlow.Leg4Data.Q0TangentState78
import ABCFlow.Leg4Trace.Q0Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(155674412615459 : ℚ) / 1152921504606846976, (42937119973257 : ℚ) / 288230376151711744⟩, ⟨(-206100130080363 : ℚ) / 1152921504606846976, (-200716782385539 : ℚ) / 1152921504606846976⟩, ⟨(-72653893264097 : ℚ) / 576460752303423488, (-112086042966671 : ℚ) / 1152921504606846976⟩], ![⟨(287906078757889 : ℚ) / 576460752303423488, (336829430670143 : ℚ) / 576460752303423488⟩, ⟨(-998701988260731 : ℚ) / 1152921504606846976, (-929608127629411 : ℚ) / 1152921504606846976⟩, ⟨(-247513312584717 : ℚ) / 1152921504606846976, (-96716025431059 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg4Trace.Q0.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
