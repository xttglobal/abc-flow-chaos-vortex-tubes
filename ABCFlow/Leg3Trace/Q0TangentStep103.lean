/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState104
import ABCFlow.Leg3Data.Q0TangentState103
import ABCFlow.Leg3Trace.Q0Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-134878249662283 : ℚ) / 1152921504606846976, (-108009683906005 : ℚ) / 1152921504606846976⟩, ⟨(-710399329324707 : ℚ) / 1152921504606846976, (-622202821813263 : ℚ) / 1152921504606846976⟩, ⟨(-767037368630349 : ℚ) / 1152921504606846976, (-676790760759773 : ℚ) / 1152921504606846976⟩], ![⟨(-438917916539557 : ℚ) / 1152921504606846976, (-321936014576215 : ℚ) / 1152921504606846976⟩, ⟨(-2887717002267647 : ℚ) / 1152921504606846976, (-1259155438470633 : ℚ) / 576460752303423488⟩, ⟨(-3019306492109633 : ℚ) / 1152921504606846976, (-2647607572155739 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg3Trace.Q0.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
