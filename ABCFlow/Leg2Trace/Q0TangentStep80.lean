/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState81
import ABCFlow.Leg2Data.Q0TangentState80
import ABCFlow.Leg2Trace.Q0Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(115119089128745 : ℚ) / 1152921504606846976, (126599367564761 : ℚ) / 1152921504606846976⟩, ⟨(-231834909961071 : ℚ) / 1152921504606846976, (-215302316282399 : ℚ) / 1152921504606846976⟩, ⟨(-246886328168283 : ℚ) / 1152921504606846976, (-214656317120479 : ℚ) / 1152921504606846976⟩], ![⟨(198470924578981 : ℚ) / 576460752303423488, (464913828408853 : ℚ) / 1152921504606846976⟩, ⟨(-1056319443954261 : ℚ) / 1152921504606846976, (-1010474457780585 : ℚ) / 1152921504606846976⟩, ⟨(-186255998498509 : ℚ) / 288230376151711744, (-300542649425177 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg2Trace.Q0.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
